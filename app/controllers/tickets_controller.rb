class TicketsController < ApplicationController
  load_and_authorize_resource
  before_action :set_ticket, only: %i[ show edit update destroy ]
  before_action :authenticate_user!

  # GET /tickets or /tickets.json
  def index
    if current_user.user_type == USER_TYPE_ADMIN
      @tickets = Ticket.all
    else
      @tickets = Ticket.where("user_id = ? OR friend_email = ?", current_user.id, current_user.email)
    end
  end

  # GET /tickets/1 or /tickets/1.json
  def show
    @train = @ticket.train
    @user = @ticket.user
  end

  # GET /tickets/new
  def new
    @ticket = Ticket.new
    if params[:train_id]
      @train = Train.find(params[:train_id])
      @ticket = @train.tickets.build
    end
    if params[:friend_booking]
      @is_friend_booking = true
    else
      @is_friend_booking = false
    end
    @ticket.user_id = current_user.id
  end

  # GET /tickets/1/edit
  def edit
    @train = @ticket.train
    @user = @ticket.user
  end

  # POST /tickets or /tickets.json
  def create
    @ticket = Ticket.new(ticket_params)
    @ticket.user_id = current_user.id
    @ticket.price = @ticket.train.ticket_price * @ticket.count
    if @ticket.friend_email
      friend = User.find_by_email(@ticket.friend_email)
      if friend
        if @ticket.train.seats_left >= @ticket.count
          respond_to do |format|
            if @ticket.save
              @ticket.train.decrement(:seats_left, @ticket.count)
              @ticket.train.save
              format.html { redirect_to ticket_url(@ticket), notice: "Ticket was successfully created." }
              format.json { render :show, status: :created, location: @ticket }
            else
              flash[:error] = "Failed to create the ticket."
              flash[:errors] = @ticket.errors.full_messages
              if @ticket.friend_email
                format.html { redirect_to new_ticket_path(train_id: @ticket.train_id, friend_booking: true) }
              else
                format.html { redirect_to new_ticket_path(train_id: @ticket.train_id, friend_booking: false) }
              end
              format.json { render json: @ticket.errors, status: :unprocessable_entity }
            end
          end
        else
          flash[:error] = "No seats left."
          flash[:errors] = @ticket.errors.full_messages
          respond_to do |format|
            if @ticket.friend_email
              format.html { redirect_to new_ticket_path(train_id: @ticket.train_id, friend_booking: true) }
            else
              format.html { redirect_to new_ticket_path(train_id: @ticket.train_id, friend_booking: false) }
            end
            format.json { render json: @ticket.errors, status: :unprocessable_entity }
          end
        end
      else
        respond_to do |format|
          format.html { render :new, status: :unprocessable_entity, error: "User not found" }
          format.json { render json: @ticket.errors, status: :unprocessable_entity }
        end
      end
    else
      @ticket.user_id = current_user.id
      @ticket.friend_email = current_user.email
      if @ticket.train.seats_left >= @ticket.count
        respond_to do |format|
          if @ticket.save
            @ticket.train.decrement(:seats_left, @ticket.count)
            @ticket.train.save
            format.html { redirect_to ticket_url(@ticket), notice: "Ticket was successfully created." }
            format.json { render :show, status: :created, location: @ticket }
          else
            flash[:error] = "Failed to create the ticket."
            flash[:errors] = @ticket.errors.full_messages
            if @ticket.friend_email
              format.html { redirect_to new_ticket_path(train_id: @ticket.train_id, friend_booking: true) }
            else
              format.html { redirect_to new_ticket_path(train_id: @ticket.train_id, friend_booking: false) }
            end
            format.json { render json: @ticket.errors, status: :unprocessable_entity }
          end
        end
      else
        flash[:error] = "No seats left"
        flash[:errors] = @ticket.errors.full_messages
        respond_to do |format|
          if @ticket.friend_email
            format.html { redirect_to new_ticket_path(train_id: @ticket.train_id, friend_booking: true) }
          else
            format.html { redirect_to new_ticket_path(train_id: @ticket.train_id, friend_booking: false) }
          end
          format.json { render json: @ticket.errors, status: :unprocessable_entity }
        end
      end
    end

  end

  # PATCH/PUT /tickets/1 or /tickets/1.json
  def update
    @ticket.price = @ticket.train.ticket_price * @ticket.count
    respond_to do |format|
      if @ticket.update(ticket_params)
        format.html { redirect_to ticket_url(@ticket), notice: "Ticket was successfully updated." }
        format.json { render :show, status: :ok, location: @ticket }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @ticket.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /tickets/1 or /tickets/1.json
  def destroy
    @ticket.train.increment(:seats_left, @ticket.count)
    @ticket.train.save
    @ticket.destroy
    respond_to do |format|
      format.html { redirect_to tickets_url, notice: "Ticket was cancelled successfully." }
      format.json { head :no_content }
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_ticket
    @ticket = Ticket.find(params[:id])
  end

  # Only allow a list of trusted parameters through.
  def ticket_params
    params.require(:ticket).permit(:confirmation_number, :train_id, :user_id, :count, :friend_email)
  end

end
