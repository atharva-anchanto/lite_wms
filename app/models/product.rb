class Product < ApplicationRecord
  has_one :inventory, dependent: :destroy
  has_many :inbound_line_items
  has_many :order_line_items

  validates :name, presence: true
  validates :sku, presence: true, uniqueness: true
end
