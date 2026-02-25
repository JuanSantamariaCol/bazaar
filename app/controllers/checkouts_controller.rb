class CheckoutsController < ApplicationController
  def new
    if current_cart.empty?
      redirect_to cart_path, alert: "Your cart is empty."
      return
    end
    @order = Order.new
  end

  def create
    if current_cart.empty?
      redirect_to cart_path, alert: "Your cart is empty."
      return
    end

    @order = Order.new(order_params)

    ActiveRecord::Base.transaction do
      @order.save!

      current_cart.line_items.each do |product, quantity|
        @order.order_items.create!(
          product: product,
          quantity: quantity,
          unit_price: product.price
        )
        product.decrement!(:stock, quantity)
      end

      @order.calculate_total!
    end

    session.delete(:cart)
    redirect_to order_path(@order), notice: "Order placed successfully!"
  rescue ActiveRecord::RecordInvalid
    render :new, status: :unprocessable_entity
  end

  private

  def order_params
    params.require(:order).permit(:email, :address_line1, :address_line2, :city, :state, :zip, :country)
  end
end
