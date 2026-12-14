# Zernio::GetTikTokCreatorInfo200ResponseCreator

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **nickname** | **String** | Creator display name | [optional] |
| **avatar_url** | **String** | Creator avatar URL | [optional] |
| **is_verified** | **Boolean** | Whether the creator is verified | [optional] |
| **can_post_more** | **Boolean** | False while a recorded restriction blocks publishing now: the last 3 publishes failed with the same account-level error (such as a ban) and the latest was under 24 hours ago. When TikTok itself says the creator cannot post more, the request fails with rate_limited instead. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetTikTokCreatorInfo200ResponseCreator.new(
  nickname: null,
  avatar_url: null,
  is_verified: null,
  can_post_more: null
)
```

