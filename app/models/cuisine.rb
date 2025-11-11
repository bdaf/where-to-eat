class Cuisine < ApplicationRecord
  has_many :restaurant_cuisine_relations, dependent: :destroy
  has_many :restaurants, through: :restaurant_cuisine_relations
end
