class RoutineStep < ApplicationRecord
  belongs_to :routine
  validates :description, presence: true
  validates :order, presence: true
end
