class RoutinesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_routine, only: [:show, :edit, :update, :destroy]
  before_action :check_premium_for_multiple_routines, only: [:new, :create]

  def index
    @routines = current_user.routines

    # Recherche par nom
    if params[:search].present?
      @routines = @routines.where("name ILIKE ?", "%#{params[:search]}%")
    end

    # Tri
    @routines = @routines.order(created_at: :desc)
  end

  def show
  end

  def new
    @routine = current_user.routines.new
  end

  def create
    @routine = current_user.routines.new(routine_params)
    if @routine.save
      redirect_to routines_path, notice: "Routine créée avec succès."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @routine.update(routine_params)
      redirect_to routines_path, notice: "Routine mise à jour avec succès."
    else
      render :edit, status: :unprocessable_entity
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
    params.require(:routine).permit(:name, :description, :category)
  end

  def check_premium_for_multiple_routines
    if !current_user.premium? && current_user.routines.count >= 2
      redirect_to routines_path, alert: "La version gratuite est limitée à 2 routines. Passez à la version premium pour en créer davantage."
    end
  end
end
