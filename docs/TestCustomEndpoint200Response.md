# Zernio::TestCustomEndpoint200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **delivered** | **Boolean** | The endpoint answered with a 2xx. |  |
| **status_code** | **Integer** | The HTTP status; null when the endpoint never answered. |  |
| **error** | **String** | Why the test event was not delivered. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::TestCustomEndpoint200Response.new(
  delivered: null,
  status_code: null,
  error: null
)
```

