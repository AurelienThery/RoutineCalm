class Routine < ApplicationRecord
  belongs_to :user
  has_many :routine_steps, dependent: :destroy

  validates :name, presence: true
end
