# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2025_11_20_003426) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "cuisines", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
  end

  create_table "eating_preference_cuisine_relations", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "cuisine_id", null: false
    t.bigint "eating_preference_id", null: false
    t.datetime "updated_at", null: false
    t.index ["cuisine_id"], name: "index_eating_preference_cuisine_relations_on_cuisine_id"
    t.index ["eating_preference_id"], name: "idx_on_eating_preference_id_80dfd70bd1"
  end

  create_table "eating_preferences", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.float "cuisines_imp"
    t.float "geo_loc_imp"
    t.decimal "lat"
    t.decimal "lon"
    t.string "opening_hours"
    t.float "opening_hours_imp"
    t.float "search_dist"
    t.datetime "updated_at", null: false
  end

  create_table "restaurant_cuisine_relations", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "cuisine_id", null: false
    t.bigint "restaurant_id", null: false
    t.datetime "updated_at", null: false
    t.index ["cuisine_id"], name: "index_restaurant_cuisine_relations_on_cuisine_id"
    t.index ["restaurant_id"], name: "index_restaurant_cuisine_relations_on_restaurant_id"
  end

  create_table "restaurants", force: :cascade do |t|
    t.string "city"
    t.string "country"
    t.datetime "created_at", null: false
    t.string "house_number"
    t.decimal "lat", null: false
    t.decimal "lon", null: false
    t.string "name"
    t.string "opening_hours"
    t.string "postcode"
    t.string "street"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "eating_preference_cuisine_relations", "cuisines"
  add_foreign_key "eating_preference_cuisine_relations", "eating_preferences"
  add_foreign_key "restaurant_cuisine_relations", "cuisines"
  add_foreign_key "restaurant_cuisine_relations", "restaurants"
end
