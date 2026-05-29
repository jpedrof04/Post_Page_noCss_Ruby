Rails.application.routes.draw do
  root "posts#index"

  resources :users, only: [:new, :create]
  resources :posts, only: [:index, :new, :create]

  # isso tipo que cria as rotas automaticamente, tipo:
  # get "/posts", to: "posts#index"
  # get "/posts/new", to: "posts#new"
  # post "/posts", to: "posts#create"
  # etc...

end