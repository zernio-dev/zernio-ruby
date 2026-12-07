# Zernio::BulkDeletePostsRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **post_ids** | **Array&lt;String&gt;** | The posts to delete. Ignored when &#x60;filters&#x60; is sent. | [optional] |
| **filters** | [**BulkDeletePostsRequestFilters**](BulkDeletePostsRequestFilters.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::BulkDeletePostsRequest.new(
  post_ids: null,
  filters: null
)
```

