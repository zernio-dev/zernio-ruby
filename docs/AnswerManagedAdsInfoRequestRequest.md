# Zernio::AnswerManagedAdsInfoRequestRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **enrollment_id** | **String** | The application&#39;s &#x60;id&#x60;. |  |
| **request_id** | **String** | The &#x60;infoRequest.id&#x60; you answer. If the question was replaced meanwhile, the answer is refused (409) instead of filed under the new one. | [optional] |
| **answer** | **String** |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::AnswerManagedAdsInfoRequestRequest.new(
  enrollment_id: null,
  request_id: null,
  answer: null
)
```

