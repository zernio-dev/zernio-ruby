# Zernio::InstagramPlatformDataUserTagsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **username** | **String** | Instagram username (@ symbol is optional and will be removed automatically) |  |
| **x** | **Float** | X coordinate position from left edge (0.0 &#x3D; left, 0.5 &#x3D; center, 1.0 &#x3D; right). Required for photos, ignored for Reels/videos, optional for image stories, send both x and y on video stories. | [optional] |
| **y** | **Float** | Y coordinate position from top edge (0.0 &#x3D; top, 0.5 &#x3D; center, 1.0 &#x3D; bottom). Required for photos, ignored for Reels/videos, optional for image stories, send both x and y on video stories. | [optional] |
| **media_index** | **Integer** | Zero-based index of the carousel item to tag. Defaults to 0. Tags on out-of-range indices are ignored. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::InstagramPlatformDataUserTagsInner.new(
  username: friend_username,
  x: 0.5,
  y: 0.5,
  media_index: 0
)
```

