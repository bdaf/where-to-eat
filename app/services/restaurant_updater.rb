class RestaurantUpdater
  include OverpassConstants
  def update_restaurants
    AREAS_TO_SEARCH.each do |area|
      update_restaurant_in area
    end
  end

  private

  def update_restaurant_in(area, max_attempts: 3)
    Rails.logger.info("Starting updating restaurants in #{area}...")
    attempts = 0

    begin
      attempts +=1
      response = Overpass::Client.new.get_restaurants_from area
      raise "Bad response" unless response&.code == 200

      Restaurant.transaction do
        restaurants = Overpass::ResponseBuilder.new.build_restaurants response
        restaurants.each(&:save!)
      end

      Rails.logger.info("Succesfully finished updating restaurants in #{area}...")

    rescue => e
      if attempts <= max_attempts
        Rails.logger.warn("Attempt #{attempts} of updating restaurant in #{area} failed, trying again..." )
        sleep(5 * attempts)
        retry
      else
        Rails.logger.error("Failed to update restaurants in #{area} after #{attempts} attempts: #{e.message}")
      end
    end
  end
end
