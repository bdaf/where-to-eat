class CreateEatingPreferences < ActiveRecord::Migration[8.1]
  def change
    create_table :eating_preferences do |t|
      t.decimal :lon
      t.decimal :lat
      t.float :geo_loc_imp
      t.string :opening_hours
      t.float :opening_hours_imp
      t.float :cuisines_imp
      t.float :search_dist

      t.timestamps
    end
  end
end
