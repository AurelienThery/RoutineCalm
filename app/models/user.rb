class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Relations avec les autres modèles
  has_many :emotion_entries, dependent: :destroy
  has_many :routines, dependent: :destroy
  has_many :notifications, dependent: :destroy
  has_many :breathing_exercises, dependent: :destroy
  has_many :sensory_preferences, dependent: :destroy

  # Validations
  validates :name, length: { maximum: 50 }, allow_blank: true

  # Préférences utilisateur pour accessibilité
  store_accessor :accessibility_preferences, :high_contrast, :reduced_motion, :larger_text,
                :sensory_mode, :color_scheme, :font_family

  # Callbacks
  after_create :setup_default_content

  # Méthodes pour le statut premium
  def can_create_more_routines?
    premium? || routines.count < 2
  end

  def can_add_more_steps_to?(routine)
    premium? || routine.routine_steps.count < 5
  end

  def reached_free_limit_for?(feature)
    return false if premium?

    case feature
    when :routines
      routines.count >= 2
    when :emotion_history
      true if emotion_entries.where('date < ?', 30.days.ago).exists?
    when :analytics
      true
    else
      false
    end
  end

  # Statistiques sur les émotions
  def recent_emotions(days = 30)
    emotion_entries.where(date: days.days.ago..Date.today).order(date: :desc)
  end

  def most_frequent_emotions(limit = 5)
    emotion_entries.group(:emotion).order('count_id desc').count(:id).first(limit).to_h
  end

  def emotion_streak
    # Nombre de jours consécutifs avec des entrées émotionnelles
    dates = emotion_entries.pluck(:date).sort.uniq
    return 0 if dates.empty?

    streak = 1
    max_streak = 1

    (1...dates.length).each do |i|
      if dates[i] - dates[i-1] == 1
        streak += 1
        max_streak = [max_streak, streak].max
      else
        streak = 1
      end
    end

    max_streak
  end

  # Préférences sensorielles
  def sensory_profile
    sensory_preferences.group_by(&:category)
  end

  # Déterminer si l'utilisateur a besoin d'adaptations spécifiques
  def needs_sensory_adaptation?(type)
    return false unless sensory_profile.present?

    case type
    when :visual
      sensory_profile['visual']&.any? { |pref| pref.sensitivity_level > 3 }
    when :auditory
      sensory_profile['auditory']&.any? { |pref| pref.sensitivity_level > 3 }
    when :tactile
      sensory_profile['tactile']&.any? { |pref| pref.sensitivity_level > 3 }
    else
      false
    end
  end

  # Méthode pour obtenir des recommandations personnalisées
  def personalized_recommendations
    recommendations = []

    # Recommandations basées sur les émotions récentes
    if emotion_entries.from_last_week.exists?
      most_frequent = emotion_entries.from_last_week.group(:emotion).count.max_by{|k,v| v}
      emotion = most_frequent&.first

      if emotion.present?
        case emotion.downcase
        when /anxiété|angoisse|stress|inquiet|peur/
          recommendations << {
            type: 'breathing',
            message: 'Essayez nos exercices de respiration pour réduire l\'anxiété',
            link: '/breathing_exercises?anxiety_focused=1'
          }
        when /triste|tristesse|déprim|malheur/
          recommendations << {
            type: 'routine',
            message: 'Créez une routine de bien-être pour améliorer votre humeur',
            link: '/routines/new'
          }
        end
      end
    end

    # Suggérer un suivi d'émotions si pas d'entrées depuis 3 jours
    if emotion_entries.where('date >= ?', 3.days.ago).count == 0
      recommendations << {
        type: 'tracking',
        message: 'N\'oubliez pas de suivre vos émotions régulièrement',
        link: '/emotion_entries/new'
      }
    end

    recommendations
  end

  private

  def setup_default_content
    # Créer des exercices de respiration par défaut
    BreathingExercise.create_defaults_for(self)

    # Créer une routine d'apaisement par défaut
    default_routine = routines.create(
      name: "Routine d'apaisement",
      description: "Une routine pour retrouver le calme lors de moments de stress ou surcharge",
      category: "apaisement"
    )

    # Ajouter des étapes à cette routine
    if default_routine.persisted?
      default_routine.routine_steps.create([
        {
          description: "Respirer profondément pendant 2 minutes",
          order: 1,
          duration: 120
        },
        {
          description: "Pratiquer la technique 5-4-3-2-1 (nommer 5 choses que vous voyez, 4 que vous touchez, etc.)",
          order: 2,
          duration: 180
        },
        {
          description: "Boire un verre d'eau lentement en vous concentrant sur la sensation",
          order: 3,
          duration: 90
        }
      ])
    end
  end
end
