class CreateRoutineSteps < ActiveRecord::Migration[7.1]
  def change
    create_table :routine_steps do |t|
      t.text :description
      t.integer :order
      t.references :routine, null: false, foreign_key: true

      t.timestamps
    end
  end
end
