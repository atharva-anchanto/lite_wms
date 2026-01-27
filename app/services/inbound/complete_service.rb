class Inbound::CompleteService
        def initialize(inbound)
            @inbound = inbound
        end

        def call
            ActiveRecord::Base.transaction do
                return @inbound if @inbound.completed?

                complete_inbound!
                update_inventories!
                @inbound
            end
        end

        private

        def complete_inbound!
            @inbound.update!(status: :completed)
        end

        def update_inventories!
            @inbound.inbound_line_items.includes(:product).each do |line_item|
                inventory = line_item.product.inventory || line_item.product.build_inventory(total_quantity: 0, available_quantity: 0)

                inventory.total_quantity    += line_item.quantity
                inventory.available_quantity    += line_item.quantity
                inventory.save!
            end
        end
end
