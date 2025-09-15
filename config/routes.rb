Rails.application.routes.draw do
  resources :reviews
  resources :tickets
  resources :trains
  # devise_for :users
  get 'home/index'
  root 'home#index'
  # config/routes.rb

  # Map a custom GET route to a specific controller action
  # get '/users', to: 'users_controller#index'

  # config/routes.rb


  # # Map a custom POST route
  # post '/custom_route', to: 'custom_controller#create_custom'

  # config/routes.rb
  # resources :users
  devise_for :users, controllers: { registrations: "users/registrations" }

  namespace :admin do
    resources :users
  end
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
