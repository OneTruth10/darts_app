class SessionsController < ApplicationController
  skip_before_action :authenticate_user, only: [ :new, :create ]  # Allow access to login page

  def new
    # Renders the login form
  end

  def create
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      session[:user_id] = user.id  # Store user ID in session
      redirect_to users_path, notice: "Logged in successfully"
    else
      flash[:alert] = "Invalid email or password"
      render :new
    end
  end

  def destroy
    session[:user_id] = nil  # Clear session
    redirect_to login_path, notice: "Logged out successfully"
  end
end
