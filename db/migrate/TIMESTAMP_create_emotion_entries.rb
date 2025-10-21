class CreateEmotionEntries < ActiveRecord::Migration[7.1]
  def change
    create_table :emotion_entries do |t|
      t.references :user, null: false, foreign_key: true
      t.date :date, null: false
      t.string :emotion, null: false

      t.timestamps
    end
  end
end
