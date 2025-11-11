class CreateRestaurantCuisineRelations < ActiveRecord::Migration[8.1]
  def change
    create_table :restaurant_cuisine_relations do |t|
      t.belongs_to :restaurant, null: false, foreign_key: true
      t.belongs_to :cuisine, null: false, foreign_key: true

      t.timestamps
    end
  end
end
