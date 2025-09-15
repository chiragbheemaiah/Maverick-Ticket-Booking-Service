class ReviewsController < ApplicationController
  load_and_authorize_resource
  before_action :set_review, only: %i[ show edit update destroy ]
  before_action :authenticate_user!

  # GET /reviews or /reviews.json
  def index
    @reviews = Review.all

    if params[:filter_applied]
      user_name = params[:user_name]
      train_number = params[:train_number]
      unless user_name.blank?
        user = User.where("name COLLATE NOCASE = ?", user_name)
        if user
          user_ids = user.pluck(:id)
          @reviews = @reviews.where(user_id: user_ids)
        end
        # @reviews = @reviews.where("user_id in :user_ids", user_ids: users.id)
      end
      unless train_number.blank?
        train = Train.find_by(train_number: train_number)
        if train
          @reviews = @reviews.where(:train_id => train.id)
        end
      end
    end
  end

  # GET /reviews/1 or /reviews/1.json
  def show
  end

  # GET /reviews/new
  def new
    @train = Train.find(params[:train_id])
    @user = User.find(params[:user_id])
    @review = @train.reviews.build
    @review.user_id = @user.id
  end

  # GET /reviews/1/edit
  def edit
    @train = @review.train
    @user = @review.user
  end

  # POST /reviews or /reviews.json
  def create
    @review = Review.new(review_params)

    respond_to do |format|
      if @review.save
        # @review.train.decrement(:seats_left, @ticket.count)
        train_rating = @review.train.reviews.average(:rating)
        @review.train.update(:rating => train_rating)
        # @review.train.save
        format.html { redirect_to review_url(@review), notice: "Review was successfully created." }
        format.json { render :show, status: :created, location: @review }
      else
        flash[:error] = "Creation failed!"
        flash[:errors] = @review.errors.full_messages
        format.html { redirect_to new_review_path(train_id: @review.train_id, user_id: @review.user_id) }
        format.json { render json: @review.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /reviews/1 or /reviews/1.json
  def update
    @train = @review.train
    @user = @review.user
    respond_to do |format|
      if @review.update(review_params)
        train_rating = @review.train.reviews.average(:rating)
        @review.train.update(:rating => train_rating)
        format.html { redirect_to review_url(@review), notice: "Review was successfully updated." }
        format.json { render :show, status: :ok, location: @review }
      else
        flash[:error] = "Update failed!"
        flash[:errors] = @review.errors.full_messages
        format.html { redirect_to new_review_path(train_id: @review.train_id, user_id: @review.user_id) }
        format.json { render json: @review.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /reviews/1 or /reviews/1.json
  def destroy
    train = @review.train
    @review.destroy
    train_rating = train.reviews.average(:rating)
    train.update(:rating => train_rating)
    respond_to do |format|
      format.html { redirect_to reviews_url, notice: "Review was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_review
    @review = Review.find(params[:id])
  end

  # Only allow a list of trusted parameters through.
  def review_params
    params.require(:review).permit(:rating, :feedback, :train_id, :user_id)
  end
end
