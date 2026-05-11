require 'rails_helper'

RSpec.describe CryptoPrice, type: :model do
  describe 'validations' do
    it 'is valid with an instrument and a positive price' do
      instrument = FactoryBot.create(:instrument)
      crypto_price = CryptoPrice.new(instrument: instrument, price: 50000.0)
      expect(crypto_price).to be_valid
    end

    it 'is invalid with a negative price' do
      instrument = FactoryBot.create(:instrument)
      crypto_price = CryptoPrice.new(instrument: instrument, price: -10.0)
      expect(crypto_price).not_to be_valid
    end
  end
end