# Zernio::CreatorCampaignEconomicsPerPost

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **count_pin_impressions** | **Boolean** | Count image and carousel pin impressions at the video view rate. Applies to view CPM, post bonuses and pool shares. Defaults to false. | [optional] |
| **type** | **String** |  |  |
| **per_approved_post_cents** | **Integer** | Base pay per approved post in cents. May be 0 when &#x60;viewBonuses&#x60; is set (view-bonus-only per-post campaign). |  |
| **max_posts_per_participant** | **Integer** | The most posts per participant that earn &#x60;perApprovedPostCents&#x60;. Posts past it can still be approved: they earn no base pay, but still earn view bonuses. | [optional] |
| **max_posts_period** | **String** | What &#x60;maxPostsPerParticipant&#x60; counts over. &#x60;campaign&#x60; (the default when left out) counts every approved post of the participant.  &#x60;week&#x60; counts approved posts published in the same Monday-to-Sunday UTC week, by publish time (submission time when the platform reports none). It needs &#x60;maxPostsPerParticipant&#x60;.  | [optional] |
| **view_bonuses** | [**CreatorCampaignViewBonuses**](CreatorCampaignViewBonuses.md) |  | [optional] |
| **budget_cents** | **Integer** |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreatorCampaignEconomicsPerPost.new(
  count_pin_impressions: null,
  type: null,
  per_approved_post_cents: null,
  max_posts_per_participant: null,
  max_posts_period: null,
  view_bonuses: null,
  budget_cents: null
)
```

