# Zernio::GetAnalyticsAddonAccess200ResponseAnalytics

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **price** | **Float** | Price per billing period, in USD. | [optional] |
| **price_id** | **String** |  | [optional] |
| **monthly_price** | **Float** | On a yearly plan, the monthly price for comparison. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetAnalyticsAddonAccess200ResponseAnalytics.new(
  price: null,
  price_id: null,
  monthly_price: null
)
```

