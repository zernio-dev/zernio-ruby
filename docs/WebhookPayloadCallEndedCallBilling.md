# Zernio::WebhookPayloadCallEndedCallBilling

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **meta_cost_usd** | **Float** | Meta per-minute charge. Billed by Meta DIRECTLY to your WhatsApp Business Account payment method (your separate Meta invoice). Zernio does NOT charge this. Display only. | [optional] |
| **telnyx_cost_usd** | **Float** | Component amount. Read billableCostUSD for the Zernio charge. | [optional] |
| **recording_cost_usd** | **Float** | Component amount. Read billableCostUSD for the Zernio charge. | [optional] |
| **billable_cost_usd** | **Float** | The amount Zernio charges you. Meta bills its fees separately. | [optional] |
| **total_cost_usd** | **Float** | Combined total of the Zernio charge and any fees billed directly by Meta. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::WebhookPayloadCallEndedCallBilling.new(
  meta_cost_usd: null,
  telnyx_cost_usd: null,
  recording_cost_usd: null,
  billable_cost_usd: null,
  total_cost_usd: null
)
```

