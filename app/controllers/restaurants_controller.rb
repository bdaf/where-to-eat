class RestaurantsController < ApplicationController
 include Pagy::Method

  def index
    @pagy, @restaurants = pagy(:countless, Restaurant.all)
    respond_to do |format|
      format.html
      format.turbo_stream
    end
  end
end
