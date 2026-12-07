# Zernio::AdFieldsPostIdAnyOf

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **_id** | **String** |  | [optional] |
| **media_items** | **Array&lt;Object&gt;** |  | [optional] |
| **content** | **String** | null when the post content is no longer retained (&#x60;contentNotRetained&#x60;). | [optional] |
| **content_not_retained** | **Boolean** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::AdFieldsPostIdAnyOf.new(
  _id: null,
  media_items: null,
  content: null,
  content_not_retained: null
)
```

