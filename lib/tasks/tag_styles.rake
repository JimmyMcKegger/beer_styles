namespace :tag_styles do
<<<<<<< HEAD
  desc "Associates tags with styles"
  task import_tags: :environment do
    require 'json'

    # Path to the JSON file
    json_file_path = Rails.root.join('lib', 'tasks', 'beer_styles_with_tags.json')

    # Read JSON data from file
    json_data = File.read(json_file_path)
    data = JSON.parse(json_data)

    data.each do |item|
      style = Style.find_by(name: item['name'])

      if style
        all_tags = item['tags']

        all_tags.each do |tag_name|
          tag = Tag.find_by(name: tag_name)
          next unless tag # Skip if tag doesn't exist

          st = StyleTag.new
          st.style_id = style.id
          st.tag_id = tag.id

          st.save
        end
      else
        # Handle case where style doesn't exist
        puts "Style '#{item['name']}' not found in the database"
      end
    end
  end
=======
>>>>>>> 4d695a78bae3cb89fd9cc5b6490067bde050ab92
end
