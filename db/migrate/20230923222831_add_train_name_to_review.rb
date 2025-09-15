class AddTrainNameToReview < ActiveRecord::Migration[7.0]
  def change
    add_column :reviews, :train_name, :string
  end
end
