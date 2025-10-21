class SensoryPreference < ApplicationRecord
  belongs_to :user

  # Validations
  validates :category, presence: true,
            inclusion: { in: %w(visual auditory tactile olfactory gustatory vestibular proprioceptive) }
  validates :stimulus_type, presence: true
  validates :sensitivity_level, numericality: {
    only_integer: true,
    greater_than_or_equal_to: 1,
    less_than_or_equal_to: 5
  }

  # Scopes
  scope :by_category, ->(category) { where(category: category) }
  scope :high_sensitivity, -> { where('sensitivity_level >= ?', 4) }

  # Méthodes d'instance
  def sensitivity_label
    case sensitivity_level
    when 1 then "Très faible"
    when 2 then "Faible"
    when 3 then "Modérée"
    when 4 then "Élevée"
    when 5 then "Très élevée"
    end
  end

  def hyper_sensitive?
    sensitivity_level >= 4
  end

  def hypo_sensitive?
    sensitivity_level <= 2
  end
end
