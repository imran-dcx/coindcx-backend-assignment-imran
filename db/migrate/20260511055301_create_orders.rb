class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.references :instrument, null: false, foreign_key: true
      t.decimal :quantity
      t.string :order_type
      t.string :status

      t.timestamps
    end
  end
end
