Rails.application.routes.draw do
  # Instruments CRUD
  resources :instruments

  # Pricing APIs
  get '/crypto_prices/latest', to: 'crypto_prices#latest'
  post '/crypto_prices/update_random', to: 'crypto_prices#update_random'

  # Order APIs
  resources :orders, only: [:create, :update, :show] do
    collection do
      get 'open' # This creates the /orders/open route
    end
  end
end