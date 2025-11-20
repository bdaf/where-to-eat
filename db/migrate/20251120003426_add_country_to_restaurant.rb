class AddCountryToRestaurant < ActiveRecord::Migration[8.1]
  def change
    add_column :restaurants, :country, :string
  end
end
