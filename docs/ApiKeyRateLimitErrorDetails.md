# Zernio::ApiKeyRateLimitErrorDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **current_count** | **Integer** | Requests counted in the current window. |  |
| **limit** | **Integer** | Requests allowed in the window. |  |
| **retry_after_seconds** | **Integer** | The same value as &#x60;Retry-After&#x60;. |  |
| **scope** | **String** | The route limit that was reached, when it is tighter than the key limit. | [optional] |
| **window** | **String** | That route limit&#39;s window, for example &#x60;1 m&#x60;. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ApiKeyRateLimitErrorDetails.new(
  current_count: null,
  limit: null,
  retry_after_seconds: null,
  scope: null,
  window: null
)
```

