Rails.application.routes.draw do
  resources :jobs, only: %i[index show]

  get "up" => "rails/health#show", as: :rails_health_check

  root "jobs#index"
end
