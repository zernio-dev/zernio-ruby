# Zernio::AuthProviderError

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **code** | **String** | The most specific code: the first AADSTS code for Microsoft (for example AADSTS53003, blocked by Conditional Access), otherwise the OAuth error. |  |
| **error** | **String** | The OAuth error, such as invalid_grant or interaction_required. |  |
| **message** | **String** | The provider&#39;s error description, whitespace collapsed and cut to 500 characters. Microsoft&#39;s includes its trace and correlation IDs. |  |
| **error_codes** | **Array&lt;Integer&gt;** | Microsoft only: every AADSTS code in the answer, as numbers. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::AuthProviderError.new(
  code: AADSTS53003,
  error: invalid_grant,
  message: null,
  error_codes: [53003]
)
```

