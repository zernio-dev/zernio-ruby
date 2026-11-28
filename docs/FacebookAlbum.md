# Zernio::FacebookAlbum

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Facebook album ID. |  |
| **name** | **String** | Album title. |  |
| **description** | **String** |  |  |
| **count** | **Integer** | Approximate number of photos in the album as Meta counts them. |  |
| **created_time** | **String** | Creation time as Meta returns it (ISO 8601). |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::FacebookAlbum.new(
  id: null,
  name: null,
  description: null,
  count: null,
  created_time: null
)
```

