class RoutineStepsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_routine
  before_action :set_routine_step, only: [:edit, :update, :destroy, :move_up, :move_down]
  before_action :check_premium_for_multiple_steps, only: [:new, :create]

  def new
    @routine_step = @routine.routine_steps.new
    # Définir l'ordre par défaut comme le prochain disponible
    @routine_step.order = @routine.routine_steps.maximum(:order).to_i + 1
  end

  def create
    @routine_step = @routine.routine_steps.new(routine_step_params)
    if @routine_step.save
      redirect_to routines_path, notice: "Étape ajoutée à la routine."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @routine_step.update(routine_step_params)
      redirect_to routines_path, notice: "Étape mise à jour."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @routine_step.destroy
    # Réordonner les étapes restantes
    @routine.routine_steps.where("order > ?", @routine_step.order).update_all("order = order - 1")
    redirect_to routines_path, notice: "Étape supprimée."
  end

  def move_up
    if @routine_step.order > 1
      # Trouver l'étape précédente
      previous_step = @routine.routine_steps.find_by(order: @routine_step.order - 1)
      if previous_step
        # Échanger les ordres
        previous_step.update(order: @routine_step.order)
        @routine_step.update(order: @routine_step.order - 1)
      end
    end
    redirect_to routines_path
  end

  def move_down
    next_step = @routine.routine_steps.find_by(order: @routine_step.order + 1)
    if next_step
      # Échanger les ordres
      next_step.update(order: @routine_step.order)
      @routine_step.update(order: @routine_step.order + 1)
    end
    redirect_to routines_path
  end

  private

  def set_routine
    @routine = current_user.routines.find(params[:routine_id])
  end

  def set_routine_step
    @routine_step = @routine.routine_steps.find(params[:id])
  end

  def routine_step_params
    params.require(:routine_step).permit(:description, :order, :duration)
  end

  def check_premium_for_multiple_steps
    if !current_user.premium? && @routine.routine_steps.count >= 5
      redirect_to routines_path, alert: "La version gratuite est limitée à 5 étapes par routine. Passez à la version premium pour en ajouter davantage."
    end
  end
end
