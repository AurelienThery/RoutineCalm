class CreateRoutineSteps < ActiveRecord::Migration[7.1]
  def change
    create_table :routine_steps do |t|
      t.references :routine, null: false, foreign_key: true
      t.text :description, null: false
      t.integer :order, null: false

      t.timestamps
    end
  end
end
