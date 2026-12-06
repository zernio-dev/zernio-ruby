# Zernio::ApiKeyRateLimitError

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **error** | **String** |  |  |
| **details** | [**ApiKeyRateLimitErrorDetails**](ApiKeyRateLimitErrorDetails.md) |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ApiKeyRateLimitError.new(
  error: Rate limit exceeded. Please retry after 12 seconds.,
  details: null
)
```

