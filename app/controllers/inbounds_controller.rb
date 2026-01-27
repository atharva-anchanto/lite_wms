class InboundsController < ApplicationController
    def index
        inbounds = Inbound.includes(inbound_line_items: :product).all
        render json: InboundSerializer.new(
            inbounds,
            include: [ :inbound_line_items ]
        ).serializable_hash
    end

    def show
        inbound = Inbound.includes(inbound_line_items: :product).find(params[:id])
        render json: InboundSerializer.new(
            inbound,
            include: [ :inbound_line_items ]
        ).serializable_hash
    end

    def create
        inbound = Inbound.new(inbound_params)
        inbound.status ||= :pending

        if inbound.save
            render json: InboundSerializer.new(
                inbound,
                include: [ :inbound_line_items ]
            ).serializable_hash, status: :created
        else
            render json: { errors: inbound.errors.full_messages }, status: :unprocessable_entity
        end
    end

    def update
        inbound = Inbound.find(params[:id])

        if inbound.update(inbound_params)
            render json: InboundSerializer.new(
                inbound,
                include: [ :inbound_line_items ]
            ).serializable_hash
        else
            render json: { errors: inbound.errors.full_messages }, status: :unprocessable_entity
        end
    end

    def destroy
        inbound = Inbound.find(params[:id])
        inbound.destroy
        head :no_content
    end

    def complete
        inbound = Inbound.includes(inbound_line_items: :product).find(params[:id])

        service = Inbound::CompleteService.new(inbound)
        inbound = service.call

        render json: InboundSerializer.new(
            inbound,
            include: [ :inbound_line_items ]
        ).serializable_hash
        rescue ActiveRecord::RecordInvalid => e
            render json: { errors: [ e.message ] }, status: :unprocessable_entity
    end

    private

    def inbound_params
       params.require(:inbound).permit(
        :reference_number,
        :status,
        inbound_line_items_attributes: [ :product_id, :quantity ]
       )
    end
end
