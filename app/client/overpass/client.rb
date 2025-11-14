require "httparty"

API_URL = "https://maps.mail.ru/osm/tools/overpass/api/interpreter"

class Overpass::Client
  def get_restaurants_from(area)
    HTTParty.post(
      API_URL,
      headers: { "Content-Type" => "application/x-www-form-urlencoded" },
      body: { data: query_for_finding_restaurants_in(area) }
    )
  rescue => e
    Rails.logger.error("Error during downloading Overpass data from #{area}: #{e.message}")
    nil
  end

  private

  def query_for_finding_restaurants_in(search_area)
    <<~QUERY
      [out:json][timeout:25];
      area["name"="#{search_area}"]->.searchArea;
      (
        nwr["amenity"="fast_food"](area.searchArea);
        nwr["amenity"="restaurant"](area.searchArea);
      );
      out geom;
    QUERY
  end
end
