# Zernio::WebhookPayloadBalanceAutoRechargeFailedAutoRecharge

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **attempt** | **Integer** | Zero-based attempt counter for this auto top-up charge. |  |
| **failure_kind** | **String** | Category of card failure: declined, no_card, or card_verification. |  |
| **decline_code** | **String** | Stripe decline code when available (null for missing card or fraud blocks). |  |
| **reason** | **String** | Human-readable summary of why the charge failed. |  |
| **retry_count** | **Integer** | Consecutive failed card attempts in this streak. |  |
| **next_retry_at** | **Time** | UTC time of the next scheduled backoff retry, or null when auto top-up was turned off. |  |
| **disabled** | **Boolean** | True when this failure turned auto top-up off (&#x60;payment_failed&#x60;), false while backoff retries remain. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::WebhookPayloadBalanceAutoRechargeFailedAutoRecharge.new(
  attempt: null,
  failure_kind: null,
  decline_code: null,
  reason: null,
  retry_count: null,
  next_retry_at: null,
  disabled: null
)
```

