# frozen_string_literal: true

class CreateJoinTableStyleTag < ActiveRecord::Migration[7.0]
  def change
    create_table :style_tags do |t|
      t.references :style, null: false, forein_key: true
      t.references :tag, null: false, forein_key: true

      t.timestamps
    end
  end
end
