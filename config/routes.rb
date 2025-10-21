Rails.application.routes.draw do
  # Routes pour Devise (authentification)
  devise_for :users

  # Routes pour EmotionEntries
  resources :emotion_entries

  # Routes pour Routines et RoutineSteps
  resources :routines do
    resources :routine_steps do
      member do
        patch :move_up
        patch :move_down
      end
    end
  end

  # Routes pour les exercices de respiration
  resources :breathing_exercises do
    member do
      get :practice
    end
    collection do
      get :public_index, path: 'public'
    end
  end

  # Routes pour les préférences sensorielles
  resources :sensory_preferences

  # Routes pour la version Premium
  resources :subscriptions, only: [:new, :create, :show]
  get 'pricing', to: 'subscriptions#pricing'

  # Routes pour les notifications
  resources :notifications, only: [:index, :show, :update]

  # Routes pour les préférences d'accessibilité
  resource :accessibility, only: [:edit, :update]

  # API pour les charts
  namespace :api do
    resources :charts, only: [] do
      collection do
        get :emotions_by_day
        get :emotions_distribution
      end
    end
  end

  # Page d'accueil et pages informatives
  root to: "home#index"
  get 'about', to: 'home#about'
  get 'contact', to: 'home#contact'
  get 'faq', to: 'home#faq'
  get 'sensory_tools', to: 'home#sensory_tools'
  get 'accessibility', to: 'home#accessibility'
end
