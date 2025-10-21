class EmotionEntriesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_emotion_entry, only: [:show, :edit, :update, :destroy]

  def index
    @emotion_entries = current_user.emotion_entries

    # Filtrage par date
    if params[:start_date].present? && params[:end_date].present?
      start_date = Date.parse(params[:start_date])
      end_date = Date.parse(params[:end_date])
      @emotion_entries = @emotion_entries.where(date: start_date..end_date)
    elsif params[:start_date].present?
      start_date = Date.parse(params[:start_date])
      @emotion_entries = @emotion_entries.where("date >= ?", start_date)
    elsif params[:end_date].present?
      end_date = Date.parse(params[:end_date])
      @emotion_entries = @emotion_entries.where("date <= ?", end_date)
    end

    # Filtrage par émotion
    if params[:emotion].present?
      @emotion_entries = @emotion_entries.where("emotion ILIKE ?", "%#{params[:emotion]}%")
    end

    # Tri par date (par défaut desc)
    sort_direction = params[:sort] == 'asc' ? 'asc' : 'desc'
    @emotion_entries = @emotion_entries.order(date: sort_direction)

    # Pour l'analyse des émotions
    @emotion_counts = current_user.emotion_entries
                                 .where(date: 1.month.ago..Date.today)
                                 .group(:emotion)
                                 .count
                                 .sort_by { |_, count| -count }
                                 .first(5)
                                 .to_h
  end

  def show
  end

  def new
    @emotion_entry = current_user.emotion_entries.new(date: Date.today)
  end

  def create
    @emotion_entry = current_user.emotion_entries.new(emotion_entry_params)
    if @emotion_entry.save
      redirect_to emotion_entries_path, notice: "Entrée émotion ajoutée avec succès."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @emotion_entry.update(emotion_entry_params)
      redirect_to emotion_entries_path, notice: "Entrée émotion mise à jour avec succès."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @emotion_entry.destroy
    redirect_to emotion_entries_path, notice: "Entrée émotion supprimée avec succès."
  end

  private

  def set_emotion_entry
    @emotion_entry = current_user.emotion_entries.find(params[:id])
  end

  def emotion_entry_params
    params.require(:emotion_entry).permit(:emotion, :date, :intensity, :notes)
  end
end
