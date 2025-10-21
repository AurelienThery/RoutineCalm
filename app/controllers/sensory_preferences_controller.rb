class SensoryPreferencesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_sensory_preference, only: [:edit, :update, :destroy]

  def index
    @visual_preferences = current_user.sensory_preferences.by_category('visual')
    @auditory_preferences = current_user.sensory_preferences.by_category('auditory')
    @tactile_preferences = current_user.sensory_preferences.by_category('tactile')
    @other_preferences = current_user.sensory_preferences.where.not(
      category: ['visual', 'auditory', 'tactile']
    )
  end

  def new
    @sensory_preference = current_user.sensory_preferences.new
  end

  def create
    @sensory_preference = current_user.sensory_preferences.new(sensory_preference_params)

    if @sensory_preference.save
      redirect_to sensory_preferences_path, notice: "Préférence sensorielle ajoutée avec succès."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @sensory_preference.update(sensory_preference_params)
      redirect_to sensory_preferences_path, notice: "Préférence sensorielle mise à jour."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @sensory_preference.destroy
    redirect_to sensory_preferences_path, notice: "Préférence sensorielle supprimée."
  end

  private

  def set_sensory_preference
    @sensory_preference = current_user.sensory_preferences.find(params[:id])
  end

  def sensory_preference_params
    params.require(:sensory_preference).permit(
      :category, :stimulus_type, :sensitivity_level,
      :is_aversive, :is_calming, :notes
    )
  end
end
