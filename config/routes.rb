  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
  Rails.application.routes.draw do
    get "auth/sign_in"
    get "auth/sign_up"
    # Health check
    get "up" => "rails/health#show", as: :rails_health_check

    # Root route
    root "homes#index"

    # Articles routes
    resources :articles, except: [ :index ]

    # Auth routes
    get "sign_in", to: "auth#sign_in"
    get "sign_up", to: "auth#sign_up"
    post "sign_in", to: "auth#create_session"
    post "sign_up", to: "auth#create_user"
  end
