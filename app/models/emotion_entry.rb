class EmotionEntry < ApplicationRecord
  belongs_to :user
  validates :emotion, presence: true
  validates :date, presence: true
end
