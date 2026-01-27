class OrderLineItemSerializer
  include JSONAPI::Serializer

  set_type :order
  attributes :quantity

  belongs_to :product
end
