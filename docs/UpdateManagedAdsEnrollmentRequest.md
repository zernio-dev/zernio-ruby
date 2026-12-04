# Zernio::UpdateManagedAdsEnrollmentRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **registered_address** | **String** |  | [optional] |
| **registration_document_key** | **String** | The &#x60;documentKey&#x60; of an uploaded company registration document. | [optional] |
| **representative_id_document_key** | **String** | The &#x60;documentKey&#x60; of an uploaded photo ID (passport, ID card or driving licence) of the authorized representative. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateManagedAdsEnrollmentRequest.new(
  registered_address: null,
  registration_document_key: null,
  representative_id_document_key: null
)
```

