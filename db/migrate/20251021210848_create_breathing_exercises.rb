class CreateBreathingExercises < ActiveRecord::Migration[7.1]
  def change
    create_table :breathing_exercises do |t|

      t.timestamps
    end
  end
end
