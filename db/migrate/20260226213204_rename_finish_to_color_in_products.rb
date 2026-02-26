class RenameFinishToColorInProducts < ActiveRecord::Migration[6.1]
  def change
    rename_column :products, :finish, :color
  end
end
