# Zernio::OAuthError

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **error** | **String** | invalid_request, invalid_client, invalid_grant, invalid_scope, invalid_target, unsupported_grant_type, invalid_client_metadata, invalid_redirect_uri, invalid_token, too_many_requests or server_error. |  |
| **error_description** | **String** | Human-readable detail. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::OAuthError.new(
  error: null,
  error_description: null
)
```

