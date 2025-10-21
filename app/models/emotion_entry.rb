class EmotionEntry < ApplicationRecord
  belongs_to :user

  # Validations
  validates :date, presence: true
  validates :emotion, presence: true
  validates :intensity, numericality: { only_integer: true, greater_than: 0, less_than_or_equal_to: 10 }, allow_nil: true

  # Scopes
  scope :recent, -> { order(date: :desc) }
  scope :from_last_week, -> { where(date: 1.week.ago..Date.today) }
  scope :from_last_month, -> { where(date: 1.month.ago..Date.today) }

  # Méthodes d'instance
  def intensity_label
    case intensity
    when 1..3 then "Faible"
    when 4..7 then "Modérée"
    when 8..10 then "Intense"
    else "Non spécifiée"
    end
  end

  def emotion_type
    case emotion.downcase
    when /joie|bonheur|content|heureux|serein/ then "Positive"
    when /triste|tristesse|déprim|malheur/ then "Négative"
    when /colère|énervé|furieux|frustré/ then "Négative"
    when /anxiété|angoisse|stress|inquiet|peur/ then "Négative"
    when /calme|paisible|relax/ then "Positive"
    else "Neutre"
    end
  end

  def emotion_emoji
    case emotion.downcase
    when /joie|bonheur|content|heureux/ then "😊"
    when /triste|tristesse|déprim|malheur/ then "😢"
    when /colère|énervé|furieux|frustré/ then "😡"
    when /anxiété|angoisse|stress|inquiet|peur/ then "😨"
    when /calme|paisible|relax/ then "😌"
    when /fatigue|épuisé/ then "😴"
    when /surprise|étonné|choqué/ then "😲"
    when /confus|perplexe/ then "🤔"
    when /amour|aimant|affectueux/ then "❤️"
    else "😐"
    end
  end

  # Classe méthodes pour les statistiques
  def self.emotion_frequency
    group(:emotion).count.sort_by { |_, count| -count }
  end
end
