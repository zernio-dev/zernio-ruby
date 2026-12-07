# Zernio::GetPaymentMethodSetupLink200ResponseVerification

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **required** | **Boolean** | The account owes the card check, paid from the Billing page of the dashboard. |  |
| **amount_cents** | **Integer** | The amount of the card check, in cents. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetPaymentMethodSetupLink200ResponseVerification.new(
  required: null,
  amount_cents: null
)
```

