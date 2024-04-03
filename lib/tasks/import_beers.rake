# frozen_string_literal: true

namespace :import do
  desc 'Import beers from commercial examples'
  task beers: :environment do
    styles = Style.all

    styles.each do |style|
      commercial_examples = style.commercial_examples

      next unless commercial_examples

      com_arr = commercial_examples&.split(',')&.map(&:strip)

      com_arr.each do |example|
        beer = Beer.new
        beer.name = example
        beer.commercial = true
        beer.save

        st = StyleExample.new
        st.style_id = style.id
        st.beer_id = beer.id
        st.save
      end
    end
  end
end
