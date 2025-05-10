class CreateGames < ActiveRecord::Migration[8.0]
  def change
    create_table :games do |t|
      t.references :word_id, null: false, foreign_key: true
      t.string :guess_1
      t.string :guess_2
      t.string :guess_3
      t.string :guess_4
      t.string :guess_5
      t.string :guess_6
      t.string :status
      t.integer :attempts

      t.timestamps
    end
  end
end
