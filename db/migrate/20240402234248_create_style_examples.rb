# frozen_string_literal: true

class CreateStyleExamples < ActiveRecord::Migration[7.0]
  def change
    create_table :style_examples do |t|
      t.integer :style_id
      t.integer :beer_id

      t.timestamps
    end
  end
end
