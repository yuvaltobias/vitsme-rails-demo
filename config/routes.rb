Rails.application.routes.draw do
  root "pages#home"

  get  "auth/vitsme/callback", to: "sessions#create"
  post "auth/vitsme/callback", to: "sessions#create"
  get  "auth/failure",         to: "sessions#failure"
  delete "logout",             to: "sessions#destroy"

  get "up" => "rails/health#show", as: :rails_health_check
end
