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

ActiveRecord::Schema[8.1].define(version: 2026_01_19_101711) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "inbound_line_items", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "inbound_id", null: false
    t.bigint "product_id", null: false
    t.integer "quantity"
    t.datetime "updated_at", null: false
    t.index ["inbound_id"], name: "index_inbound_line_items_on_inbound_id"
    t.index ["product_id"], name: "index_inbound_line_items_on_product_id"
  end

  create_table "inbounds", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "reference_number"
    t.integer "status"
    t.datetime "updated_at", null: false
  end

  create_table "inventories", force: :cascade do |t|
    t.integer "available_quantity"
    t.datetime "created_at", null: false
    t.integer "low_stock_threshold", default: 10
    t.bigint "product_id", null: false
    t.integer "total_quantity"
    t.datetime "updated_at", null: false
    t.index ["product_id"], name: "index_inventories_on_product_id", unique: true
  end

  create_table "order_line_items", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "order_id", null: false
    t.bigint "product_id", null: false
    t.integer "quantity"
    t.datetime "updated_at", null: false
    t.index ["order_id"], name: "index_order_line_items_on_order_id"
    t.index ["product_id"], name: "index_order_line_items_on_product_id"
  end

  create_table "orders", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "order_number"
    t.integer "status"
    t.datetime "updated_at", null: false
  end

  create_table "products", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.string "sku"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "inbound_line_items", "inbounds"
  add_foreign_key "inbound_line_items", "products"
  add_foreign_key "inventories", "products"
  add_foreign_key "order_line_items", "orders"
  add_foreign_key "order_line_items", "products"
end
