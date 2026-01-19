class CreateInbounds < ActiveRecord::Migration[8.1]
  def change
    create_table :inbounds do |t|
      t.string :reference_number
      t.integer :status

      t.timestamps
    end
  end
end
