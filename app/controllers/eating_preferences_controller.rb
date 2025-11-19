class EatingPreferencesController < ApplicationController
  def new
    @eating_preference = EatingPreference.new(search_dist: 10)
  end

  def create
    @eating_preference = EatingPreference.new(eating_preference_params)

    if @eating_preference.save
      redirect_to @eating_preference, notice: "Eating preferences has been created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private
    def eating_preference_params
      params.require(:eating_preference).permit(:lat, :lon, :opening_hours,
        :cuisines, :geo_loc_imp, :opening_hours_imp, :cuisines_imp, :search_dist
      )
    end
end
