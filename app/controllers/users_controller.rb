class UsersController < ApplicationController
  before_action :authenticate_user!

  # Show public profile
  def show
    # Render public profile
    @user = User.find(params[:id])
  end

  # View private profile
  def profile
    @user = current_user
  end

  def update_profile
    @user = current_user

    if @user.update(profile_params)
      redirect_to profile_path, notice: "Profile has been updated successfully."
    else
      render :profile, status: :unprocessable_entity
    end
  end


  private
  def profile_params
    params.require(:user).permit(:username, :gravatar_email, :note)
  end
end
