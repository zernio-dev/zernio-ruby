# Zernio::BillingDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The person or company invoices are issued to. |  |
| **address** | [**BillingDetailsAddress**](BillingDetailsAddress.md) |  |  |
| **tax_ids** | [**Array&lt;BillingDetailsTaxIdsInner&gt;**](BillingDetailsTaxIdsInner.md) |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::BillingDetails.new(
  name: null,
  address: null,
  tax_ids: null
)
```

