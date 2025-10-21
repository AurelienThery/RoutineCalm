class RoutinesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_routine, only: [:edit, :update, :destroy]

  def index
    @routines = current_user.routines
  end

  def new
    @routine = current_user.routines.new
  end

  def create
    @routine = current_user.routines.new(routine_params)
    if @routine.save
      redirect_to routines_path, notice: "Routine créée avec succès."
    else
      render :new
    end
  end

  def edit; end

  def update
    if @routine.update(routine_params)
      redirect_to routines_path, notice: "Routine mise à jour avec succès."
    else
      render :edit
    end
  end

  def destroy
    @routine.destroy
    redirect_to routines_path, notice: "Routine supprimée."
  end

  private

  def set_routine
    @routine = current_user.routines.find(params[:id])
  end

  def routine_params
    params.require(:routine).permit(:name)
  end
end
