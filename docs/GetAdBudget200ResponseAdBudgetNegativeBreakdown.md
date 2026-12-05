# Zernio::GetAdBudget200ResponseAdBudgetNegativeBreakdown

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ad_spend_cents** | **Integer** | Spend of ad accounts by Zernio and its fee, including spend the ad network reported after your ads paused. |  |
| **other_usage_cents** | **Integer** | Everything else: pay-per-use such as X API, SMS, calls and phone numbers, and any refunded or disputed payment into the balance. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetAdBudget200ResponseAdBudgetNegativeBreakdown.new(
  ad_spend_cents: null,
  other_usage_cents: null
)
```

