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

ActiveRecord::Schema[8.1].define(version: 2026_05_11_055301) do
  create_table "crypto_prices", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "instrument_id", null: false
    t.decimal "price"
    t.datetime "updated_at", null: false
    t.index ["instrument_id"], name: "index_crypto_prices_on_instrument_id"
  end

  create_table "instruments", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_instruments_on_name", unique: true
  end

  create_table "orders", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "instrument_id", null: false
    t.string "order_type"
    t.decimal "quantity"
    t.string "status"
    t.datetime "updated_at", null: false
    t.index ["instrument_id"], name: "index_orders_on_instrument_id"
  end

  add_foreign_key "crypto_prices", "instruments"
  add_foreign_key "orders", "instruments"
end
