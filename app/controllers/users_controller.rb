class UsersController < ApplicationController
  before_action :authenticate_user!, only: [ :profile, :update_profile ]
  before_action :set_current_user, only: [ :profile, :update_profile ]
  before_action :set_target_user, only: [ :show ]

  # Show public profile
  def show
    # Render public profile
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

  # Search player feature
  def index
    @query = params[:q].to_s.strip

    if @query.present?
      sanitized = ActiveRecord::Base.sanitize_sql_like(@query)
      @users = User.where("username ILIKE ?", "%#{sanitized}%").order(:username, :id)
    else
      @users = User.none
    end
  end


  private
  def profile_params
    params.require(:user).permit(:username, :gravatar_email, :note)
  end

  def set_current_user
    @user = current_user
  end

  def set_target_user
    @user = User.find(params[:id])
  end
end
