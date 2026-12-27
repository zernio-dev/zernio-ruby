# Zernio::GetWhatsAppCallEstimate200ResponseBreakdown

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **meta_minutes** | **Integer** |  | [optional] |
| **meta_cost_usd** | **Float** | Estimated amount Meta bills separately to your WhatsApp Business Account. | [optional] |
| **telnyx_cost_usd** | **Float** | Your price for the connection. | [optional] |
| **recording_cost_usd** | **Float** | Your price for recording. | [optional] |
| **billable_cost_usd** | **Float** | Estimated Zernio charge for the requested minutes. Meta bills its fees separately. | [optional] |
| **total_cost_usd** | **Float** | Estimated full cost incl. the Meta portion you pay directly. Display only. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetWhatsAppCallEstimate200ResponseBreakdown.new(
  meta_minutes: null,
  meta_cost_usd: null,
  telnyx_cost_usd: null,
  recording_cost_usd: null,
  billable_cost_usd: null,
  total_cost_usd: null
)
```

