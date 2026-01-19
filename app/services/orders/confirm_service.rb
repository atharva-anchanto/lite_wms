class Orders::ConfirmService
    def initialize(order)
        @order = order
    end

    def call
        ActiveRecord::Base.transaction do
            return @order if @order.confirmed? || @order.shipped?

            validate_inventory_availability!
            deduct_inventory!
            @order.update!(status: :confirmed)
            @order
        end
    end

    private

    def validate_inventory_availability!
        quantities_per_product = @order.order_line_items.group_by(&:product_id)

        quantities_per_product.each do |product_id, line_items|
            product = line_items.first.product
            inventory = product&.inventory.lock!

            if inventory.nil?
                raise "Not enough inv for pro #{product.name}" + 
                "(req #{requested_qty}, availsble #{inventory.available_quantity})"
            end

            requested_qty = line_items.sum(&:quantity)

            available = inventory.available_quantity.to_i

            if requested_qty > available
                 raise "Not enough inventory for product #{product.name} " +
              "(requested #{requested_qty}, available #{inventory.available_quantity})"
            
            end

        end
    end

    def deduct_inventory!
        @order.order_line_items.includes(:product).each do |line_item|
            inventory  = line_item.product.inventory
            inventory.available_quantity -= line_item.quantity
            inventory.save!
        end
    end
end