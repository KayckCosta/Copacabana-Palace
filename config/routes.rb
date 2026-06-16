Rails.application.routes.draw do
  resources :tasks
  devise_for :users

    # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  resources :hotels
  resources :hospedes
  resources :reservas

  get 'pdf_generator', to: 'pdf_generator#index'
  get 'generate_pdf', to: 'pdf_generator#generate_pdf'

  root "hotels#index"
end