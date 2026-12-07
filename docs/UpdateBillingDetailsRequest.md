# Zernio::UpdateBillingDetailsRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The person or company invoices are issued to. | [optional] |
| **address** | [**UpdateBillingDetailsRequestAddress**](UpdateBillingDetailsRequestAddress.md) |  | [optional] |
| **tax_id** | [**UpdateBillingDetailsRequestTaxId**](UpdateBillingDetailsRequestTaxId.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateBillingDetailsRequest.new(
  name: null,
  address: null,
  tax_id: null
)
```

