# Zernio::FacebookPageImages

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **picture_url** | **String** | Temporary Facebook CDN URL of the large profile picture. |  |
| **is_default_picture** | **Boolean** | True while the Page shows Facebook&#39;s default avatar. |  |
| **cover_photo_id** | **String** | Facebook photo ID of the cover, null when the Page has none. |  |
| **cover_url** | **String** | Temporary Facebook CDN URL of the cover photo. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::FacebookPageImages.new(
  picture_url: null,
  is_default_picture: null,
  cover_photo_id: null,
  cover_url: null
)
```

