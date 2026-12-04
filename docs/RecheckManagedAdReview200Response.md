# Zernio::RecheckManagedAdReview200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **review** | [**ManagedAdReviewState**](ManagedAdReviewState.md) |  |  |
| **passed** | **Boolean** | Whether the check passed. The ad stays paused until Zernio switches it back on. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::RecheckManagedAdReview200Response.new(
  review: null,
  passed: null
)
```

