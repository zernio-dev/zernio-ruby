# Zernio::CommentAutomationDefinitionTrigger

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | &#x60;comment.keyword&#x60; for a comment on a post or reel. The &#x60;comment.received&#x60; event starts an event automation, not comment to DM. |  |
| **profile_id** | **String** |  |  |
| **account_id** | **String** | The account it answers on, on the profile. It cannot change once saved. |  |
| **platform_post_id** | **String** | The platform post or story it answers, or the Meta ad id when targetType is ad. With platformPostId and postId both null, it answers every one on the account. Null with a postId: it answers nothing until that post publishes. One active automation per post. | [optional] |
| **target_type** | **String** | ad: platformPostId is a Meta ad id, an ad of the profile ad accounts running on this account, and a comment on any post of that ad answers: its placement and dynamic creative variants, its story and its Instagram media. comment.keyword on Instagram and Facebook only. | [optional][default to &#39;post&#39;] |
| **post_id** | **String** | A Zernio post. A scheduled one is answered once it publishes. | [optional] |
| **post_title** | **String** |  | [optional] |
| **filter** | [**CommentAutomationFilter**](CommentAutomationFilter.md) |  |  |
| **entry** | **Array&lt;String&gt;** | The nodes a run starts at. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CommentAutomationDefinitionTrigger.new(
  type: null,
  profile_id: null,
  account_id: null,
  platform_post_id: null,
  target_type: null,
  post_id: null,
  post_title: null,
  filter: null,
  entry: null
)
```

