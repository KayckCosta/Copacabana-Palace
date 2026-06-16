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

ActiveRecord::Schema[8.1].define(version: 2026_06_16_114014) do
  create_table "hospedes", force: :cascade do |t|
    t.string "cidade"
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "nome", null: false
    t.string "pais"
    t.string "telefone"
    t.datetime "updated_at", null: false
  end

  create_table "hotels", force: :cascade do |t|
    t.string "cidade", null: false
    t.datetime "created_at", null: false
    t.string "endereco", null: false
    t.string "nome", null: false
    t.string "telefone", null: false
    t.datetime "updated_at", null: false
  end

  create_table "reservas", force: :cascade do |t|
    t.date "checkin", null: false
    t.date "checkout", null: false
    t.datetime "created_at", null: false
    t.integer "hospede_id", null: false
    t.integer "hotel_id", null: false
    t.integer "numeropessoas", null: false
    t.integer "quarto_num", null: false
    t.string "regime"
    t.string "status", default: "confirmada"
    t.datetime "updated_at", null: false
    t.index ["hospede_id"], name: "index_reservas_on_hospede_id"
    t.index ["hotel_id"], name: "index_reservas_on_hotel_id"
  end

  create_table "tasks", force: :cascade do |t|
    t.boolean "completed"
    t.datetime "created_at", null: false
    t.text "description"
    t.string "title"
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "reservas", "hospedes"
  add_foreign_key "reservas", "hotels"
end
