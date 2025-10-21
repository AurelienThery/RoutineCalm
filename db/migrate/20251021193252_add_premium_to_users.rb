class AddPremiumToUsers < ActiveRecord::Migration[7.1]
  def change
    add_column :users, :premium, :boolean
    add_column :users, :name, :string
  end
end
