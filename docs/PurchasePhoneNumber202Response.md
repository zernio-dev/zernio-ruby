# Zernio::PurchasePhoneNumber202Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  | [optional] |
| **country** | **String** |  | [optional] |
| **number_type** | **String** | The type that will be ordered after KYC approval. | [optional] |
| **purchase_intent_id** | **String** | Echo of the purchaseIntentId you sent. Pass it to the KYC submission (or the KYC share link) so the resulting numbers and their whatsapp.number.* webhooks carry it. | [optional] |
| **kyc_url** | **String** | Relative API path of the KYC form spec, for your server: it needs your API key and returns JSON. Never send it to your customer.  For a link they can open, call POST /v1/phone-numbers/kyc/share. Types marked &#x60;fulfilment: request&#x60; in GET /v1/phone-numbers/countries have no hosted link. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::PurchasePhoneNumber202Response.new(
  status: null,
  country: null,
  number_type: null,
  purchase_intent_id: null,
  kyc_url: null
)
```

