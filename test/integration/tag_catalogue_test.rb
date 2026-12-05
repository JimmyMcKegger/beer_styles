# frozen_string_literal: true

require 'test_helper'

class TagCatalogueTest < ActionDispatch::IntegrationTest
  self.fixture_table_names = []

  test 'the root catalogue replaces the deprecated nested tags field' do
    Tag.create!(name: 'pale')
    reader = User.create!(name: 'Reader', email: 'reader@example.test', password: 'password')
    query = <<~GRAPHQL
      {
        __type(name: "Tag") { fields(includeDeprecated: true) { name isDeprecated deprecationReason } }
        tags(first: 1) { nodes { name tags(first: 1) { nodes { name } } } }
      }
    GRAPHQL
    post '/graphql', params: { query: query },
                     headers: { 'X-Beer-Authorization' => reader.api_client_sessions.create!.key }, as: :json

    assert_response :success
    data = response.parsed_body.fetch('data')
    field = data.fetch('__type').fetch('fields').find { |item| item.fetch('name') == 'tags' }
    assert field.fetch('isDeprecated')
    assert_includes field.fetch('deprecationReason'), 'Query.tags'
    tag = data.fetch('tags').fetch('nodes').first
    assert_equal 'pale', tag.fetch('name')
    assert_equal [{ 'name' => 'pale' }], tag.fetch('tags').fetch('nodes')
  end
end
