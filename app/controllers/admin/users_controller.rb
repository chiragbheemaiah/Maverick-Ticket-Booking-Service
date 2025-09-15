class Admin::UsersController < ApplicationController
  before_action :set_user, only: %i[ show edit update destroy ]
  before_action :authenticate_user! # Ensure the user is signed in for certain actions
  before_action :check_user_role

  def index
    @users = User.all
    if params[:filter_applied]
      train_number = params[:train_number]
      unless train_number.blank?
        train = Train.find_by_train_number(train_number)
        if train
          tickets = Ticket.where(train_id: train.id)
          user_ids = tickets.pluck(:user_id)
          @users = User.where(id: user_ids)
        else
          @users = User.none
        end
      end
    end
    # puts "IN INDEX METHOD"
  end

  def show
    @user = User.find(params[:id])
  end

  def new
    @user = User.new
  end

  def edit
    @user = User.find(params[:id])
  end

  def create
    @user = User.new(user_params)

    respond_to do |format|
      if @user.save
        format.html { redirect_to admin_users_url, notice: "User was successfully created." }
        format.json { render :show, status: :created, location: @user }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @user.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    @user = User.find(params[:id])
    # puts "in update method"
    respond_to do |format|
      if @user.update(user_params)
        format.html { redirect_to admin_users_url, notice: "User was successfully updated." }
        format.json { render :show, status: :ok, location: @user }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @user.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @user.destroy

    respond_to do |format|
      format.html { redirect_to admin_users_url, notice: "User was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def check_user_role
    if current_user.user_type != USER_TYPE_ADMIN
      redirect_to root_path, alert: "You are not authorized to perform this action."
    end
  end

  def user_params
    params.require(:user).permit(:name, :address, :phone_number, :credit_card_number, :user_type, :email, :password, :username, :password_confirmation)
  end
end
