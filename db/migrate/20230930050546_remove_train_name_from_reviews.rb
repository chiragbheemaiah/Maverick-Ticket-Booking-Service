class RemoveTrainNameFromReviews < ActiveRecord::Migration[7.0]
  def change
    remove_column :reviews, :train_name, :string
  end
end
