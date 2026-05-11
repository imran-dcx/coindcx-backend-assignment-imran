FactoryBot.define do
  factory :instrument do
    name { ["BTC-USDT", "ETH-USDT", "XRP-USDT"].sample }
  end
end