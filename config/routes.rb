Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :challenges do
        get 'leaderboard', to: 'leaderboards#show'
      end
    end
  end
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"

  namespace :api do
    namespace :v1 do
      resources :participations, only: [:index, :show, :create, :destroy] do
        member do
          patch :complete
        end
      end
      resources :challenges, only: [:index, :show, :create, :destroy]
      resources :invitations, only: [:index, :show, :create, :destroy] do
        member do
          patch :accept
          patch :reject
        end
      end
    end
  end
end
