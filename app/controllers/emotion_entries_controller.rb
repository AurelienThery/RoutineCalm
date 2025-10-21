class EmotionEntriesController < ApplicationController
  before_action :authenticate_user!

  def index
    @emotion_entries = current_user.emotion_entries.order(date: :desc)
  end

  def new
    @emotion_entry = current_user.emotion_entries.new(date: Date.today)
  end

  def create
    @emotion_entry = current_user.emotion_entries.new(emotion_entry_params)
    if @emotion_entry.save
      redirect_to emotion_entries_path, notice: "Entrée émotion ajoutée avec succès."
    else
      render :new
    end
  end

  private

  def emotion_entry_params
    params.require(:emotion_entry).permit(:emotion, :date)
  end
end
