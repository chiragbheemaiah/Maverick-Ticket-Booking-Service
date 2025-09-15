class AddFriendEmailToTickets < ActiveRecord::Migration[7.0]
  def change
    add_column :tickets, :friend_email, :string
  end
end
