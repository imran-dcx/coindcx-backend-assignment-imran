FactoryBot.define do
  factory :order do
    association :instrument
    quantity { Faker::Number.decimal(l_digits: 2) }
    order_type { "market" }
    status { "open" }
  end
end