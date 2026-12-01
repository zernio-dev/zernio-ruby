# Zernio::WebhookPayloadMessageSentMetadataStoryReply

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **story_id** | **String** | The Instagram story ID the reply answers. |  |
| **story_url** | **String** | Meta CDN URL for the story media. Expires about 24 hours after the story posted. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::WebhookPayloadMessageSentMetadataStoryReply.new(
  story_id: null,
  story_url: null
)
```

