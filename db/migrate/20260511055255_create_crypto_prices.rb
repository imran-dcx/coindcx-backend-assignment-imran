class CreateCryptoPrices < ActiveRecord::Migration[8.1]
  def change
    create_table :crypto_prices do |t|
      t.references :instrument, null: false, foreign_key: true
      t.decimal :price

      t.timestamps
    end
  end
end
