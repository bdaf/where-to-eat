require "httparty"
require "json"
require "sidekiq-scheduler"

PROVINCES_IN_POLAND = [ "podlaskie", "zachodniopomorskie", "pomorskie", "warmińsko-mazurskie", "mazowieckie", "opolskie", "wielkopolskie", "małopolskie", "lubelskie", "śląskie", "dolnośląskie", "kujawsko-pomorskie", "lubuskie", "łódzkie", "podkarpackie", "świętokrzyskie" ]

NAME_TAG = :name
STREET_TAG = :"addr:street"
HOUSENUMBER_TAG = :"addr:housenumber"
POSTCODE_TAG = :"addr:postcode"
CITY_TAG = :"addr:city"
OPENING_HOURS_TAG = :opening_hours

class RestaurantUpdaterJob
  include Sidekiq::Job

  def perform(*args)
    update_provinces_in_poland
  end

  def update_provinces_in_poland
    puts "Update provinces in Poland started..."

    provinces = PROVINCES_IN_POLAND.dup
    cuisines_in_db = Cuisine.all

    while provinces.any?
      province = provinces.first

      query = <<~QUERY
        [out:json][timeout:25];
        area["name"="województwo #{province}"]->.searchArea;
        (
          nwr["amenity"="fast_food"](area.searchArea);
          nwr["amenity"="restaurant"](area.searchArea);
        );
        out geom;
      QUERY

      response = HTTParty.post(
        "https://maps.mail.ru/osm/tools/overpass/api/interpreter",
        # "https://overpass-api.de/api/interpreter",
        headers: { "Content-Type" => "application/x-www-form-urlencoded" },
        body: { data: query }
      )

      if response.code == 200

        puts "Province #{province} in Poland has been downloaded via Overpass API..."

        provinces.shift

        response_data = JSON.parse response.body, symbolize_names: true

        response_data[:elements].each do |rest|
        tags = rest[:tags]

          if tags.has_key?(:cuisine) && tags.has_key?(:name) && rest[:type] == "node"

            # Creating new or taking from database
            rest_to_update = Restaurant.find_or_create_by(id: rest[:id], lon: rest[:lon], lat: rest[:lat])

            # Updating
            rest_to_update.name = tags[NAME_TAG] if tags.has_key?(NAME_TAG)
            rest_to_update.street = tags[STREET_TAG] if tags.has_key?(STREET_TAG)
            rest_to_update.house_number = tags[HOUSENUMBER_TAG] if tags.has_key?(HOUSENUMBER_TAG)
            rest_to_update.postcode = tags[POSTCODE_TAG] if tags.has_key?(POSTCODE_TAG)
            rest_to_update.city = tags[CITY_TAG] if tags.has_key?(CITY_TAG)
            rest_to_update.opening_hours = tags[OPENING_HOURS_TAG] if tags.has_key?(OPENING_HOURS_TAG)
            rest_to_update.save!

            # Creating or recreating many-to-many relations with cuisines
            cuisines_in_rest = tags[:cuisine].split(/[;,]/)
            common_cuisines = cuisines_in_db.select { |c_in_db| cuisines_in_rest.include?(c_in_db.name) }

            rest_to_update.cuisines.clear
            common_cuisines.each do |cuisine|
              RestaurantCuisineRelation.find_or_create_by(restaurant: rest_to_update, cuisine: cuisine)
            end
          end
        end
        puts "Province #{province} in Poland has been loaded into database..."
      else
        puts "Error, code: #{response.code} - #{province}, trying again..."
      end
      sleep(5)
    end
    puts "Update provinces in Poland finished succesfully..."
  end
end
