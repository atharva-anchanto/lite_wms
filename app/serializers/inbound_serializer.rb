class InboundSerializer
    include JSONAPI::Serializer

    set_type :inbound
    attributes :reference_number, :status

    has_many :inbound_line_items
    
end