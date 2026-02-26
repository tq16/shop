Rails.application.routes.draw do
  get 'carts/show'
  get 'carts/destroy'
  get 'line_items/create'
  get 'line_items/destroy'
  resources :products
  resources :line_items, only: [:create, :destroy]
  resources :carts, only: [:show, :destroy]

  devise_for :users, controllers: { registrations: 'registrations' }
  root 'products#index'
end
