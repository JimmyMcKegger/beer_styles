# frozen_string_literal: true

require 'test_helper'

class TagCatalogueTest < ActionDispatch::IntegrationTest
  self.fixture_table_names = []

  test 'the root catalogue replaces the deprecated nested tags field' do
    names = %w[balanced pale]
    names.each { |name| Tag.create!(name: name) }
    reader = User.create!(name: 'Reader', email: 'reader@example.test', password: 'password')
    query = <<~GRAPHQL
      {
        __type(name: "Tag") { fields(includeDeprecated: true) { name isDeprecated deprecationReason } }
        tags(first: 2) { nodes { name tags(first: 2) { nodes { name } } } }
      }
    GRAPHQL
    post '/graphql', params: { query: query },
                     headers: { 'X-Beer-Authorization' => reader.api_client_sessions.create!.key }, as: :json

    assert_response :success
    data = response.parsed_body.fetch('data')
    field = data.fetch('__type').fetch('fields').find { |item| item.fetch('name') == 'tags' }
    assert field.fetch('isDeprecated')
    assert_includes field.fetch('deprecationReason'), 'Query.tags'
    tags = data.fetch('tags').fetch('nodes')
    assert_equal names, tags.pluck('name').sort
    tags.each do |tag|
      assert_equal names, tag.fetch('tags').fetch('nodes').pluck('name').sort
    end
  end
end
