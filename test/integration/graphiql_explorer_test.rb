# frozen_string_literal: true

require 'test_helper'

class GraphiqlExplorerTest < ActionDispatch::IntegrationTest
  self.fixture_table_names = []

  test 'the explorer targets the local API and its starter query returns catalogue data' do
    get graphiql_path
    assert_response :success
    editor = css_select('#graphiql-container').first
    assert_equal '/graphql', editor['data-graphql-endpoint-path']
    assert_equal 'true', editor['data-header-editor-enabled']
    assert_equal 'false', editor['data-query-params']

    user = User.create!(name: 'Reader', email: 'reader@example.test', password: 'password')
    category = Category.create!(name: 'Lager')
    Style.create!(name: 'Light lager', category: category)
    post editor['data-graphql-endpoint-path'], params: { query: editor['data-initial-query'] },
         headers: { 'X-Beer-Authorization' => user.api_client_sessions.create!.key }, as: :json
    assert_response :success
    assert_equal [{ 'name' => 'Light lager', 'category' => { 'name' => 'Lager' } }],
                 response.parsed_body.fetch('data').fetch('styles').fetch('nodes')
  end
end
