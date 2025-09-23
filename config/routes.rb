Rails.application.routes.draw do
  # Devise User Auth
  devise_for :users

  # Root je nach Login
  unauthenticated do
    root to: "home#index"
  end

  authenticated :user do
    root to: "dashboard#index", as: :authenticated_root
  end

  # Dashboard & statische Seiten
  get "/dashboard", to: "dashboard#index"
  get "/roadmap", to: "roadmap#index"
  get "/community", to: "community#index"
  get "/nomadcoaching", to: "nomadcoaching#index"

  # Ressourcen (RESTful)
  resources :courses do
    resources :jobs, only: [ :index, :show ]
    resources :user_progresses, only: [ :index, :show, :edit, :update ]
  end

  resources :companies do
    resources :jobs, only: [ :index, :show ]
  end

  resources :nomad_coaches do
    resources :nomad_apprentices, only: [ :index, :show, :new, :create ]
  end

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
