# frozen_string_literal: true

class DropTagsFromStyle < ActiveRecord::Migration[7.0]
  def change
    remove_column :styles, :tags
  end
end
