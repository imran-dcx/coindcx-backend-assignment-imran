class InstrumentsController < ApplicationController
    before_action :set_instrument, only: [:show, :update, :destroy]
  
    # GET /instruments
    def index
      @instruments = Instrument.all
      render json: @instruments
    end
  
    # GET /instruments/:id
    def show
      render json: @instrument
    end
  
    # POST /instruments
    def create
      @instrument = Instrument.new(instrument_params)
      if @instrument.save
        render json: @instrument, status: :created
      else
        render json: @instrument.errors, status: :unprocessable_entity
      end
    end
  
    # PATCH/PUT /instruments/:id
    def update
      if @instrument.update(instrument_params)
        render json: @instrument
      else
        render json: @instrument.errors, status: :unprocessable_entity
      end
    end
  
    # DELETE /instruments/:id
    def destroy
      @instrument.destroy
      head :no_content
    end
  
    private
  
    def set_instrument
      @instrument = Instrument.find(params[:id])
    rescue ActiveRecord::RecordNotFound
      render json: { error: 'Instrument not found' }, status: :not_found
    end
  
    def instrument_params
      params.require(:instrument).permit(:name)
    end
  end