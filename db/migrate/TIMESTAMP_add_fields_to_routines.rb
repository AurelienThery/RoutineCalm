class AddFieldsToRoutines < ActiveRecord::Migration[7.1]
  def change
    add_column :routines, :description, :text
    add_column :routines, :category, :string
  end
end
