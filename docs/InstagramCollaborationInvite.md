# Zernio::InstagramCollaborationInvite

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **media_id** | **String** | Instagram media ID of the post the account is invited to. Pass it to accept or decline. |  |
| **media_owner_username** | **String** | Instagram handle of the account that sent the invite. |  |
| **caption** | **String** | Caption of the post. |  |
| **media_url** | **String** | URL of the media. Meta omits it for some videos, for example with copyrighted audio. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::InstagramCollaborationInvite.new(
  media_id: 18063237463112345,
  media_owner_username: null,
  caption: null,
  media_url: null
)
```

