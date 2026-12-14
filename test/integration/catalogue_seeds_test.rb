# frozen_string_literal: true

require 'test_helper'

class CatalogueSeedsTest < ActiveSupport::TestCase
  self.fixture_table_names = []

  test 'the catalogue imports twice with stable links and independent category IDs' do
    Category.create!(name: 'Local category')
    Rails.application.load_seed

    lager = Style.find_by!(name: 'American Light Lager')
    assert_equal 'Standard American Beer', lager.category.name
    assert_includes lager.beers.pluck(:name), 'Bud Light'
    assert_includes lager.tags.pluck(:name), 'pale-color'
    assert_equal 125, Style.count
    assert_equal 35, Category.count
    assert_empty Style.where(category_id: nil)

    models = [Category, Style, Beer, Tag, StyleExample, StyleTag]
    assert_no_changes -> { models.map(&:count) } do
      Rails.application.load_seed
    end
  end
end
