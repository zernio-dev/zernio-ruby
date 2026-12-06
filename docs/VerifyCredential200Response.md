# Zernio::VerifyCredential200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **valid** | **Boolean** |  | [optional] |
| **user_id** | **String** |  | [optional] |
| **name** | **String** | Display name of the credential&#39;s owner. | [optional] |
| **email** | **String** | Email of the credential&#39;s owner. Null for an OAuth token whose grant lacks the email scope, unless the user approved it before 16 December 2026. Use GET /api/oauth/userinfo with the email scope to read it. | [optional] |
| **auth_type** | **String** |  | [optional] |
| **scope** | **String** | Granted OAuth scopes, space-separated. Null for API keys. | [optional] |
| **audience** | **String** | Resource the OAuth token was issued for (RFC 8707), for example https://mcp.zernio.com/mcp. Null for API keys and for tokens issued without one. | [optional] |
| **client_id** | **String** | OAuth client the token was issued to (its client_id). Null for API keys. | [optional] |
| **workspace_id** | **String** | The workspace the credential acts in: for an OAuth token, the one the user picked on the consent screen. Key your stored connection on userId and workspaceId. Null for a credential of an account with no workspace yet. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::VerifyCredential200Response.new(
  valid: null,
  user_id: null,
  name: null,
  email: null,
  auth_type: null,
  scope: null,
  audience: null,
  client_id: null,
  workspace_id: null
)
```

