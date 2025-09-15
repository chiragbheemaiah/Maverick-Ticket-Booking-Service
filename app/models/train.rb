class Train < ApplicationRecord
  validates_numericality_of :train_number, presence: true, :greater_than_or_equal_to => 0
  validates :departure_station, presence: true, allow_blank: false, allow_nil: false
  validates :termination_station, presence: true, allow_blank: false, allow_nil: false
  validates :departure_date, presence: true
  validates :arrival_date, presence: true
  validates :departure_time, presence: true
  validates :arrival_time, presence: true
  validates_numericality_of :ticket_price, presence: true, :greater_than_or_equal_to => 0
  validates_numericality_of :train_capacity, presence: true, :greater_than_or_equal_to => 0
  validates_numericality_of :seats_left, presence: true, :greater_than_or_equal_to => 0
  validate :arrival_date_must_be_greater_than_equal_to_departure_date
  validate :seats_left_must_be_less_than_capacity
  # validate :departure_date_must_be_in_the_future

  def departure_date_must_be_in_the_future
    return unless departure_date.present?

    if departure_date <= Date.current
      errors.add(:departure_date, "must be in the future")
    end
  end

  def seats_left_must_be_less_than_capacity
    return unless seats_left.present? && train_capacity.present?

    if seats_left > train_capacity
      errors.add(:seats_left, "must be less than or equal to train capacity")
    end
  end

  def arrival_date_must_be_greater_than_equal_to_departure_date
    return unless arrival_date.present? && departure_date.present?

    if arrival_date < departure_date
      errors.add(:arrival_date, "must be greater than departure date")
    end
  end

  has_many :reviews, dependent: :destroy
  has_many :tickets, dependent: :destroy
end
