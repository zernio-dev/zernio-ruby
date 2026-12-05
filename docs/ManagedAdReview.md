# Zernio::ManagedAdReview

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** | Always &#x60;pending&#x60; here: the decision arrives as &#x60;ad.review.approved&#x60; or &#x60;ad.review.rejected&#x60; and in GET /v1/ads/managed/reviews. | [optional] |
| **reason** | **String** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ManagedAdReview.new(
  status: null,
  reason: null
)
```

