# Zernio::WebhookPayloadCommentDeletedComment

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Platform comment ID |  |
| **post_id** | **String** | Internal post ID (null for posts not published through Zernio) |  |
| **platform_post_id** | **String** | Platform&#39;s post ID |  |
| **platform** | **String** | &#x60;facebook&#x60; or &#x60;tiktok&#x60;. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::WebhookPayloadCommentDeletedComment.new(
  id: null,
  post_id: null,
  platform_post_id: null,
  platform: null
)
```

