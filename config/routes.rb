Rails.application.routes.draw do
  # Mount letter_opener_web for email preview
  mount LetterOpenerWeb::Engine, at: "/letter_opener"

  # Test email routes
  get  '/test_emails', to: 'test_emails#index', as: :test_emails
  post '/test_emails/send_sample', to: 'test_emails#send_sample'
  post '/test_emails/send_attachment', to: 'test_emails#send_attachment'
  post '/test_emails/send_rich', to: 'test_emails#send_rich'

  # Redirect root to test emails page
  root to: redirect('/test_emails')

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
end
