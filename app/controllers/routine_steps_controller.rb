class RoutineStepsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_routine
  before_action :set_routine_step, only: [:edit, :update, :destroy]

  def new
    @routine_step = @routine.routine_steps.new
  end

  def create
    @routine_step = @routine.routine_steps.new(routine_step_params)
    if @routine_step.save
      redirect_to routines_path, notice: "Étape ajoutée à la routine."
    else
      render :new
    end
  end

  def edit; end

  def update
    if @routine_step.update(routine_step_params)
      redirect_to routines_path, notice: "Étape mise à jour."
    else
      render :edit
    end
  end

  def destroy
    @routine_step.destroy
    redirect_to routines_path, notice: "Étape supprimée."
  end

  private

  def set_routine
    @routine = current_user.routines.find(params[:routine_id])
  end

  def set_routine_step
    @routine_step = @routine.routine_steps.find(params[:id])
  end

  def routine_step_params
    params.require(:routine_step).permit(:description, :order)
  end
end
