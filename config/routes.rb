Rails.application.routes.draw do
  root "restaurants#index"

  get 'about', to: 'pages#about'

  resources :restaurants
  resources :cuisines
end