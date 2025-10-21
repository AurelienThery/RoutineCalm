class RoutineStep < ApplicationRecord
  belongs_to :routine

  # Validations
  validates :description, presence: true
  validates :order, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :duration, numericality: { only_integer: true, greater_than: 0 }, allow_nil: true

  # Custom validation pour éviter les doublons d'ordre dans la même routine
  validate :unique_order_within_routine

  # Tri par défaut
  default_scope { order(order: :asc) }

  # Callbacks
  after_destroy :reorder_remaining_steps

  # Méthodes d'instance
  def move_up
    return if order <= 1

    previous_step = routine.routine_steps.find_by(order: order - 1)
    if previous_step
      RoutineStep.transaction do
        previous_step.update!(order: order)
        update!(order: order - 1)
      end
    end
  end

  def move_down
    next_step = routine.routine_steps.find_by(order: order + 1)
    if next_step
      RoutineStep.transaction do
        next_step.update!(order: order)
        update!(order: order + 1)
      end
    end
  end

  def formatted_duration
    return "Non spécifiée" if duration.nil?

    if duration < 60
      "#{duration} min"
    else
      hours = duration / 60
      minutes = duration % 60
      "#{hours}h#{minutes > 0 ? " #{minutes}min" : ''}"
    end
  end

  private

  def unique_order_within_routine
    if routine && routine.routine_steps.where(order: order).where.not(id: id).exists?
      errors.add(:order, "est déjà utilisé dans cette routine")
    end
  end

  def reorder_remaining_steps
    routine.reorder_steps
  end
end
