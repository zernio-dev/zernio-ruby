# Zernio::GetManagedAdAccountPage200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_connection** | [**ManagedPageConnection**](ManagedPageConnection.md) |  |  |
| **candidates** | [**Array&lt;GetManagedAdAccountPage200ResponseCandidatesInner&gt;**](GetManagedAdAccountPage200ResponseCandidatesInner.md) |  |  |
| **suggested_page_id** | **String** |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetManagedAdAccountPage200Response.new(
  page_connection: null,
  candidates: null,
  suggested_page_id: null
)
```

