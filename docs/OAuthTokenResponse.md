# Zernio::OAuthTokenResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **access_token** | **String** | Send as Authorization: Bearer. Starts with late_at_. |  |
| **token_type** | **String** |  |  |
| **expires_in** | **Integer** | Seconds until the access token expires (3600). |  |
| **refresh_token** | **String** | Starts with late_rt_. Lasts 30 days and is replaced by a new one on every refresh. |  |
| **scope** | **String** | Space-separated scopes the tokens carry. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::OAuthTokenResponse.new(
  access_token: null,
  token_type: null,
  expires_in: null,
  refresh_token: null,
  scope: null
)
```

