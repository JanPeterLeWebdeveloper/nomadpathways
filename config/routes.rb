Rails.application.routes.draw do
  # Devise für User
  devise_for :users

  # Root je nach Login
  unauthenticated do
    root to: "home#index"
  end

  authenticated :user do
    root to: "dashboard#index", as: :authenticated_root
  end

  # Dashboard
  get "/dashboard", to: "dashboard#index"

  # Courses
  resources :courses, only: [ :index, :show ]

  # Jobs
  resources :jobs, only: [ :index, :show ]

  # Companies
  resources :companies, only: [ :index, :show ]

  # Nomad Coaching
  get "/nomadcoaching", to: "nomadcoaching#index"
  resources :nomad_coaches, only: [ :index, :show, :new, :edit ]
  resources :nomad_apprentices, only: [ :index, :show, :new, :edit ]

  # Community
  get "/community", to: "community#index"

  # Roadmap
  get "/roadmap", to: "roadmap#index"

  # Investments (Short-term / Long-term)
  namespace :investments do
    get "/short_term", to: "short_term#index"
    get "/long_term", to: "long_term#index"
  end

  # Personal Coaching Booking
  resources :coach_sessions, only: [ :index, :new, :create, :show ]

  # Health check
  get "/up", to: "rails/health#show", as: :rails_health_check
end
