# Zernio::CreatePaymentMethodSetupLink201Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **url** | **String** | Stripe&#39;s page where the person saves the card. |  |
| **session_id** | **String** | The Stripe Checkout Session (&#x60;cs_...&#x60;). Read where it stands with &#x60;GET /v1/billing/payment-methods/setup-link/{sessionId}&#x60;. |  |
| **expires_at** | **Time** | When the link stops working. |  |
| **make_default** | **Boolean** | Whether the saved card will become the default card. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreatePaymentMethodSetupLink201Response.new(
  url: null,
  session_id: null,
  expires_at: null,
  make_default: null
)
```

