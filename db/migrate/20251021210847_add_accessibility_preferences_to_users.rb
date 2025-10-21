class AddAccessibilityPreferencesToUsers < ActiveRecord::Migration[7.1]
  def change
    add_column :users, :accessibility_preferences, :jsonb
  end
end
