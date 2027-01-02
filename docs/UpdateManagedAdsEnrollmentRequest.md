# Zernio::UpdateManagedAdsEnrollmentRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **enrollment_id** | **String** | Which business, when several wait (the &#x60;id&#x60; from &#x60;GET /v1/ads/managed/enrollment&#x60;, &#x60;enrollments&#x60;). Optional with one. | [optional] |
| **registered_address** | **String** |  | [optional] |
| **registration_document_key** | **String** | The &#x60;documentKey&#x60; of an uploaded company registration document. | [optional] |
| **representative_id_document_key** | **String** | The &#x60;documentKey&#x60; of an uploaded photo ID (passport, ID card or driving licence) of the authorized representative. | [optional] |
| **sector_licence_document_key** | **String** | The &#x60;documentKey&#x60; of an uploaded sector licence or network certification for regulated verticals (pharma, online gambling, financial products, political ads). Await Zernio staff approval before launching ads. | [optional] |
| **replace_on_suspension** | **Boolean** | Whether a Google account closed for inactivity should be replaced automatically. Meta is not available yet. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateManagedAdsEnrollmentRequest.new(
  enrollment_id: null,
  registered_address: null,
  registration_document_key: null,
  representative_id_document_key: null,
  sector_licence_document_key: null,
  replace_on_suspension: null
)
```

