# Zernio::UpdateBillingDetailsRequestTaxId

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | A Stripe tax id type, for example eu_vat, gb_vat, us_ein, au_abn. |  |
| **value** | **String** | The number, for example ESB12345678. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateBillingDetailsRequestTaxId.new(
  type: null,
  value: null
)
```

