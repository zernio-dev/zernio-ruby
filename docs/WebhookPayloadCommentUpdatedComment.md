# Zernio::WebhookPayloadCommentUpdatedComment

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Platform comment ID |  |
| **post_id** | **String** | Internal post ID (null for posts not published through Zernio) |  |
| **platform_post_id** | **String** | Platform&#39;s post ID |  |
| **platform** | **String** | &#x60;facebook&#x60; or &#x60;tiktok&#x60;. |  |
| **text** | **String** | Comment text. After an edit it is the new text. A hide or unhide event can carry no text, and then it is empty. |  |
| **author** | [**WebhookPayloadCommentUpdatedCommentAuthor**](WebhookPayloadCommentUpdatedCommentAuthor.md) |  |  |
| **created_at** | **Time** | Absent when the platform&#39;s event carries no creation time. | [optional] |
| **is_reply** | **Boolean** | Absent when the platform&#39;s event does not say. | [optional] |
| **parent_comment_id** | **String** |  |  |
| **change** | **String** | &#x60;edited&#x60; on Facebook only: TikTok comments cannot be edited. |  |
| **is_hidden** | **Boolean** | Whether the comment is hidden after this change. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::WebhookPayloadCommentUpdatedComment.new(
  id: null,
  post_id: null,
  platform_post_id: null,
  platform: null,
  text: null,
  author: null,
  created_at: null,
  is_reply: null,
  parent_comment_id: null,
  change: null,
  is_hidden: null
)
```

