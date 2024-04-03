# frozen_string_literal: true

class StyleExample < ApplicationRecord
  belongs_to :style
  belongs_to :beer
end
