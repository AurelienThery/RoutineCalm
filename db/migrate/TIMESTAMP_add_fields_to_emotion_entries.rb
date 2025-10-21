class AddFieldsToEmotionEntries < ActiveRecord::Migration[7.1]
  def change
    add_column :emotion_entries, :intensity, :integer
    add_column :emotion_entries, :notes, :text
  end
end
