# Zernio::PerPost

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** |  |  |
| **per_approved_post_cents** | **Integer** |  |  |
| **max_posts_per_participant** | **Integer** |  | [optional] |
| **max_posts_period** | **String** | What &#x60;maxPostsPerParticipant&#x60; counts over. Unset means &#x60;campaign&#x60;. | [optional] |
| **view_bonuses** | [**CreatorCampaignViewBonuses**](CreatorCampaignViewBonuses.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::PerPost.new(
  type: null,
  per_approved_post_cents: null,
  max_posts_per_participant: null,
  max_posts_period: null,
  view_bonuses: null
)
```

