# Zernio::GetBalance200ResponseNegativeBreakdown

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ad_spend_cents** | **Integer** | Spend of ad accounts by Zernio and its fee, in USD cents, including spend the ad network reported after your ads paused. |  |
| **other_usage_cents** | **Integer** | Everything else, in USD cents: pay-per-use such as X API, SMS, calls and phone numbers, and any refunded or disputed payment into the balance. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetBalance200ResponseNegativeBreakdown.new(
  ad_spend_cents: null,
  other_usage_cents: null
)
```

