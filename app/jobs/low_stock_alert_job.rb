class LowStockAlertJob < ApplicationJob
  queue_as :default

  def perform(inventory_id)
    inventory = Inventory.find(inventory_id)
    
    return unless inventory.low_stock?

    Rails.logger.warn(
      "LOW STOCK ALERT: #{inventory.product.name} " +
      "(ID: #{inventory.product_id}) - " +
      "#{inventory.available_quantity}/#{inventory.total_quantity} " +
      "(threshold: #{inventory.low_stock_threshold})"
    )

  end
end
