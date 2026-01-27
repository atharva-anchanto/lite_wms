class InventorySerializer
    include JSONAPI::Serializer

    set_type :inventory
    attributes :total_quantity, :available_quantity
end
