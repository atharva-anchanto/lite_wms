class OrderSerializer
    include JSONAPI::Serializer

    set_type :order
    attributes :order_number, :status

    has_many :order_line_items
end 