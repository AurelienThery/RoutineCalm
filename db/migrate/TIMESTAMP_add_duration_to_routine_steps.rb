class AddDurationToRoutineSteps < ActiveRecord::Migration[7.1]
  def change
    add_column :routine_steps, :duration, :integer
  end
end
