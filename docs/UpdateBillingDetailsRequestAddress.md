# Zernio::UpdateBillingDetailsRequestAddress

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **line1** | **String** | Street address. Omit to send only the country (and postal code). | [optional] |
| **line2** | **String** |  | [optional] |
| **city** | **String** |  | [optional] |
| **state** | **String** |  | [optional] |
| **postal_code** | **String** | Required by Stripe Tax in the US and Canada. | [optional] |
| **country** | **String** | ISO 3166-1 alpha-2 country code, for example ES. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateBillingDetailsRequestAddress.new(
  line1: null,
  line2: null,
  city: null,
  state: null,
  postal_code: null,
  country: null
)
```

