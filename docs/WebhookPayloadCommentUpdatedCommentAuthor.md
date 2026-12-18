# Zernio::WebhookPayloadCommentUpdatedCommentAuthor

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Author&#39;s platform ID. Empty when the platform&#39;s event names no author. |  |
| **username** | **String** |  | [optional] |
| **name** | **String** |  | [optional] |
| **picture** | **String** |  | [optional] |
| **is_own_account** | **Boolean** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::WebhookPayloadCommentUpdatedCommentAuthor.new(
  id: null,
  username: null,
  name: null,
  picture: null,
  is_own_account: null
)
```

