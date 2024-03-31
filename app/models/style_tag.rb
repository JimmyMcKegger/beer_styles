# frozen_string_literal: true

class StyleTag < ApplicationRecord
  belongs_to :style
  belongs_to :tag
end
