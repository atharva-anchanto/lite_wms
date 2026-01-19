class ProductSerializer
  include JSONAPI::Serializer

  set_type :product
  attributes :name, :sku

  has_one :inventory
end
