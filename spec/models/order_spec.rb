require 'rails_helper'

RSpec.describe Order, type: :model do
  describe 'validations' do
    it 'is valid with correct attributes' do
      instrument = FactoryBot.create(:instrument)
      order = Order.new(instrument: instrument, quantity: 1.5, order_type: 'market', status: 'open')
      expect(order).to be_valid
    end

    it 'is invalid with a status other than open, accepted, or rejected' do
      instrument = FactoryBot.create(:instrument)
      order = Order.new(instrument: instrument, quantity: 1.5, order_type: 'market', status: 'processing')
      expect(order).not_to be_valid
    end
  end
end