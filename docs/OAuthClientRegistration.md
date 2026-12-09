# Zernio::OAuthClientRegistration

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **client_id** | **String** | Starts with late_cid_. |  |
| **client_name** | **String** |  |  |
| **client_secret** | **String** | Shown once. Enforced at the token and revocation endpoints when token_endpoint_auth_method is client_secret_post or client_secret_basic. For a public client (none) it is returned for compatibility and never checked: do not rely on it. |  |
| **client_id_issued_at** | **Integer** | Unix seconds. |  |
| **client_secret_expires_at** | **Integer** | 0 (never expires). |  |
| **redirect_uris** | **Array&lt;String&gt;** |  |  |
| **grant_types** | **Array&lt;String&gt;** |  |  |
| **response_types** | **Array&lt;String&gt;** |  |  |
| **token_endpoint_auth_method** | **String** |  |  |
| **scope** | **String** | Space-separated scopes the client may request. |  |
| **logo_uri** | **String** | Present when the logo was kept (see the request field). | [optional] |
| **registration_access_token** | **String** | Shown once. Authenticates DELETE on registration_client_uri (RFC 7592). Absent on a shared client. | [optional] |
| **registration_client_uri** | **String** | https://zernio.com/api/oauth/register/{client_id}. Absent on a shared client. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::OAuthClientRegistration.new(
  client_id: null,
  client_name: null,
  client_secret: null,
  client_id_issued_at: null,
  client_secret_expires_at: null,
  redirect_uris: null,
  grant_types: null,
  response_types: null,
  token_endpoint_auth_method: null,
  scope: null,
  logo_uri: null,
  registration_access_token: null,
  registration_client_uri: null
)
```

