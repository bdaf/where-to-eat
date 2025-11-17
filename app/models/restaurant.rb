class Restaurant < ApplicationRecord
  has_many :restaurant_cuisine_relations, dependent: :destroy
  has_many :cuisines, through: :restaurant_cuisine_relations

  def address
    result = [
      [ street, house_number ].compact.join(" "),
      [ postcode, city ].compact.join(" ")
    ].reject(&:blank?).join(", ")

    result.presence || "-"
  end
end
