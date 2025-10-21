class EmotionEntry < ApplicationRecord
  belongs_to :user

  validates :date, presence: true
  validates :emotion, presence: true
end
