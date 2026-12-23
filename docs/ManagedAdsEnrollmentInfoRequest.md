# Zernio::ManagedAdsEnrollmentInfoRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Send it as &#x60;requestId&#x60; with your answer. |  |
| **request** | **String** | What the review needs. |  |
| **requested_at** | **Time** |  |  |
| **answer** | **String** | Your answer, once sent. |  |
| **answered_at** | **Time** |  |  |
| **document_count** | **Integer** | Number of files attached to your answer (omitted when none). | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ManagedAdsEnrollmentInfoRequest.new(
  id: null,
  request: null,
  requested_at: null,
  answer: null,
  answered_at: null,
  document_count: null
)
```

