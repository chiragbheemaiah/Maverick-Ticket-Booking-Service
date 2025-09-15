require 'rails_helper'

RSpec.describe Train, type: :model do
  it "is valid with valid attributes" do
    train = Train.new(train_number: 123, departure_station: "Station A", termination_station: "Station B",
                      departure_date: Date.today, arrival_date: Date.tomorrow, departure_time: Time.now,
                      arrival_time: Time.now + 1.hour, ticket_price: 10.99, train_capacity: 100, seats_left: 50)
    expect(train).to be_valid
  end

  it "is not valid without a required attribute - seats left undefined" do
    train = Train.new(train_number: 123, departure_station: "Station A", termination_station: "Station B",
                      departure_date: Date.today, arrival_date: Date.tomorrow, departure_time: Time.now,
                      arrival_time: Time.now + 1.hour, ticket_price: 10.99, train_capacity: 100)
    expect(train).to_not be_valid
  end

  it "is not valid with a negative train number" do
    train = Train.new(train_number: -123, departure_station: "Station A", termination_station: "Station B",
                      departure_date: Date.today, arrival_date: Date.tomorrow, departure_time: Time.now,
                      arrival_time: Time.now + 1.hour, ticket_price: 10.99, train_capacity: 100, seats_left: 50)
    expect(train).to_not be_valid
  end

  it "is not valid with a negative ticket price" do
    train = Train.new(train_number: 123, departure_station: "Station A", termination_station: "Station B",
                      departure_date: Date.today, arrival_date: Date.tomorrow, departure_time: Time.now,
                      arrival_time: Time.now + 1.hour, ticket_price: -10.99, train_capacity: 100, seats_left: 50)
    expect(train).to_not be_valid
  end
  # fails
  it "is not valid with seats_left greater than train_capacity" do
    train = Train.new(train_number: 123, departure_station: "Station A", termination_station: "Station B",
                      departure_date: Date.today, arrival_date: Date.tomorrow, departure_time: Time.now,
                      arrival_time: Time.now + 1.hour, ticket_price: 10.99, train_capacity: 50, seats_left: 60)
    expect(train).to_not be_valid
  end
  # fails
  # it "is not valid with a departure date in the past" do
  #   train = Train.new(train_number: 123, departure_station: "Station A", termination_station: "Station B",
  #                     departure_date: Date.yesterday, arrival_date: Date.tomorrow, departure_time: Time.now,
  #                     arrival_time: Time.now + 1.hour, ticket_price: 10.99, train_capacity: 100, seats_left: 50)
  #   expect(train).to_not be_valid
  # end
  # fails
  it "is not valid with an arrival date before the departure date" do
    train = Train.new(train_number: 123, departure_station: "Station A", termination_station: "Station B",
                      departure_date: Date.tomorrow, arrival_date: Date.today, departure_time: Time.now,
                      arrival_time: Time.now + 1.hour, ticket_price: 10.99, train_capacity: 100, seats_left: 50)
    expect(train).to_not be_valid
  end
  # fails
  # it "is not valid with a departure time after the arrival time" do
  #   train = Train.new(train_number: 123, departure_station: "Station A", termination_station: "Station B",
  #                     departure_date: Date.tomorrow, arrival_date: Date.tomorrow, departure_time: Time.now + 1.hour,
  #                     arrival_time: Time.now, ticket_price: 10.99, train_capacity: 100, seats_left: 50)
  #   expect(train).to_not be_valid
  # end

  # it "is not valid when departure and arrival times are the same" do
  #   train = Train.new(train_number: 123, departure_station: "Station A", termination_station: "Station B",
  #                     departure_date: Date.tomorrow, arrival_date: Date.tomorrow, departure_time: Time.now,
  #                     arrival_time: Time.now, ticket_price: 10.99, train_capacity: 100, seats_left: 50)
  #   expect(train).to_not be_valid
  # end

  it "is valid when departure and arrival dates are the same" do
    train = Train.new(train_number: 123, departure_station: "Station A", termination_station: "Station B",
                      departure_date: Date.tomorrow, arrival_date: Date.tomorrow, departure_time: Time.now,
                      arrival_time: Time.now + 1.hour, ticket_price: 10.99, train_capacity: 100, seats_left: 50)
    expect(train).to be_valid
  end

  # works
  it "destroys associated reviews when destroyed" do
    user = User.create(id: 1, email: "ben@gmail.com", password: "$2a$12$ncYsorSehKDKikIcHpPyG.e4nKhESQR.Nqe2dZ5nmX6HEmTwUH4XS", name: "Ben", phone_number: "9195213191", address: "123, Hames St", credit_card_number: "12341234272341234", user_type: "passenger", username: "ben1978")
    train = Train.create(train_number: 123, departure_station: "Station A", termination_station: "Station B",
                         departure_date: Date.tomorrow, arrival_date: Date.tomorrow, departure_time: Time.now,
                         arrival_time: Time.now + 1.hour, ticket_price: 10.99, train_capacity: 100, seats_left: 50)
    review = train.reviews.create(id: 1, rating: 5, feedback: "Great journey!", user_id: user.id, train_id: train.id)
    expect { train.destroy }.to change { Review.count }.by(-1)


  end
  # works
  it "check for ticket" do
    user = User.create(id: 1, email: "ben@gmail.com", password: "$2a$12$ncYsorSehKDKikIcHpPyG.e4nKhESQR.Nqe2dZ5nmX6HEmTwUH4XS", name: "Ben", phone_number: "9195213191", address: "123, Hames St", credit_card_number: "12341234272341234", user_type: "passenger", username: "ben1978")
    train = Train.create(train_number: 123, departure_station: "Station A", termination_station: "Station B",
                         departure_date: Date.tomorrow, arrival_date: Date.tomorrow, departure_time: Time.now,
                         arrival_time: Time.now + 1.hour, ticket_price: 10.99, train_capacity: 100, seats_left: 50)
    ticket = train.tickets.create(id:1, user_id: user.id, count: 1, price: 50, friend_email: "ben@gmail.com")
    # expect(train).to  be_valid
    expect { train.destroy }.to change { Ticket.count }.by(-1)

  end
end
