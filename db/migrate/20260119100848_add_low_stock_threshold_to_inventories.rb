class AddLowStockThresholdToInventories < ActiveRecord::Migration[8.1]
  def change
    add_column :inventories, :low_stock_threshold, :integer, default: 10
  end
end
