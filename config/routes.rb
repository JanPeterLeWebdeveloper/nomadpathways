Rails.application.routes.draw do
  # Devise für User
  devise_for :users

  # Root je nach Login-Status
  devise_scope :user do
    authenticated :user do
      root to: "dashboard#index", as: :authenticated_root
    end

    unauthenticated do
      root to: "home#index", as: :unauthenticated_root
    end
  end

  # Dashboard (zusätzlich)
  get "/dashboard", to: "dashboard#index"

  # Beispiele: Courses, Jobs, Companies
  resources :courses, only: [ :index, :show ]
  resources :jobs, only: [ :index, :show ]
  resources :companies, only: [ :index, :show ]

  # Nomad Coaching
  get "/nomadcoaching", to: "nomadcoaching#index"
  resources :nomad_coaches, only: [ :index, :show, :new, :edit ]
  resources :nomad_apprentices, only: [ :index, :show, :new, :edit ]

  # Community & Roadmap
  get "/community", to: "community#index"
  get "/roadmap", to: "roadmap#index"

  # Investments (Short-term / Long-term)
  namespace :investments do
    get "/short_term", to: "short_term#index"
    get "/long_term", to: "long_term#index"
  end

  # Personal Coaching Booking
  resources :coach_sessions, only: [ :index, :new, :create, :show ]

  # Health check (optional)
  get "/up", to: "rails/health#show", as: :rails_health_check
end
