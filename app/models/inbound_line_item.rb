class InboundLineItem < ApplicationRecord
  belongs_to :inbound
  belongs_to :product
  
  validates :quantity,
            numericality: {only_integer: true, greater_than: 0}

end