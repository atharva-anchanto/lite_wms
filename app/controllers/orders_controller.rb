class OrdersController < ApplicationController
    # def index
    #     orders = Order.includes(order_line_items: :product).all
    #     render json: OrderSerializer.new(
    #         orders,
    #         include: [:order_line_items]
    #     ).serializable_hash
    # end

    def index
    orders = Order.includes(order_line_items: { product: :inventory }).all

    render json: OrderSerializer.new(
        orders,
        include: [
        :order_line_items,
        :"order_line_items.product",
        :"order_line_items.product.inventory"
        ]
    ).serializable_hash
    end


    def show
        order = Order.includes(order_line_items: :product).find(params[:id])
        render json: OrderSerializer.new(
            order,
            include: [:order_line_items]
        ).serializable_hash
    end
    
    def create
        order = Order.new(order_params)
        order.status ||= :created

        if order.save
            render json: OrderSerializer.new(
                order,
                include: [:order_line_items]
            ).serializable_hash,status: :created
        else
            render json: { errors: order.errors.full_messages}, status: :unprocessable_entity
        end
    end

    def update
        order = Order.find(params[:id])

        if order.update(order_params)
            render json: OrderSerializer.new(
                order,
                include: [:order_line_items]
            ).serializable_hash
        else
            render json: { errors: order.errors.full_messages}, status: :unprocessable_entity
        end
    end

    def destroy
        order = Order.find(params[:id])
        order .destroy
        head :no_content
    end


    def confirm
        order =  Order.includes(order_line_items: :product).find(params[:id])

        service = Orders::ConfirmService.new(order)
        order = service.call

        render json: OrderSerializer.new(
            order,
            include: [:order_line_items]
        ).serializable_hash
        rescue StandardError => e
            render json: {errors: [e.message]}, status: :unprocessable_entity
    end


    private

    def order_params
        params.require(:order).permit(
            :order_number,
            :status,
            order_line_items_attributes: [:product_id, :quantity]
        )
    end
end

