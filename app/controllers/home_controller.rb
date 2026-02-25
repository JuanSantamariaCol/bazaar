class HomeController < ApplicationController
  def index
    @featured_products = Product.featured.in_stock.includes(:category).limit(8)
    @categories = Category.all
  end
end
