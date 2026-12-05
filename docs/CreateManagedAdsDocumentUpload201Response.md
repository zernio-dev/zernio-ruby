# Zernio::CreateManagedAdsDocumentUpload201Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **upload_url** | **String** | PUT the file here with the &#x60;Content-Type&#x60; header set to &#x60;contentType&#x60;. |  |
| **document_key** | **String** | Send this to &#x60;POST&#x60; or &#x60;PATCH /v1/ads/managed/enrollment&#x60; once uploaded. |  |
| **content_type** | **String** |  |  |
| **max_bytes** | **Integer** | The largest file accepted, in bytes (10 MB). |  |
| **expires_in** | **Integer** | Seconds the link stays valid. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreateManagedAdsDocumentUpload201Response.new(
  upload_url: null,
  document_key: null,
  content_type: null,
  max_bytes: null,
  expires_in: null
)
```

