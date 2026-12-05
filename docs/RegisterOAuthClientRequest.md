# Zernio::RegisterOAuthClientRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **client_name** | **String** | Shown on the consent screen and in Connected apps. Cut to 200 characters. |  |
| **redirect_uris** | **Array&lt;String&gt;** |  |  |
| **token_endpoint_auth_method** | **String** |  | [optional][default to &#39;none&#39;] |
| **grant_types** | **Array&lt;String&gt;** | Unknown values are ignored. Default [authorization_code]; refresh works either way. | [optional] |
| **response_types** | **Array&lt;String&gt;** |  | [optional] |
| **scope** | **String** | Space-separated scopes. Unknown scopes are refused. | [optional] |
| **logo_uri** | **String** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::RegisterOAuthClientRequest.new(
  client_name: null,
  redirect_uris: null,
  token_endpoint_auth_method: null,
  grant_types: null,
  response_types: null,
  scope: null,
  logo_uri: null
)
```

