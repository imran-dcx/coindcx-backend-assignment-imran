# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Cleaning database..."
Order.destroy_all
CryptoPrice.destroy_all
Instrument.destroy_all

puts "Creating Instruments..."
btc = Instrument.create!(name: 'BTC-USDT')
eth = Instrument.create!(name: 'ETH-USDT')
xrp = Instrument.create!(name: 'XRP-USDT')

puts "Seeding Initial Prices..."
CryptoPrice.create!(instrument: btc, price: rand(80000.0..82000.0).round(2))
CryptoPrice.create!(instrument: eth, price: rand(2300.0..2400.0).round(2))
CryptoPrice.create!(instrument: xrp, price: rand(1.40..1.50).round(2))

puts "Database seeded successfully!"