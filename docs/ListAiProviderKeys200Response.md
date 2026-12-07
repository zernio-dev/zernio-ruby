# Zernio::ListAiProviderKeys200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **providers** | [**ListAiProviderKeys200ResponseProviders**](ListAiProviderKeys200ResponseProviders.md) |  |  |
| **workspace_fallback** | **Boolean** | In a workspace only. Members with no key of their own run their AI steps on the workspace&#39;s key. | [optional] |
| **can_manage** | **Boolean** | In a workspace only. The caller may set keys and &#x60;workspaceFallback&#x60;. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ListAiProviderKeys200Response.new(
  providers: null,
  workspace_fallback: null,
  can_manage: null
)
```

