class ProductsController < ApplicationController
  def index
    products = Product.includes(:inventory).all
    render json: ProductSerializer.new(products, include: [ :inventory ]).serializable_hash
  end

  def show
    product = Product.includes(:inventory).find(params[:id])
    render json: ProductSerializer.new(product, include: [ inventory ]).serializable_hash
  end

  def create
    product = Product.new(product_params)
    if product.save
      render json: ProductSerializer.new(product).serializable_hash, status: :created
    else
      render json: { errors: product.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    product = Product.find(params[:id])
    product.destroy
    head :no_content
  end

  private

  def product_params
    params.require(:product).permit(:name, :sku)
  end
end
