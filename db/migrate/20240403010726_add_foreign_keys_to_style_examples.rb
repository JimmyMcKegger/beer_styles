class AddForeignKeysToStyleExamples < ActiveRecord::Migration[7.0]
  def change
    add_foreign_key :style_examples, :styles, column: :style_id
    add_foreign_key :style_examples, :beers, column: :beer_id
  end
end
