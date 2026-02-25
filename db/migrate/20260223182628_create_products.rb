class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.text :description
      t.decimal :price, precision: 10, scale: 2, null: false
      t.integer :stock, default: 0, null: false
      t.references :category, null: false, foreign_key: true
      t.string :image_url
      t.boolean :featured, default: false, null: false
      t.string :slug, null: false

      t.timestamps
    end

    add_index :products, :slug, unique: true
    add_index :products, :featured
  end
end
