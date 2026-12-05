# Zernio::GetOAuthUserInfo200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sub** | **String** | Stable Zernio user id. |  |
| **name** | **String** |  | [optional] |
| **picture** | **String** |  | [optional] |
| **email** | **String** | With the email scope. | [optional] |
| **email_verified** | **Boolean** | With the email scope. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetOAuthUserInfo200Response.new(
  sub: null,
  name: null,
  picture: null,
  email: null,
  email_verified: null
)
```

