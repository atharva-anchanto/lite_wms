class InboundLineItemSerializer
    include JSONAPI::Serializer

    set_type :inbound_line_item
    attributes :quantity

    belongs_to :product
end
