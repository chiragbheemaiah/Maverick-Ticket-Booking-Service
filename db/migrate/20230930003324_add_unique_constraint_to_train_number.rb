class AddUniqueConstraintToTrainNumber < ActiveRecord::Migration[7.0]
  def change
    add_index :trains, :train_number, unique: true
  end
end
