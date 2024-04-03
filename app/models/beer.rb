# frozen_string_literal: true

class Beer < ApplicationRecord
  has_many :breweries
  has_many :style_examples, dependent: :destroy
  has_many :styles, through: :style_examples
end
