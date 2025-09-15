class Review < ApplicationRecord
  belongs_to :user
  belongs_to :train

  validates_numericality_of :rating, presence: true, :greater_than_or_equal_to => 0, :less_than_or_equal_to => 5
  validates :feedback, presence: true
end
