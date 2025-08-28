class ApplicationController < ActionController::API
  # TEMP: Fake current_user for API testing. Replace with real authentication in production!  
  def current_user
    User.find_by(email: 'admin@example.com')
  end
end
