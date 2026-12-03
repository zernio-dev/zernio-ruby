# Zernio::ListInboxReviews200ResponseDataInnerRepliesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The Facebook comment id. |  |
| **text** | **String** |  |  |
| **created** | **Time** |  |  |
| **parent_id** | **String** | The comment this one answers, null for a comment on the review itself. |  |
| **from_page** | **Boolean** | Whether the Page wrote it. |  |
| **author** | [**ListInboxReviews200ResponseDataInnerRepliesInnerAuthor**](ListInboxReviews200ResponseDataInnerRepliesInnerAuthor.md) |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ListInboxReviews200ResponseDataInnerRepliesInner.new(
  id: null,
  text: null,
  created: null,
  parent_id: null,
  from_page: null,
  author: null
)
```

