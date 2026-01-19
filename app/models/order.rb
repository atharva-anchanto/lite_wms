class Order < ApplicationRecord
    has_many :order_line_items, 
              dependent: :destroy, 
              inverse_of: :order,
              autosave: true

    # enum status: {created: 0, confirmed: 1, shipped:2 }

      enum :status, {created: 0, confirmed: 1, shipped:2 }

    accepts_nested_attributes_for :order_line_items,allow_destroy: true

    validates :order_number, presence: true

    validate :inventory_must_be_available, on: :create

    private

    def inventory_must_be_available
      return if order_line_items.blank?
      quantities_per_product = order_line_items.group_by(&:product_id)

      quantities_per_product.each do |product_id, line_items|
        product = line_items.first.product
        inventory = product&.inventory

        if inventory.nil?
          errors.add(:base, "No inventoriey found for product #{product.name}")
          next        
        end

        requested_qty = line_items.sum(&:quantity)

        if requested_qty > inventory.available_quantity
          errors.add(
            :base,
            "not enough inventory for product #{product.name}"\
            "(requested #{requested_qty}, availale #{inventory.available_quantity})"
          )
        end
      end

    end
      
end
