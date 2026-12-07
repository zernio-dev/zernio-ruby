# Zernio::WebhookPayloadManagedAdsBalance

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **level** | **String** |  | [optional] |
| **remaining_usd_cents** | **Integer** |  | [optional] |
| **runway_days** | **Float** |  | [optional] |
| **run_line_usd_cents** | **Integer** | Ads pause when the balance reaches it. | [optional] |
| **auto_top_up** | **Boolean** |  | [optional] |
| **auto_top_up_below_usd_cents** | **Integer** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::WebhookPayloadManagedAdsBalance.new(
  level: null,
  remaining_usd_cents: null,
  runway_days: null,
  run_line_usd_cents: null,
  auto_top_up: null,
  auto_top_up_below_usd_cents: null
)
```

