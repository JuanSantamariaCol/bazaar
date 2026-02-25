module Admin
  class OrdersController < BaseController
    before_action :set_order, only: [ :show, :update ]

    def index
      @orders = Order.includes(:order_items).recent
      @orders = @orders.by_status(params[:status]) if params[:status].present?
    end

    def show
    end

    def update
      if @order.update(order_params)
        redirect_to admin_order_path(@order), notice: "Order status updated."
      else
        render :show, status: :unprocessable_entity
      end
    end

    private

    def set_order
      @order = Order.includes(order_items: :product).find(params[:id])
    end

    def order_params
      params.require(:order).permit(:status)
    end
  end
end
