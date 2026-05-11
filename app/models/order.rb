class Order < ApplicationRecord
  belongs_to :instrument

  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :order_type, presence: true, inclusion: { in: ['market'] }
  validates :status, presence: true, inclusion: { in: ['open', 'accepted', 'rejected'] }
end