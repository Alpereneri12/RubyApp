Rails.application.routes.draw do
  # Sadece listeleme (index) ve detay (show) aksiyonları
  resources :products, only: [:index, :show]
  # API testini kolaylaştırmak için diğer modelleri de ekleyebiliriz:
  resources :users, only: [:index, :show]
end