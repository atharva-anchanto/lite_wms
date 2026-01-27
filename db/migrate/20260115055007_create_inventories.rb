class CreateInventories < ActiveRecord::Migration[8.1]
  def change
    create_table :inventories do |t|
      t.references :product, null: false, foreign_key: true
      t.integer :total_quantity
      t.integer :available_quantity

      t.timestamps
    end

    # add_index :inventories, :product_id, :unique: true
    # Ex:- add_index("admin_users", "username")
  end
end
