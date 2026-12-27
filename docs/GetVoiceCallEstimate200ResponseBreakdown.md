# Zernio::GetVoiceCallEstimate200ResponseBreakdown

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **telnyx_cost_usd** | **Float** | Your connection subtotal, including routing and call control. Count it once. | [optional] |
| **carrier_cost_usd** | **Float** | Your routing charge, included in telnyxCostUSD. | [optional] |
| **call_control_cost_usd** | **Float** | Your call control charge, included in telnyxCostUSD. Zero on SIP trunks. | [optional] |
| **recording_cost_usd** | **Float** | Your price for recording. | [optional] |
| **transcription_cost_usd** | **Float** | Your price for transcription. | [optional] |
| **branded_call_usd** | **Float** | Branded Calling surcharge, 0 unless &#x60;from&#x60; is a verified branded number calling a US destination. | [optional] |
| **billable_cost_usd** | **Float** | What Zernio bills for the call. | [optional] |
| **total_cost_usd** | **Float** | Equals billableCostUSD (no separate Meta bill on PSTN); kept for shape parity with the WhatsApp estimate. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetVoiceCallEstimate200ResponseBreakdown.new(
  telnyx_cost_usd: null,
  carrier_cost_usd: null,
  call_control_cost_usd: null,
  recording_cost_usd: null,
  transcription_cost_usd: null,
  branded_call_usd: null,
  billable_cost_usd: null,
  total_cost_usd: null
)
```

