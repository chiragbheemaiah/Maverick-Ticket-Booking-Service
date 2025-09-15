module TicketsHelper

  def generate_confirmation_number()
    SecureRandom.urlsafe_base64(10)
  end


  def total_ticket_price(count,price)
    count * price
  end
end
