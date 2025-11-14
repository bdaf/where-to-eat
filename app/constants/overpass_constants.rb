module OverpassConstants
  # All provincess in Poland so far, in future may be above it (abroad, e. g. europe)
  AREAS_TO_SEARCH = [ "województwo podlaskie", "województwo zachodniopomorskie", "województwo pomorskie", "województwo warmińsko-mazurskie", "województwo mazowieckie", "województwo opolskie", "województwo wielkopolskie", "województwo małopolskie", "województwo lubelskie", "województwo śląskie", "województwo dolnośląskie", "województwo kujawsko-pomorskie", "województwo lubuskie", "województwo łódzkie", "województwo podkarpackie", "województwo świętokrzyskie" ].freeze

  NAME_TAG = :name
  STREET_TAG = :"addr:street"
  HOUSENUMBER_TAG = :"addr:housenumber"
  POSTCODE_TAG = :"addr:postcode"
  CITY_TAG = :"addr:city"
  OPENING_HOURS_TAG = :opening_hours
end
