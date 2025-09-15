class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  validates :name, presence: true
  validates :address, presence: true
  validates :phone_number, presence: true, format: { with: /\A[1-9][0-9]{9}/,
                                                     message: "Invalid phone number entered!" }
  validates :credit_card_number, presence: true, format: { with: /[0-9]{16}/,
                                                         message: "Invalid credit card details entered!" }
  validates :email, format: {with: /\A[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\z/,
                             message: "Invalid email address entered!"}
  validates :username, presence: true


  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :tickets, dependent: :destroy
  has_many :reviews, dependent: :destroy

end
