class CryptoPricesController < ApplicationController
  
    # GET /crypto_prices/latest?pair=BTC-USDT
    def latest
      instrument = Instrument.find_by(name: params[:pair])
      
      if instrument
        # Order by created_at descending to get the newest price
        latest_price = instrument.crypto_prices.order(created_at: :desc).first
        render json: { pair: instrument.name, latest_price: latest_price.price, updated_at: latest_price.created_at }
      else
        render json: { error: 'Instrument pair not found' }, status: :not_found
      end
    end
  
    # POST /crypto_prices/update_random?pair=BTC-USDT
    def update_random
      instrument = Instrument.find_by(name: params[:pair])
      
      if instrument
        # Generate a random fluctuation (+/- 5%) based on the last known price
        last_price = instrument.crypto_prices.order(created_at: :desc).first&.price || 100.0
        random_multiplier = rand(0.95..1.05)
        new_price = (last_price * random_multiplier).round(2)
  
        crypto_price = instrument.crypto_prices.create!(price: new_price)
        
        render json: { message: 'Price updated randomly', pair: instrument.name, new_price: crypto_price.price }
      else
        render json: { error: 'Instrument pair not found' }, status: :not_found
      end
    end
  
  end