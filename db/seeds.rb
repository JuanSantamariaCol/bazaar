puts "Seeding Bazaar..."

# Categories
categories = {
  "Electronics" => "Gadgets, devices, and tech accessories",
  "Clothing" => "Apparel for all occasions",
  "Home & Kitchen" => "Everything for your living space",
  "Books" => "Fiction, non-fiction, and reference",
  "Sports & Outdoors" => "Gear for active lifestyles",
  "Beauty" => "Skincare, cosmetics, and personal care"
}

created_categories = {}
categories.each do |name, description|
  cat = Category.find_or_create_by!(name: name) do |c|
    c.description = description
  end
  created_categories[name] = cat
  puts "  Category: #{name}"
end

# Products
products = [
  # Electronics
  { name: "Wireless Noise-Cancelling Headphones", description: "Premium over-ear headphones with active noise cancellation, 30-hour battery life, and crystal-clear sound. Perfect for music lovers and frequent travelers.", price: 249.99, stock: 45, category: "Electronics", featured: true, image_url: "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500&h=500&fit=crop" },
  { name: "Portable Bluetooth Speaker", description: "Waterproof portable speaker with 360-degree sound, 12-hour battery, and built-in microphone for calls.", price: 79.99, stock: 120, category: "Electronics", featured: true, image_url: "https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=500&h=500&fit=crop" },
  { name: "Smart Watch Pro", description: "Advanced fitness tracker with heart rate monitoring, GPS, sleep tracking, and 7-day battery life.", price: 349.99, stock: 30, category: "Electronics", featured: true, image_url: "https://images.unsplash.com/photo-1546868871-af0de0ae72be?w=500&h=500&fit=crop" },
  { name: "USB-C Fast Charger", description: "65W GaN charger with 3 ports. Charges laptops, tablets, and phones simultaneously.", price: 44.99, stock: 200, category: "Electronics", featured: false, image_url: "https://images.unsplash.com/photo-1583863788434-e58a36330cf0?w=500&h=500&fit=crop" },
  { name: "Mechanical Keyboard", description: "Compact 75% layout with hot-swappable switches, RGB backlighting, and aluminum frame.", price: 129.99, stock: 60, category: "Electronics", featured: true, image_url: "https://images.unsplash.com/photo-1618384887929-16ec33fab9ef?w=500&h=500&fit=crop" },
  { name: "Wireless Mouse", description: "Ergonomic wireless mouse with 6 programmable buttons and adjustable DPI up to 16000.", price: 59.99, stock: 150, category: "Electronics", featured: false },
  { name: "Webcam HD 1080p", description: "Full HD webcam with auto-focus, noise-cancelling microphone, and privacy shutter.", price: 69.99, stock: 80, category: "Electronics", featured: false },

  # Clothing
  { name: "Classic Cotton T-Shirt", description: "Premium 100% organic cotton crew neck tee. Pre-shrunk, comfortable fit for everyday wear.", price: 29.99, stock: 300, category: "Clothing", featured: false, image_url: "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=500&h=500&fit=crop" },
  { name: "Slim Fit Jeans", description: "Modern slim fit jeans in dark wash. Stretch denim for comfort and mobility.", price: 69.99, stock: 150, category: "Clothing", featured: true, image_url: "https://images.unsplash.com/photo-1542272454315-4c01d7abdf4a?w=500&h=500&fit=crop" },
  { name: "Lightweight Running Jacket", description: "Water-resistant, breathable running jacket with reflective details. Packs into its own pocket.", price: 89.99, stock: 75, category: "Clothing", featured: false, image_url: "https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=500&h=500&fit=crop" },
  { name: "Wool Blend Sweater", description: "Cozy merino wool blend crew neck sweater. Perfect layering piece for cooler weather.", price: 79.99, stock: 90, category: "Clothing", featured: true },
  { name: "Canvas Sneakers", description: "Classic low-top canvas sneakers with vulcanized rubber sole. Timeless style.", price: 54.99, stock: 200, category: "Clothing", featured: false, image_url: "https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77?w=500&h=500&fit=crop" },

  # Home & Kitchen
  { name: "Pour-Over Coffee Maker", description: "Elegant glass pour-over coffee maker with reusable stainless steel filter. Brews 4 cups.", price: 34.99, stock: 100, category: "Home & Kitchen", featured: true, image_url: "https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=500&h=500&fit=crop" },
  { name: "Cast Iron Skillet 12\"", description: "Pre-seasoned cast iron skillet. Oven-safe to 500°F. A kitchen essential that lasts generations.", price: 49.99, stock: 80, category: "Home & Kitchen", featured: false },
  { name: "Bamboo Cutting Board Set", description: "Set of 3 organic bamboo cutting boards in different sizes. Knife-friendly and antimicrobial.", price: 39.99, stock: 120, category: "Home & Kitchen", featured: false },
  { name: "Stainless Steel Water Bottle", description: "Double-wall vacuum insulated. Keeps drinks cold 24hrs or hot 12hrs. 750ml capacity.", price: 29.99, stock: 250, category: "Home & Kitchen", featured: true, image_url: "https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=500&h=500&fit=crop" },
  { name: "Scented Soy Candle", description: "Hand-poured soy wax candle with essential oils. Burns for 50+ hours. Lavender & eucalyptus.", price: 24.99, stock: 180, category: "Home & Kitchen", featured: false },
  { name: "Ceramic Plant Pot Set", description: "Set of 3 minimalist ceramic pots with drainage holes and bamboo trays.", price: 44.99, stock: 65, category: "Home & Kitchen", featured: false },

  # Books
  { name: "The Art of Clean Code", description: "A practical guide to writing maintainable, readable code. Covers patterns, refactoring, and best practices.", price: 34.99, stock: 200, category: "Books", featured: true, image_url: "https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=500&h=500&fit=crop" },
  { name: "Mindful Productivity", description: "Learn to accomplish more while stressing less. Combines mindfulness techniques with productivity systems.", price: 19.99, stock: 150, category: "Books", featured: false },
  { name: "World Atlas 2025 Edition", description: "Comprehensive world atlas with updated maps, population data, and geographic features.", price: 49.99, stock: 40, category: "Books", featured: false },
  { name: "Cooking Fundamentals", description: "Master essential cooking techniques from a professional chef. 200+ recipes included.", price: 39.99, stock: 90, category: "Books", featured: false },

  # Sports & Outdoors
  { name: "Yoga Mat Premium", description: "Extra thick 6mm non-slip yoga mat with alignment lines. Eco-friendly TPE material.", price: 44.99, stock: 140, category: "Sports & Outdoors", featured: true, image_url: "https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=500&h=500&fit=crop" },
  { name: "Resistance Bands Set", description: "Set of 5 latex resistance bands with different tensions. Includes door anchor and carry bag.", price: 24.99, stock: 200, category: "Sports & Outdoors", featured: false },
  { name: "Insulated Hiking Backpack", description: "30L daypack with hydration bladder compartment, rain cover, and multiple organizer pockets.", price: 89.99, stock: 50, category: "Sports & Outdoors", featured: false, image_url: "https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&h=500&fit=crop" },
  { name: "Jump Rope Speed Pro", description: "Weighted speed jump rope with ball bearings and adjustable cable length. Great for cardio.", price: 19.99, stock: 180, category: "Sports & Outdoors", featured: false },

  # Beauty
  { name: "Vitamin C Serum", description: "Brightening serum with 20% Vitamin C, hyaluronic acid, and vitamin E. For all skin types.", price: 28.99, stock: 160, category: "Beauty", featured: true, image_url: "https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=500&h=500&fit=crop" },
  { name: "Natural Lip Balm Pack", description: "Pack of 4 organic lip balms in assorted flavors. Beeswax and shea butter formula.", price: 12.99, stock: 300, category: "Beauty", featured: false },
  { name: "Bamboo Hair Brush", description: "Eco-friendly bamboo paddle brush with natural bristles. Gentle detangling for all hair types.", price: 16.99, stock: 120, category: "Beauty", featured: false },
  { name: "Facial Moisturizer SPF 30", description: "Lightweight daily moisturizer with broad-spectrum SPF 30 protection. Non-greasy formula.", price: 34.99, stock: 110, category: "Beauty", featured: false },
]

products.each do |attrs|
  category = created_categories[attrs.delete(:category)]
  Product.find_or_create_by!(name: attrs[:name]) do |p|
    p.assign_attributes(attrs.merge(category: category))
  end
  puts "  Product: #{attrs[:name]}"
end

puts "Done! Created #{Category.count} categories and #{Product.count} products."
