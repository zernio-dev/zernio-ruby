# Zernio::ListWhatsAppCalls200ResponseCallsInnerBilling

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **meta_cost_usd** | **Float** | Meta per-minute charge, billed by Meta directly to your WABA. Display only; not billed by Zernio. | [optional] |
| **telnyx_cost_usd** | **Float** | Component amount. Read billableCostUSD for the Zernio charge. | [optional] |
| **recording_cost_usd** | **Float** | Component amount. Read billableCostUSD for the Zernio charge. | [optional] |
| **billable_cost_usd** | **Float** | The amount Zernio charges you. Meta bills its fees separately. | [optional] |
| **total_cost_usd** | **Float** | Full cost incl. the Meta portion you pay directly. Display only. | [optional] |
| **currency** | **String** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ListWhatsAppCalls200ResponseCallsInnerBilling.new(
  meta_cost_usd: null,
  telnyx_cost_usd: null,
  recording_cost_usd: null,
  billable_cost_usd: null,
  total_cost_usd: null,
  currency: null
)
```

