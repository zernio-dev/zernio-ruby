# Zernio::BillingDetailsTaxIdsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | Stripe tax id type, for example eu_vat. |  |
| **value** | **String** |  |  |
| **verification** | **String** | Stripe&#39;s check of the number (VIES for an EU VAT number). Null when Stripe does not check this type. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::BillingDetailsTaxIdsInner.new(
  type: null,
  value: null,
  verification: null
)
```

