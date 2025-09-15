class AddDepartureTimeToTrains < ActiveRecord::Migration[7.0]
  def change
    add_column :trains, :departure_time, :time
  end
end
