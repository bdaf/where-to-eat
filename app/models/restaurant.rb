class Restaurant < ApplicationRecord
  has_many :restaurant_cuisine_relations, dependent: :destroy
  has_many :cuisines, through: :restaurant_cuisine_relations
  after_validation :reverse_geocode

  def full_address
    result = [
      [ street, house_number ].compact.join(" "),
      [ postcode, city ].compact.join(" "),
      country
    ].reject(&:blank?).join(", ")

    result.presence || "-"
  end

  reverse_geocoded_by :lat, :lon do |rest, results|
    if geo = results.first
      rest.street       = geo.street unless rest.street
      rest.street       = geo.village unless rest.street
      rest.house_number = geo.house_number unless rest.house_number
      rest.city         = geo.city unless rest.city
      rest.postcode     = geo.postal_code unless rest.postcode
      rest.country      = geo.country unless rest.country
    end
  end
end
