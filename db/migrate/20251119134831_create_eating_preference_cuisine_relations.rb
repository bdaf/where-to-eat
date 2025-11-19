class CreateEatingPreferenceCuisineRelations < ActiveRecord::Migration[8.1]
  def change
    create_table :eating_preference_cuisine_relations do |t|
      t.belongs_to :eating_preference, null: false, foreign_key: true
      t.belongs_to :cuisine, null: false, foreign_key: true

      t.timestamps
    end
  end
end
