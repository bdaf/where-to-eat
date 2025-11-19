class Cuisine < ApplicationRecord
  has_many :restaurant_cuisine_relations, dependent: :destroy
  has_many :restaurants, through: :restaurant_cuisine_relations

  has_many :eating_preference_cuisine_relations, dependent: :destroy
  has_many :eating_preferences, through: :eating_preference_cuisine_relations
end
