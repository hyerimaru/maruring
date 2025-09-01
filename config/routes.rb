Rails.application.routes.draw do
  root "invitations#index"

  resources :attendances, only: [:create]
  resources :messages,    only: [:create]
end
