class OrdersController < ApplicationController
    before_action :set_order, only: [:show, :update]
  
    # POST /orders (Place an order)
    # Expected params: { instrument_name: "BTC-USDT", quantity: 1.5 }
    def create
      instrument = Instrument.find_by(name: params[:instrument_name])
      
      if instrument.nil?
        return render json: { error: 'Instrument pair not found' }, status: :not_found
      end
  
      # Build the order. 'type' is hardcoded to "market" and initial status to "open" per requirements.
      @order = instrument.orders.build(
        quantity: params[:quantity],
        order_type: 'market', 
        status: 'open'
      )
  
      if @order.save
        render json: @order, status: :created
      else
        render json: @order.errors, status: :unprocessable_entity
      end
    end
  
    # GET /orders/open (List all open orders)
    def open
      @orders = Order.where(status: 'open')
      render json: @orders
    end
  
    # PATCH/PUT /orders/:id (Update the order - Back-office)
    # Expected params: { status: "accepted" }
    def update
      # In a real app, you'd have authorization here to ensure only admins can do this.
      if @order.update(status_param)
        render json: @order
      else
        render json: @order.errors, status: :unprocessable_entity
      end
    end
  
    # GET /orders/:id (See order details)
    def show
      render json: @order
    end
  
    private
  
    def set_order
      @order = Order.find(params[:id])
    rescue ActiveRecord::RecordNotFound
      render json: { error: 'Order not found' }, status: :not_found
    end
  
    # We only permit updating the status for back-office operations
    def status_param
      params.permit(:status)
    end
  end