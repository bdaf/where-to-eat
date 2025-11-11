class CreateRestaurants < ActiveRecord::Migration[8.1]
  def change
    create_table :restaurants do |t|
      t.decimal :lon, null: false
      t.decimal :lat, null: false
      t.string :street
      t.string :house_number
      t.string :postcode
      t.string :city
      t.string :opening_hours
      t.string :name, null: false

      t.timestamps
    end
  end
end
