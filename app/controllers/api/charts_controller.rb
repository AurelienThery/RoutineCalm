class Api::ChartsController < ApplicationController
  before_action :authenticate_user!

  def emotions_by_day
    # Données pour un graphique montrant l'évolution des émotions au fil du temps
    entries = current_user.emotion_entries.where(date: 30.days.ago..Date.today)
                          .order(date: :asc)

    dates = entries.pluck(:date).uniq
    emotions_data = {}

    entries.group_by(&:emotion).each do |emotion, entries_for_emotion|
      emotions_data[emotion] = dates.map do |date|
        entry = entries_for_emotion.find { |e| e.date == date }
        entry ? entry.intensity || 5 : nil
      end
    end

    render json: {
      labels: dates.map { |d| d.strftime("%d/%m") },
      datasets: emotions_data.map do |emotion, data|
        {
          label: emotion,
          data: data,
          fill: false
        }
      end
    }
  end

  def emotions_distribution
    # Données pour un graphique en camembert montrant la distribution des émotions
    emotion_counts = current_user.emotion_entries.where(date: 30.days.ago..Date.today)
                                .group(:emotion)
                                .count

    render json: {
      labels: emotion_counts.keys,
      datasets: [{
        data: emotion_counts.values,
        backgroundColor: generate_colors(emotion_counts.size)
      }]
    }
  end

  private

  def generate_colors(count)
    # Génère une palette de couleurs aléatoires pour les graphiques
    colors = []
    count.times do
      colors << "hsl(#{rand(360)}, 70%, 60%)"
    end
    colors
  end
end
