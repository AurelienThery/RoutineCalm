class RoutineStep < ApplicationRecord
  belongs_to :routine

  validates :description, presence: true
  validates :order, presence: true, numericality: { only_integer: true }

  default_scope { order(order: :asc) }
end
