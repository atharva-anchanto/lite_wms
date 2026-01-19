class SetLowStockThresholdDefault < ActiveRecord::Migration[7.1]
  def change
    change_column_default :inventories, :low_stock_threshold, from: nil, to: 10
  end
end
