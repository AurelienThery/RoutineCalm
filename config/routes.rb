Rails.application.routes.draw do
  # Routes pour Devise (authentification)
  devise_for :users

  # Routes pour EmotionEntries
  resources :emotion_entries, only: [:index, :new, :create]

  # Routes pour Routines et RoutineSteps
  resources :routines do
    resources :routine_steps
  end

  # Page d'accueil
  root to: "home#index"
end
