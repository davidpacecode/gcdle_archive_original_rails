class CreateWords < ActiveRecord::Migration[8.0]
  def change
    create_table :words do |t|
      t.string :word
      t.integer :game_no
      t.date :game_date

      t.timestamps
    end
  end
end
