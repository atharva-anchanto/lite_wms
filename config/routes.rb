Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  resources :products, only: [ :index, :show, :create, :destroy ]

  resources :inbounds, only: [ :index, :show, :create, :update, :destroy ] do
    member do
      post :complete
    end
  end

  resources :orders, only: [ :index, :show, :create, :update, :destroy ] do
    member do
      post :confirm
    end
  end
end
