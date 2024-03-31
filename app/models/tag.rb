# frozen_string_literal: true

class Tag < ApplicationRecord
  include GlobalID::Identification
  has_many :style_tags, dependent: :destroy
  has_many :styles, through: :style_tags

  def to_s
    self.name
  end
end
