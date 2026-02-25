Rails.application.routes.draw do
  root "home#index"

  resources :products, only: [ :index, :show ], param: :slug

  resource :cart, only: [ :show ] do
    post :add
    patch :update
    delete :remove
  end

  resource :checkout, only: [ :new, :create ]
  resources :orders, only: [ :show ]

  namespace :admin do
    root "products#index"
    resources :products
    resources :orders, only: [ :index, :show, :update ]
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
