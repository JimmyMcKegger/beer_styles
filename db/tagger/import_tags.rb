# frozen_string_literal: true
json_data = File.read('beer_styles_with_tags.json')
data = JSON.parse(json_data)

data.each do |item|
  style = Style.where(name: item['name']).take

  if style
    all_tags = item['tags']

    all_tags.each do |tag_name|
      tag = Tag.where(name: tag_name).take
      next unless tag

      st = StyleTag.new
      st.style_id = style.id
      st.tag_id = tag.id

      st.save
    end
  else
    puts "Style '#{item['name']}' not found in the database"
  end
end
