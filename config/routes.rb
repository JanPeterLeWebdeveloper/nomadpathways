Rails.application.routes.draw do
  get "nomadcoaching/index"
  get "community/index"
  get "roadmap/index"
  devise_for :users

  # Root je nach Login
  unauthenticated do
    root to: "home#index"
  end

  authenticated :user do
    root to: "dashboard#index", as: :authenticated_root
  end

  # Statische Seiten
  get "/dashboard", to: "dashboard#index"
  get "/roadmap", to: "roadmap#index"
  get "/community", to: "community#index"
  get "/nomadcoaching", to: "nomadcoaching#index"

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
