# frozen_string_literal: true

module Types
  class TagType < Types::BaseObject
    implements Types::NodeType

    description 'A descriptive tag for grouping styles of beer'
    field :id, ID, null: false

    def id
      object.to_global_id.to_s
    end

    field :name, String, null: false
    field :created_at, GraphQL::Types::ISO8601DateTime, null: false
    field :updated_at, GraphQL::Types::ISO8601DateTime, null: false
    field :styles, Types::StyleType.connection_type, null: false

    def styles(**_args)
      object.styles
    end

    def self.authorized?(_object, context)
      context[:current_user]
    end

    field :tags, Types::TagType.connection_type, null: false,
                 deprecation_reason: 'Use Query.tags for the catalogue. Tags have no child tags.'

    def tags(**_args)
      Tag.all
    end
  end
end
