# Zernio::ListManagedAdReviews200ResponseReviewsInnerAllOfNetworkIssuesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **title** | **String** | The problem, in the network&#39;s words. |  |
| **detail** | **String** | The network&#39;s explanation. Null when it gave none. |  |
| **placement** | **String** | The placement the problem is about, such as &#x60;instagram&#x60;. Null when it is not about one placement. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ListManagedAdReviews200ResponseReviewsInnerAllOfNetworkIssuesInner.new(
  title: null,
  detail: null,
  placement: null
)
```

