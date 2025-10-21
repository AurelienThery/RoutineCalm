class SubscriptionsController < ApplicationController
  before_action :authenticate_user!

  def pricing
    # Page de tarification
  end

  def new
    # Page de souscription avec formulaire de paiement
    if params[:plan].present?
      @plan = params[:plan]
    else
      redirect_to pricing_path
    end
  end

  def create
    # Simulation d'un processus d'abonnement
    # Dans une application réelle, vous intégreriez Stripe ou un autre processeur de paiement
    if params[:subscription][:plan] == "monthly" || params[:subscription][:plan] == "yearly"
      # Mise à jour du statut premium de l'utilisateur
      current_user.update(premium: true)

      # Création d'une notification de bienvenue premium
      current_user.notifications.create(
        title: "Bienvenue dans la version Premium !",
        content: "Vous avez maintenant accès à toutes les fonctionnalités premium de RoutineCalm. Profitez-en !",
        notification_type: "premium_offer"
      )

      redirect_to root_path, notice: "Félicitations ! Vous êtes maintenant un utilisateur premium."
    else
      flash.now[:alert] = "Une erreur s'est produite lors du traitement de votre abonnement."
      render :new
    end
  end

  def show
    # Affichage des détails de l'abonnement
  end

  private

  def subscription_params
    params.require(:subscription).permit(:plan)
  end
end
