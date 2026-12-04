# Zernio::CreateHostedTopupRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **funding_key** | **String** | One per payment attempt. Resend the same body with the same key to read where it stands. |  |
| **amount_cents** | **Integer** | Amount to credit to your balance, in cents: $5 to $100,000. Tax is charged on top. |  |
| **expected_total_cents** | **Integer** | The &#x60;totalCents&#x60; from &#x60;POST /v1/balance/top-ups/preview&#x60;. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreateHostedTopupRequest.new(
  funding_key: null,
  amount_cents: null,
  expected_total_cents: null
)
```

