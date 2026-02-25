class Cart
  attr_reader :items

  def initialize(session_cart = {})
    @items = session_cart.map do |product_id, quantity|
      { product_id: product_id.to_i, quantity: quantity.to_i }
    end
  end

  def add(product_id, quantity = 1)
    item = @items.find { |i| i[:product_id] == product_id.to_i }
    if item
      item[:quantity] += quantity.to_i
    else
      @items << { product_id: product_id.to_i, quantity: quantity.to_i }
    end
  end

  def update(product_id, quantity)
    item = @items.find { |i| i[:product_id] == product_id.to_i }
    if item
      if quantity.to_i <= 0
        remove(product_id)
      else
        item[:quantity] = quantity.to_i
      end
    end
  end

  def remove(product_id)
    @items.reject! { |i| i[:product_id] == product_id.to_i }
  end

  def to_session
    @items.each_with_object({}) { |item, hash| hash[item[:product_id].to_s] = item[:quantity] }
  end

  def total_items
    @items.sum { |i| i[:quantity] }
  end

  def subtotal
    line_items.sum { |product, qty| product.price * qty }
  end

  def line_items
    products = Product.where(id: @items.map { |i| i[:product_id] })
    @items.filter_map do |item|
      product = products.find { |p| p.id == item[:product_id] }
      [product, item[:quantity]] if product
    end
  end

  def empty?
    @items.empty?
  end

  def clear!
    @items.clear
  end
end
