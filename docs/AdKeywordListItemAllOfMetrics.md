# Zernio::AdKeywordListItemAllOfMetrics

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **revenue** | **Float** | Apple Ads bidding keywords only: the revenue RevenueCat attributes to the keyword over the same window, in the account currency; null without a RevenueCat row. | [optional] |
| **trials** | **Float** | Apple Ads bidding keywords only: new trials RevenueCat attributes to the keyword over the same window; null without a RevenueCat row. | [optional] |
| **paid_subscriptions** | **Float** | Apple Ads bidding keywords only: new paid subscriptions (trial conversions, direct subscriptions and intro offers) RevenueCat attributes to the keyword over the same window; null without a RevenueCat row. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::AdKeywordListItemAllOfMetrics.new(
  revenue: null,
  trials: null,
  paid_subscriptions: null
)
```

