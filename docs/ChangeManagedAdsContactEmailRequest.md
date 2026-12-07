# Zernio::ChangeManagedAdsContactEmailRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **contact_email** | **String** |  |  |
| **enrollment_id** | **String** | Which business, when several wait (the &#x60;id&#x60; from &#x60;GET /v1/ads/managed/enrollment&#x60;, &#x60;enrollments&#x60;). Optional with one. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ChangeManagedAdsContactEmailRequest.new(
  contact_email: null,
  enrollment_id: null
)
```

