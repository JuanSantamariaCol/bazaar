class CartsController < ApplicationController
  def show
    @line_items = current_cart.line_items
  end

  def add
    current_cart.add(params[:product_id], params[:quantity] || 1)
    save_cart
    redirect_to cart_path, notice: "Item added to cart."
  end

  def update
    current_cart.update(params[:product_id], params[:quantity])
    save_cart
    redirect_to cart_path, notice: "Cart updated."
  end

  def remove
    current_cart.remove(params[:product_id])
    save_cart
    redirect_to cart_path, notice: "Item removed from cart."
  end
end
