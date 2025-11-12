require "httparty"
require "json"
require "sidekiq-scheduler"

PROVINCES_IN_POLAND = [ "podlaskie", "zachodniopomorskie", "pomorskie", "warmińsko-mazurskie", "mazowieckie", "opolskie", "wielkopolskie", "małopolskie", "lubelskie", "śląskie", "dolnośląskie", "kujawsko-pomorskie", "lubuskie", "łódzkie", "podkarpackie", "świętokrzyskie" ]

class RestaurantUpdaterJob
  include Sidekiq::Job

  def perform(*args)
    # update_provinces_in_poland()
    puts "hello world!"
  end


  def update_provinces_in_poland
    puts "It's working!"
    cuisines_hash = Hash.new(0)
    provinces = PROVINCES_IN_POLAND.dup

    while provinces.any?
      province = provinces_in_poland.first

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

      if response.code == 200 then
        provinces.shift
        data = JSON.parse response.body, symbolize_names: true
        puts "Province #{province} in Poland has been loaded..."
        for restaurant in data[:elements] do
          tags = restaurant[:tags]
          if tags.has_key?(:cuisine) then
            for cuisine in tags[:cuisine].split(/[;,]/) do
              cuisine = cuisine.strip.downcase
              old_amount = cuisines_hash[cuisine]
              cuisines_hash[cuisine] = old_amount + 1
            end
          end
        end
      else
        puts "Error, code: #{response.code} - #{province}"
      end
      sleep(5)
    end
      puts cuisines_hash.sort_by { |k, v| -v }
  end
end
