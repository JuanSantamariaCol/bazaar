class ProductsController < ApplicationController
  def index
    @products = Product.in_stock.includes(:category)
    @products = @products.where(category: Category.find_by(slug: params[:category])) if params[:category].present?
    @products = @products.search(params[:q]) if params[:q].present?
    @products = @products.order(created_at: :desc)
    @categories = Category.all
  end

  def show
    @product = Product.find_by!(slug: params[:slug])
    @related_products = Product.where(category: @product.category).where.not(id: @product.id).in_stock.limit(4)
  end
end
