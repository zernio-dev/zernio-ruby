# Zernio::InlineObject10

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **error** | **String** | Human-readable error message suitable for end-user display. |  |
| **code** | **String** | Machine-readable error code. Stable across versions. |  |
| **reason** | **String** | Discriminator for which gate fired. |  |
| **documentation_url** | **String** | Link to the relevant documentation page. | [optional] |
| **dashboard_url** | **String** | Deep-link to send the end-user to. For &#x60;free_tier_exceeded&#x60; and &#x60;twitter_passthrough&#x60; this opens the add-payment-method drawer on the Zernio billing page. For &#x60;enterprise_required&#x60; this is the Zernio enterprise contact page.  | [optional] |
| **details** | [**InlineObject10Details**](InlineObject10Details.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::InlineObject10.new(
  error: X (Twitter) requires a payment method due to API pass-through costs. Add a payment method to connect an X account.,
  code: null,
  reason: null,
  documentation_url: https://docs.zernio.com/pricing/payment-method-required,
  dashboard_url: https://zernio.com/dashboard/billing?add_payment_method&#x3D;1,
  details: null
)
```

