class BreathingExercise < ApplicationRecord
  belongs_to :user, optional: true

  # Validations
  validates :name, presence: true
  validates :inhale_duration, :hold_duration, :exhale_duration, :cycles,
            numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  # Scopes
  scope :public_exercises, -> { where(public: true) }
  scope :by_difficulty, -> (level) { where(difficulty_level: level) if level.present? }
  scope :for_anxiety, -> { where(anxiety_focused: true) }
  scope :for_focus, -> { where(focus_enhancing: true) }
  scope :for_sleep, -> { where(sleep_aid: true) }

  # Méthodes d'instance
  def total_duration
    (inhale_duration + hold_duration + exhale_duration) * cycles
  end

  def formatted_duration
    total = total_duration
    minutes = total / 60
    seconds = total % 60

    if minutes > 0
      "#{minutes} min #{seconds > 0 ? "#{seconds} sec" : ''}"
    else
      "#{seconds} secondes"
    end
  end

  def difficulty_label
    case difficulty_level
    when 1 then "Débutant"
    when 2 then "Intermédiaire"
    when 3 then "Avancé"
    else "Non spécifié"
    end
  end

  def pattern_description
    "Inspirer: #{inhale_duration}s, Retenir: #{hold_duration}s, Expirer: #{exhale_duration}s × #{cycles} cycles"
  end

  # Méthode pour générer des exercices par défaut pour un utilisateur
  def self.create_defaults_for(user)
    [
      # Respiration carrée (4-4-4-4) - très adaptée pour TDAH
      {
        name: "Respiration carrée",
        description: "Technique simple et efficace pour retrouver le calme et la concentration",
        inhale_duration: 4,
        hold_duration: 4,
        exhale_duration: 4,
        hold_after_exhale_duration: 4,
        cycles: 5,
        difficulty_level: 1,
        focus_enhancing: true
      },

      # Respiration 478 - excellente pour l'anxiété
      {
        name: "Technique 4-7-8",
        description: "Aide à réduire l'anxiété et favorise l'endormissement",
        inhale_duration: 4,
        hold_duration: 7,
        exhale_duration: 8,
        hold_after_exhale_duration: 0,
        cycles: 4,
        difficulty_level: 2,
        anxiety_focused: true,
        sleep_aid: true
      },

      # Respiration abdominale profonde - idéale pour les sensations d'overwhelm
      {
        name: "Respiration abdominale profonde",
        description: "Réduit la surcharge sensorielle et calme le système nerveux",
        inhale_duration: 5,
        hold_duration: 2,
        exhale_duration: 6,
        hold_after_exhale_duration: 0,
        cycles: 6,
        difficulty_level: 1,
        anxiety_focused: true
      }
    ].each do |exercise_attrs|
      user.breathing_exercises.create(exercise_attrs)
    end
  end
end
