class Instrument < ApplicationRecord
    has_many :crypto_prices, dependent: :destroy
    has_many :orders, dependent: :destroy
  
    validates :name, presence: true, uniqueness: true
  end