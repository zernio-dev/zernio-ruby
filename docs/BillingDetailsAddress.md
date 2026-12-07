# Zernio::BillingDetailsAddress

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **line1** | **String** |  | [optional] |
| **line2** | **String** |  | [optional] |
| **city** | **String** |  | [optional] |
| **state** | **String** |  | [optional] |
| **postal_code** | **String** |  | [optional] |
| **country** | **String** | ISO 3166-1 alpha-2 country code. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::BillingDetailsAddress.new(
  line1: null,
  line2: null,
  city: null,
  state: null,
  postal_code: null,
  country: null
)
```

