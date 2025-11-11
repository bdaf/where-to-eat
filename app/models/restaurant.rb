class Restaurant < ApplicationRecord
  has_many :restaurant_cuisine_relations, dependent: :destroy
  has_many :cuisines, through: :restaurant_cuisine_relations
end
