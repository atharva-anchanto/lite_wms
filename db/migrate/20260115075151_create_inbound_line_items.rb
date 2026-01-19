class CreateInboundLineItems < ActiveRecord::Migration[8.1]
  def change
    create_table :inbound_line_items do |t|
      t.references :inbound, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.integer :quantity

      t.timestamps
    end
  end
end
