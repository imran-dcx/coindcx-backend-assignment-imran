require 'rails_helper'

RSpec.describe Instrument, type: :model do
  describe 'validations' do
    it 'is valid with a name' do
      instrument = FactoryBot.build(:instrument, name: 'BTC-USDT')
      expect(instrument).to be_valid
    end

    it 'is invalid without a name' do
      instrument = FactoryBot.build(:instrument, name: nil)
      expect(instrument).not_to be_valid
    end

    it 'enforces unique names' do
      FactoryBot.create(:instrument, name: 'DOGE-USDT')
      duplicate_instrument = FactoryBot.build(:instrument, name: 'DOGE-USDT')
      
      expect(duplicate_instrument).not_to be_valid
      expect(duplicate_instrument.errors[:name]).to include("has already been taken")
    end
  end
end