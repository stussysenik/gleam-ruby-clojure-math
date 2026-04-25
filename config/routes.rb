Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check
  get "chat/stream" => "streams#show", as: :chat_stream
  root "workspace#show"
end
