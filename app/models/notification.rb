class Notification < ApplicationRecord
  belongs_to :user
  belongs_to :notifiable, polymorphic: true, optional: true

  # Validations
  validates :title, presence: true

  # Scopes
  scope :unread, -> { where(read_at: nil) }
  scope :read, -> { where.not(read_at: nil) }
  scope :recent, -> { order(created_at: :desc) }

  # Types de notifications
  TYPES = {
    routine_reminder: "Rappel de routine",
    emotion_reminder: "Rappel d'enregistrement d'émotion",
    welcome: "Bienvenue",
    premium_offer: "Offre spéciale",
    achievement: "Accomplissement",
    tip: "Conseil"
  }

  # Méthodes d'instance
  def read?
    read_at.present?
  end

  def mark_as_read!
    update(read_at: Time.current) unless read?
  end

  def mark_as_unread!
    update(read_at: nil) if read?
  end

  def type_label
    TYPES[notification_type.to_sym] || notification_type
  end

  def icon
    case notification_type
    when "routine_reminder" then "calendar-check"
    when "emotion_reminder" then "heart"
    when "welcome" then "star"
    when "premium_offer" then "gem"
    when "achievement" then "trophy"
    when "tip" then "lightbulb"
    else "bell"
    end
  end
end
