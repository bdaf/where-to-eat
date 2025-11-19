class EatingPreference < ApplicationRecord
  has_many :eating_preference_cuisine_relations, dependent: :destroy
  has many :cuisines, through: :eating_preference_cuisine_relation
end
