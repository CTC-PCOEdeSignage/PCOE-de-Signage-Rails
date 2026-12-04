Rails.application.routes.draw do
  resources :screens, only: [:index, :show]

  resources :rooms, only: [:index] do
    get :policies, on: :collection

    resources :event_requests, only: [:new, :create, :show] do
      resource :confirmation, only: [:show] do
        get :verify
      end
    end
  end

  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)

  authenticate :admin_user do
    mount SolidErrors::Engine, at: "/solid_errors"
  end

  root to: redirect("/rooms")
end
