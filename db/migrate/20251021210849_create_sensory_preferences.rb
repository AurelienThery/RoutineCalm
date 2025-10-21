class CreateSensoryPreferences < ActiveRecord::Migration[7.1]
  def change
    create_table :sensory_preferences do |t|

      t.timestamps
    end
  end
end
