require "sidekiq/web" # require the web UI

Rails.application.routes.draw do
  mount Sidekiq::Web => "/sidekiq"
  resources :eating_preferences, only: [ :new, :create ]
  resources :restaurants, only: [ :index, :show ]

  get "up" => "rails/health#show", as: :rails_health_check
  root "restaurants#index"
end
