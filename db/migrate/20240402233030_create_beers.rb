# frozen_string_literal: true

class CreateBeers < ActiveRecord::Migration[7.0]
  def change
    create_table :beers do |t|
      t.string :name
      t.integer :fermentation_id
      t.float :abv
      t.integer :ibu
      t.boolean :commercial
      t.integer :brewery_id

      t.timestamps
    end
  end
end
