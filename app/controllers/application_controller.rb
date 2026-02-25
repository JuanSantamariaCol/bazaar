class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  helper_method :current_cart

  private

  def current_cart
    @current_cart ||= Cart.new(session[:cart] || {})
  end

  def save_cart
    session[:cart] = current_cart.to_session
  end
end
