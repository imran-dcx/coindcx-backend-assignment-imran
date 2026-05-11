require 'rails_helper'

RSpec.describe "Instruments API", type: :request do
  describe "GET /instruments" do
    it "returns a successful response" do
      FactoryBot.create(:instrument)
      get '/instruments'
      
      expect(response).to have_http_status(:success)
      expect(JSON.parse(response.body).size).to be >= 1
    end
  end
end