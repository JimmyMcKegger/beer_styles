# frozen_string_literal: true

GraphiQL::Rails.config.title = 'Beer Styles API Explorer'
GraphiQL::Rails.config.header_editor_enabled = true
GraphiQL::Rails.config.initial_query = <<~GRAPHQL
  # Open Headers and enter {"X-Beer-Authorization": "YOUR_API_TOKEN"}.
  # Then run this query to browse the beer catalogue.
  query BeerStyles {
    styles(first: 10) {
      nodes {
        name
        category { name }
      }
    }
  }
GRAPHQL
