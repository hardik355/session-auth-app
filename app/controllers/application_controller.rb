class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  before_action :authenticate_user
  helper_method :current_user  # Allow access to current_user in views
  skip_before_action :authenticate_user, only: [:new, :create]  # Allow login/signup pages
  
  private
  def authenticate_user
    @current_user = User.find_by(id: session[:user_id])
    redirect_to login_path, alert: "Please log in" unless @current_user
  end

  def current_user
    @current_user
  end
end
