class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.string :email, null: false
      t.string :status, null: false, default: "pending"
      t.decimal :total, precision: 10, scale: 2, null: false, default: 0
      t.string :address_line1, null: false
      t.string :address_line2
      t.string :city, null: false
      t.string :state, null: false
      t.string :zip, null: false
      t.string :country, null: false, default: "US"

      t.timestamps
    end

    add_index :orders, :status
  end
end
