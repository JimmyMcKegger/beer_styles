# frozen_string_literal: true

class BeersSchema < GraphQL::Schema
  mutation(Types::MutationType)
  query(Types::QueryType)
  default_page_size 50
  # For batch-loading (see https://graphql-ruby.org/dataloader/overview.html)
  use GraphQL::Dataloader

  NODE_TYPES = {
    Category => Types::CategoryType,
    Style => Types::StyleType,
    Tag => Types::TagType
  }.freeze

  def self.resolve_type(_abstract_type, object, _context)
    NODE_TYPES.fetch(object.class)
  end

  # Stop validating when it encounters this many errors:
  validate_max_errors(100)

  def self.id_from_object(object, _type_definition, _context)
    object.to_global_id.to_s
  end

  def self.object_from_id(id, _context)
    gid = GlobalID.parse(id)
    return unless gid && gid.app == GlobalID.app

    model = NODE_TYPES.keys.find { |candidate| candidate.name == gid.model_name }
    model&.find_by(id: gid.model_id)
  end
end
