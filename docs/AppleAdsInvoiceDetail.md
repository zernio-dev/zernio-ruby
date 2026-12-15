# Zernio::AppleAdsInvoiceDetail

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **primary_buyer_name** | **String** | The name of the primary buyer. |  |
| **primary_buyer_email** | **String** | The email address of the primary buyer. |  |
| **billing_email** | **String** | The email address invoices go to. |  |
| **client_name** | **String** | The advertiser or product the campaign is for. | [optional] |
| **order_number** | **String** | The purchase order number. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::AppleAdsInvoiceDetail.new(
  primary_buyer_name: null,
  primary_buyer_email: null,
  billing_email: null,
  client_name: null,
  order_number: null
)
```

