# Zernio::CreatorCampaignViewBonuses

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **tiers** | [**Array&lt;CreatorCampaignViewBonusesTiersInner&gt;**](CreatorCampaignViewBonusesTiersInner.md) | From fewest to most views, each tier above the last. |  |
| **max_cents_per_post** | **Integer** | The most all tiers together pay one post. The tier that would pass it pays only up to it. Unset means the sum of the tiers. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreatorCampaignViewBonuses.new(
  tiers: null,
  max_cents_per_post: null
)
```

