# Zernio::GetWebhookDeliveryStats200ResponseStatsValue

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **total** | **Integer** | Deliveries attempted in the window |  |
| **failed** | **Integer** | Failed deliveries in the window |  |
| **last_at** | **String** | When the most recent delivery in the window was made (UTC) |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetWebhookDeliveryStats200ResponseStatsValue.new(
  total: null,
  failed: null,
  last_at: null
)
```

