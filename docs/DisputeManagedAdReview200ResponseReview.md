# Zernio::DisputeManagedAdReview200ResponseReview

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ad_id** | **String** |  |  |
| **status** | **String** |  |  |
| **reason** | **String** | Why the ad did not pass or was paused. |  |
| **stage** | **String** | &#x60;checking&#x60; while the automatic check runs (seconds to minutes), &#x60;staff_review&#x60; while a person checks it, then the decision: &#x60;passed&#x60;, &#x60;not_passed&#x60; or &#x60;paused&#x60;. |  |
| **message** | **String** | The sentence to show. |  |
| **expected_by** | **Time** | When a person should have checked the ad. Only on &#x60;staff_review&#x60;. |  |
| **disputed_at** | **Time** |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::DisputeManagedAdReview200ResponseReview.new(
  ad_id: null,
  status: null,
  reason: null,
  stage: null,
  message: null,
  expected_by: null,
  disputed_at: null
)
```

