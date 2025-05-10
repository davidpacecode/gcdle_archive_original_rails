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

ActiveRecord::Schema[8.0].define(version: 2025_05_10_022017) do
  create_table "games", force: :cascade do |t|
    t.integer "word_id_id", null: false
    t.string "guess_1"
    t.string "guess_2"
    t.string "guess_3"
    t.string "guess_4"
    t.string "guess_5"
    t.string "guess_6"
    t.string "status"
    t.integer "attempts"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["word_id_id"], name: "index_games_on_word_id_id"
  end

  create_table "words", force: :cascade do |t|
    t.string "word"
    t.integer "game_no"
    t.date "game_date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "games", "word_ids"
end
