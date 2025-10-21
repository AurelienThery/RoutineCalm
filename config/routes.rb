Rails.application.routes.draw do
  devise_for :users

  root to: "emotion_entries#index"

  resources :emotion_entries, only: [:index, :new, :create]
  resources :routines do
    resources :routine_steps, only: [:new, :create, :edit, :update, :destroy]
  end
end
