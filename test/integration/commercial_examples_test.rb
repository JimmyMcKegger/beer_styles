# frozen_string_literal: true

require 'test_helper'

class CommercialExamplesTest < ActionDispatch::IntegrationTest
  self.fixture_table_names = []

  test 'example names are a list and legacy clients still receive a string' do
    category = Category.create!(name: 'Lager')
    lager = Style.create!(name: 'Light lager', category: category)
    Style.create!(name: 'Dark lager', category: category)
    names = ['First example', 'Second example']
    names.each { |name| lager.beers.create!(name: name) }
    reader = User.create!(name: 'Reader', email: 'reader@example.test', password: 'password')

    post '/graphql', params: { query: '{ styles { nodes { name commercialExampleNames commercialExamples } } }' },
                     headers: { 'X-Beer-Authorization' => reader.api_client_sessions.create!.key }, as: :json

    assert_response :success
    styles = response.parsed_body.fetch('data').fetch('styles').fetch('nodes').index_by { |style| style.fetch('name') }
    light = styles.fetch('Light lager')
    assert_equal names, light.fetch('commercialExampleNames').sort
    assert_equal names, JSON.parse(light.fetch('commercialExamples')).sort
    assert_equal [], styles.fetch('Dark lager').fetch('commercialExampleNames')
  end
end
