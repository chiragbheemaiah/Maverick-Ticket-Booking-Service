class UsersController < ApplicationController
  # before_action :set_user, only: %i[ show edit update destroy ]
  before_action :authenticate_user! # Ensure the user is signed in for certain actions
  # before_action :check_user_role
  def index
    @users = User.all
  end

  # GET /trains/1 or /trains/1.json
  def show
    @user = User.find(params[:id])
  end

  # GET /trains/new
  def new
    @user = User.new
  end

  # GET /trains/1/edit
  def edit
    @user = User.find(params[:id])
  end

  # POST /trains or /trains.json
  def create
    @user = User.new(user_params)

    respond_to do |format|
      if @user.save
        format.html { redirect_to user_url(@user), notice: "User was successfully created." }
        format.json { render :show, status: :created, location: @user }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @user.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /trains/1 or /trains/1.json
  def update
    @user = User.find(params[:id])
    respond_to do |format|
      if @user.update(user_params)
        format.html { redirect_to user_url(@user), notice: "User was successfully updated." }
        format.json { render :show, status: :ok, location: @user }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @user.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /trains/1 or /trains/1.json
  def destroy
    @user.destroy

    respond_to do |format|
      format.html { redirect_to users_url, notice: "User was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  # def check_user_role
  #   if current_user.user_type != "admin"
  #     redirect_to root_path, alert: "You are not authorized to perform this action."
  #   end
  # end
  def user_params
    params.require(:user).permit(:name, :address, :phone_number, :credit_card_number, :user_type, :email, :password)
  end
end
