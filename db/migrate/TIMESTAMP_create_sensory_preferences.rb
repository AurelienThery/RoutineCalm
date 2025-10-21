class CreateSensoryPreferences < ActiveRecord::Migration[7.1]
  def change
    create_table :sensory_preferences do |t|
      t.references :user, null: false, foreign_key: true
      t.string :category, null: false
      t.string :stimulus_type, null: false
      t.integer :sensitivity_level, default: 3
      t.boolean :is_aversive, default: false
      t.boolean :is_calming, default: false
      t.text :notes

      t.timestamps
    end

    add_index :sensory_preferences, [:user_id, :category]
  end
end
