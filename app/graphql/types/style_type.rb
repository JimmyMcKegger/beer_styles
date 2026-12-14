# frozen_string_literal: true

module Types
  class StyleType < Types::BaseObject
    implements Types::NodeType

    description 'A style of beer'
    field :id, ID, null: false

    def id
      object.to_global_id.to_s
    end

    field :name, String, null: false
    field :category, Types::CategoryType, null: true
    field :bjcp_category, String, null: true
    field :description, String, null: true
    field :overall_impression, String, null: true
    field :aroma, String, null: true
    field :appearance, String, null: true
    field :flavor, String, null: true
    field :mouthfeel, String, null: true
    field :history, String, null: true
    field :comments, String, null: true
    field :tags, Types::TagType.connection_type, null: false

    def tags(**_args)
      object.tags
    end

    field :vital_statistics, String, null: true
    field :commercial_examples, String, null: true, deprecation_reason: 'Use commercialExampleNames.'
    field :commercial_example_names, [String], null: false

    def commercial_example_names
      object.commercial_examples.compact
    end

    field :created_at, GraphQL::Types::ISO8601DateTime, null: false
    field :updated_at, GraphQL::Types::ISO8601DateTime, null: false

    def self.authorized?(_object, context)
      context[:current_user]
    end
  end
end
