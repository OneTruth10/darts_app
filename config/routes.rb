Rails.application.routes.draw do
  root "home#index"
  devise_for :users, controllers: {
              registrations: "users/registrations"
  }

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Main navigation
  get "/play",        to: "home#index", as: :play
  get "/match",       to: "home#index", as: :match
  get "/practice",    to: "home#index", as: :practice_games
  get "/maths",       to: "home#index", as: :practice_maths
  get "/profile",     to: "users#profile", as: :profile
  patch "/profile",   to: "users#update_profile"
  get "/users/:id",   to: "users#show", as: :public_user_profile
  get "/stats",       to: "home#index", as: :stats
  get "/player",       to: "users#index", as: :find_player
  post "/player",      to: "users#index"
  get "/friends",     to: "home#index", as: :friends
  get "/about",       to: "home#index", as: :about_creator

  # Header
  get "/friend/chat", to: "home#index", as: :friends_chat

  # Footer
  get "/contact",     to: "home#index", as: :contact
  get "/rules",       to: "home#index", as: :rules
end
