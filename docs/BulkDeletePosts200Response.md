# Zernio::BulkDeletePosts200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message** | **String** |  |  |
| **deleted_count** | **Integer** | Posts deleted. |  |
| **hidden_count** | **Integer** | Published posts hidden from the post list instead. |  |
| **skipped_published** | **Integer** | Same as &#x60;hiddenCount&#x60;. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::BulkDeletePosts200Response.new(
  message: null,
  deleted_count: null,
  hidden_count: null,
  skipped_published: null
)
```

