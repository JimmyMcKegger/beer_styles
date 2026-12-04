# frozen_string_literal: true

require 'test_helper'

class RelayNodesTest < ActionDispatch::IntegrationTest
  self.fixture_table_names = []

  test 'catalogue IDs round-trip through node and nodes' do
    category = Category.create!(name: 'Sample category')
    Style.create!(name: 'Sample style', category: category)
    Tag.create!(name: 'Sample tag')
    user = User.create!(name: 'Reader', email: 'reader@example.test', password: 'password')
    headers = { 'X-Beer-Authorization' => user.api_client_sessions.create!.key }

    post '/graphql', params: { query: '{ styles { nodes { id } } categories { nodes { id } } tags { nodes { id } } }' },
                     headers: headers, as: :json
    ids = %w[styles categories tags].map { |field| response.parsed_body.fetch('data').fetch(field).fetch('nodes').first.fetch('id') }
    query = 'query($id: ID!, $ids: [ID!]!) { node(id: $id) { id } nodes(ids: $ids) { __typename id } }'
    variables = { id: ids.first, ids: ids + [user.to_global_id.to_s] }
    post '/graphql', params: { query: query, variables: variables }, headers: headers, as: :json
    assert_response :success
    expected = %w[Style Category Tag].zip(ids).map { |type, id| { '__typename' => type, 'id' => id } }
    assert_equal({ 'data' => { 'node' => { 'id' => ids.first }, 'nodes' => expected + [nil] } }, response.parsed_body)
  end
end
