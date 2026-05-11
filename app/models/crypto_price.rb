class CryptoPrice < ApplicationRecord
  belongs_to :instrument

  validates :price, presence: true, numericality: { greater_than: 0 }
end