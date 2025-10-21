class BreathingExercisesController < ApplicationController
  before_action :authenticate_user!, except: [:public_index, :practice]
  before_action :set_breathing_exercise, only: [:show, :edit, :update, :destroy, :practice]
  before_action :verify_exercise_access, only: [:show, :practice]
  before_action :verify_ownership, only: [:edit, :update, :destroy]

  def index
    @breathing_exercises = current_user.breathing_exercises

    # Filtrage par type
    filter_params.each do |param, value|
      next unless value == "1" || value == true
      @breathing_exercises = @breathing_exercises.where(param => true)
    end

    # Tri par difficulté ou date
    if params[:sort] == "difficulty_asc"
      @breathing_exercises = @breathing_exercises.order(difficulty_level: :asc)
    elsif params[:sort] == "difficulty_desc"
      @breathing_exercises = @breathing_exercises.order(difficulty_level: :desc)
    else
      @breathing_exercises = @breathing_exercises.order(created_at: :desc)
    end
  end

  def public_index
    @breathing_exercises = BreathingExercise.public_exercises

    # Filtrage par type
    filter_params.each do |param, value|
      next unless value == "1" || value == true
      @breathing_exercises = @breathing_exercises.where(param => true)
    end

    # Filtrage par difficulté
    if params[:difficulty_level].present?
      @breathing_exercises = @breathing_exercises.by_difficulty(params[:difficulty_level].to_i)
    end

    render :index
  end

  def show
  end

  def new
    @breathing_exercise = current_user.breathing_exercises.new
  end

  def create
    @breathing_exercise = current_user.breathing_exercises.new(breathing_exercise_params)

    if @breathing_exercise.save
      redirect_to breathing_exercises_path, notice: "Exercice de respiration créé avec succès."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @breathing_exercise.update(breathing_exercise_params)
      redirect_to breathing_exercises_path, notice: "Exercice de respiration mis à jour."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @breathing_exercise.destroy
    redirect_to breathing_exercises_path, notice: "Exercice de respiration supprimé."
  end

  def practice
    # La vue practice affiche l'animation de respiration guidée
  end

  private

  def set_breathing_exercise
    @breathing_exercise = BreathingExercise.find(params[:id])
  end

  def verify_exercise_access
    unless @breathing_exercise.public? || (current_user && @breathing_exercise.user_id == current_user.id)
      redirect_to breathing_exercises_path, alert: "Vous n'avez pas accès à cet exercice."
    end
  end

  def verify_ownership
    unless current_user && @breathing_exercise.user_id == current_user.id
      redirect_to breathing_exercises_path, alert: "Vous ne pouvez modifier que vos propres exercices."
    end
  end

  def breathing_exercise_params
    params.require(:breathing_exercise).permit(
      :name, :description, :inhale_duration, :hold_duration, :exhale_duration,
      :hold_after_exhale_duration, :cycles, :difficulty_level, :public,
      :anxiety_focused, :focus_enhancing, :sleep_aid
    )
  end

  def filter_params
    params.permit(:anxiety_focused, :focus_enhancing, :sleep_aid)
  end
end
