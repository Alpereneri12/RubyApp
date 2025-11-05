Rails.application.routes.draw do
  # Ana sayfaya (/) gelen istekleri "pages" controller'ındaki "home" action'ına yönlendir.
  root "pages#home"
  post "/greet", to: "pages#greet"
  # Sadece listeleme (index) ve detay (show) aksiyonları
  resources :products, only: [:index, :show]
  # API testini kolaylaştırmak için diğer modelleri de ekleyebiliriz:
  resources :users, only: [:index, :show]
end