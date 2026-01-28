Rails.application.routes.draw do
  root "dashboard#index"

  resource :settings, only: [ :edit, :update ]
  resources :decks, only: [ :index, :show ]
end
