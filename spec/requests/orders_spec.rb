require 'rails_helper'

RSpec.describe "Orders API", type: :request do
  let!(:instrument) { FactoryBot.create(:instrument, name: 'BTC-USDT') }

  describe 'POST /orders' do
    context 'with valid parameters' do
      it 'creates a new order and returns status 201' do
        post '/orders', params: { instrument_name: 'BTC-USDT', quantity: 1.5 }

        expect(response).to have_http_status(:created)
        json_response = JSON.parse(response.body)
        expect(json_response['status']).to eq('open')
        expect(json_response['order_type']).to eq('market')
      end
    end

    context 'with an invalid instrument' do
      it 'returns a 404 not found error' do
        post '/orders', params: { instrument_name: 'FAKE-COIN', quantity: 1.0 }

        expect(response).to have_http_status(:not_found)
        expect(JSON.parse(response.body)['error']).to eq('Instrument pair not found')
      end
    end
  end

  describe 'GET /orders/open' do
    it 'returns all open orders' do
      FactoryBot.create(:order, instrument: instrument, status: 'open')
      FactoryBot.create(:order, instrument: instrument, status: 'open')
      FactoryBot.create(:order, instrument: instrument, status: 'accepted') # Should not be returned

      get '/orders/open'

      expect(response).to have_http_status(:success)
      json_response = JSON.parse(response.body)
      expect(json_response.size).to eq(2)
    end
  end
end