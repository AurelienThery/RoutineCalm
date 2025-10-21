class Routine < ApplicationRecord
  belongs_to :user
  has_many :routine_steps, -> { order(order: :asc) }, dependent: :destroy

  # Validations
  validates :name, presence: true, length: { maximum: 100 }
  validates :description, length: { maximum: 500 }, allow_blank: true

  # Scopes
  scope :by_category, -> (category) { where(category: category) if category.present? }

  # Méthodes d'instance
  def total_steps
    routine_steps.count
  end

  def estimated_duration
    routine_steps.sum(:duration) # en minutes
  end

  def next_step_order
    routine_steps.maximum(:order).to_i + 1
  end

  def reorder_steps
    # Réorganise les étapes pour éviter les trous dans la séquence
    steps = routine_steps.order(:order).to_a
    steps.each_with_index do |step, index|
      step.update_column(:order, index + 1) if step.order != index + 1
    end
  end

  def category_icon
    case category.to_s.downcase
    when "matin" then "☀️"
    when "soir" then "🌙"
    when "travail" then "💼"
    when "sport" then "🏃‍♂️"
    when "méditation" then "🧘‍♀️"
    else "📋"
    end
  end
end
