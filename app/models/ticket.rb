class Ticket < ApplicationRecord
  belongs_to :train
  belongs_to :user

  validates_numericality_of :count, presence: true, :greater_than_or_equal_to => 1
  validates_numericality_of :price, presence: true, :greater_than_or_equal_to => 1
  validates :friend_email, presence: true, format: { with: /\A[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\z/,
                                                     message: "Invalid email address entered!" }

end
