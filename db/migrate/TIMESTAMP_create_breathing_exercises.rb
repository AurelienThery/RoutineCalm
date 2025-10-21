class CreateBreathingExercises < ActiveRecord::Migration[7.1]
  def change
    create_table :breathing_exercises do |t|
      t.references :user, foreign_key: true
      t.string :name, null: false
      t.text :description
      t.integer :inhale_duration, default: 4
      t.integer :hold_duration, default: 4
      t.integer :exhale_duration, default: 4
      t.integer :hold_after_exhale_duration, default: 0
      t.integer :cycles, default: 5
      t.integer :difficulty_level, default: 1
      t.boolean :public, default: false
      t.boolean :anxiety_focused, default: false
      t.boolean :focus_enhancing, default: false
      t.boolean :sleep_aid, default: false

      t.timestamps
    end

    add_index :breathing_exercises, :public
    add_index :breathing_exercises, :difficulty_level
  end
end
