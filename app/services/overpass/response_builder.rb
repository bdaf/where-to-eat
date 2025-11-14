require "json"

class Overpass::ResponseBuilder
  include OverpassConstants

  def build_restaurants(response)
    restaurants_from_API = JSON.parse response.body, symbolize_names: true

    cuisines_in_db = Cuisine.all

    result_restaurants = []

    restaurants_from_API[:elements].each do |rest|
      tags = rest[:tags]

      # Necessary conditions to treat like a restaurant (partly subjective opinion)
      if tags.has_key?(:cuisine) && tags.has_key?(:name) && rest[:type] == "node"

        # Creating new or taking from database
        rest_to_update = Restaurant.find_or_initialize_by(id: rest[:id])
        rest_to_update.assign_attributes(lon: rest[:lon], lat: rest[:lat])

        # Updating
        rest_to_update.name = tags[NAME_TAG]                   if tags.has_key?(NAME_TAG)
        rest_to_update.street = tags[STREET_TAG]               if tags.has_key?(STREET_TAG)
        rest_to_update.house_number = tags[HOUSENUMBER_TAG]    if tags.has_key?(HOUSENUMBER_TAG)
        rest_to_update.postcode = tags[POSTCODE_TAG]           if tags.has_key?(POSTCODE_TAG)
        rest_to_update.city = tags[CITY_TAG]                   if tags.has_key?(CITY_TAG)
        rest_to_update.opening_hours = tags[OPENING_HOURS_TAG] if tags.has_key?(OPENING_HOURS_TAG)

        # Creating or recreating many-to-many relations with cuisines
        cuisines_in_rest = tags[:cuisine].split(/[;,]/)
        common_cuisines = cuisines_in_db.select { |c_in_db| cuisines_in_rest.include?(c_in_db.name) }
        rest_to_update.cuisines = common_cuisines

        # Adding to the result array
        result_restaurants << rest_to_update

      end
    end
    result_restaurants
  end
end
