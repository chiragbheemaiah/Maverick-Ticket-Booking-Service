require 'rails_helper'

RSpec.describe TrainsController, type: :controller do
  # Define a user and train instance for testing
  let(:user) { User.create(id: 1, email: "ben@gmail.com", password: "$2a$12$ncYsorSehKDKikIcHpPyG.e4nKhESQR.Nqe2dZ5nmX6HEmTwUH4XS", name: "Ben", phone_number: "9195213191", address: "123, Hames St", credit_card_number: "12341234272341234", user_type: "admin", username: "ben1978") }
  let(:train) { Train.create(train_number: 123, departure_station: "Station A", termination_station: "Station B",
                             departure_date: Date.tomorrow, arrival_date: Date.tomorrow, departure_time: Time.now,
                             arrival_time: Time.now + 1.hour, ticket_price: 10.99, train_capacity: 100, seats_left: 50) }
  let(:valid_attributes) do
    {
      # id: 1,
      train_number: '123',
      departure_station: 'Station A',
      termination_station: 'Station B',
      departure_date: Date.tomorrow,
      departure_time: Time.now,
      arrival_date: Date.tomorrow,
      arrival_time: Time.now + 2.hours,
      ticket_price: 50.0,
      train_capacity: 100,
      seats_left: 100,
    }
    end
  before do
    sign_in user
  end

  # Your tests go here
  describe "GET #index" do
    it "returns the index page" do
      get :index
      expect(response).to be_successful
    end

    it "assigns @trains with a list of trains" do
      train2 = Train.create(train_number: 456, departure_station: "Station A", termination_station: "Station B",
                                 departure_date: Date.tomorrow, arrival_date: Date.tomorrow + 1, departure_time: Time.now,
                                 arrival_time: Time.now + 1.hour, ticket_price: 10.99, train_capacity: 100,seats_left: 75)

      # expect(train2).to be_valid
      get :index
      expect(assigns(:trains)).to include(train2)
    end

  #
  #   it "renders the index template" do
  #     get :index
  #     expect(response).to render_template("index")
  #   end
  end

  describe 'GET #show' do
    it 'assigns the requested train as @train' do
      get :show, params: { id: train.to_param }
      expect(assigns(:train)).to eq(train)
    end
  end

  describe 'GET #new' do
    it 'assigns a new train as @train' do
      get :new, params: {}
      expect(assigns(:train)).to be_a_new(Train)
    end
  end

  describe 'GET #edit' do
    it 'assigns the requested train as @train' do
      get :edit, params: { id: train.to_param }
      expect(assigns(:train)).to eq(train)
    end
  end

  describe 'POST #create' do
    context 'with valid params' do
      it 'creates a new Train' do
        expect do
          post :create, params: { train: valid_attributes }
        end.to change(Train, :count).by(1)
      end

      it 'assigns a newly created train as @train' do
        post :create, params: { train: valid_attributes }
        expect(assigns(:train)).to be_a(Train)
        expect(assigns(:train)).to be_persisted
      end
    end
  end

  describe 'PUT #update' do
    let(:new_attributes) do
      {
        train_number: '456',
        departure_station: 'Station C'
      }
    end

    context 'with valid params' do
      it 'updates the requested train' do
        train = Train.create! valid_attributes
        put :update, params: { id: train.to_param, train: new_attributes }
        train.reload
        expect(train.train_number).to eq(456)
        expect(train.departure_station).to eq('Station C')
      end

      it 'assigns the requested train as @train' do
        train = Train.create! valid_attributes
        put :update, params: { id: train.to_param, train: valid_attributes }
        expect(assigns(:train)).to eq(train)
      end
    end
  end

  describe 'DELETE #destroy' do
    it 'destroys the requested train' do
      train = Train.create! valid_attributes
      expect do
        delete :destroy, params: { id: train.to_param }
      end.to change(Train, :count).by(-1)
    end

    it 'redirects to the trains list' do
      train = Train.create! valid_attributes
      delete :destroy, params: { id: train.to_param }
      expect(response).to redirect_to(trains_url)
    end
  end

end
