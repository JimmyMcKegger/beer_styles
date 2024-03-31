# frozen_string_literal: true

class Category < ApplicationRecord
  include GlobalID::Identification

  has_many :styles, dependent: :destroy

end
