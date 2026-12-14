# frozen_string_literal: true

require 'test_helper'

class RelayNodesTest < ActionDispatch::IntegrationTest
  self.fixture_table_names = []

  test 'catalogue IDs round-trip through node and nodes' do
    category = Category.create!(name: 'Sample category')
    Style.create!(name: 'First style', category: category)
    Style.create!(name: 'Second style', category: category)
    Tag.create!(name: 'Sample tag')
    user = User.create!(name: 'Reader', email: 'reader@example.test', password: 'password')
    headers = { 'X-Beer-Authorization' => user.api_client_sessions.create!.key }

    post '/graphql', params: { query: '{ styles { nodes { id name } } categories { nodes { id } } tags { nodes { id } } }' },
                     headers: headers, as: :json
    assert_response :success
    data = response.parsed_body.fetch('data')
    styles = data.fetch('styles').fetch('nodes').index_by { |style| style.fetch('name') }
    first_id = styles.fetch('First style').fetch('id')
    second_id = styles.fetch('Second style').fetch('id')
    assert_not_equal first_id, second_id
    category_id = data.fetch('categories').fetch('nodes').first.fetch('id')
    tag_id = data.fetch('tags').fetch('nodes').first.fetch('id')
    ids = [second_id, first_id, category_id, tag_id]

    query = 'query($id: ID!, $ids: [ID!]!) { node(id: $id) { id } nodes(ids: $ids) { __typename id } }'
    variables = { id: second_id, ids: ids + [user.to_global_id.to_s] }
    post '/graphql', params: { query: query, variables: variables }, headers: headers, as: :json
    assert_response :success
    expected = %w[Style Style Category Tag].zip(ids).map { |type, id| { '__typename' => type, 'id' => id } }
    assert_equal({ 'data' => { 'node' => { 'id' => second_id }, 'nodes' => expected + [nil] } }, response.parsed_body)
  end
end
