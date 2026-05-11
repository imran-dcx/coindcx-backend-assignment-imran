require 'rails_helper'

RSpec.describe "CryptoPrices API", type: :request do
  describe "GET /crypto_prices/latest" do
    it "returns the latest price for a valid pair" do
      instrument = FactoryBot.create(:instrument, name: 'BTC-USDT')
      CryptoPrice.create!(instrument: instrument, price: 65000.0)
      
      get '/crypto_prices/latest', params: { pair: 'BTC-USDT' }
      
      expect(response).to have_http_status(:success)
      expect(JSON.parse(response.body)['latest_price']).to eq("65000.0")
    end
  end
end