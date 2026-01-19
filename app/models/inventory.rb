class Inventory < ApplicationRecord
  belongs_to :product

  validates :total_quantity,
            :available_quantity,
            numericality: {only_integer: true}
  
  validates :available_quantity,
            numericality: {greater_than_or_equal_to: 0}

  validates :product_id,
            uniqueness: true


  after_save :check_low_stock

  def low_stock?
    available_quantity < low_stock_threshold
  
  end

  private

  def check_low_stock
    LowStockAlertJob.perform_later(self.id) if low_stock?
  
  end
  
end



# bin/rails c
# p = Product.create!(name: "iPhone", sku: "IPHN-001")
# Inventory.create!(product: p, total_quantity: 100, available_quantity: 80)
