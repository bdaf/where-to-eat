class Restaurant < ApplicationRecord
  has_many :restaurant_cuisine_relations, dependent: :destroy
  has_many :cuisines, through: :restaurant_cuisine_relations

  def address
    address = ""

    address += "#{street} #{house_number}" if city && house_number
    address += "#{postcode} #{city}" if city && postcode

    address = "Not given" if address.empty?
    address
  end
end
