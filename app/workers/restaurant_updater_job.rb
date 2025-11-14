require "sidekiq-scheduler"

class RestaurantUpdaterJob
  include Sidekiq::Job

  def perform(*args)
    RestaurantUpdater.new.update_restaurants
  end
end
