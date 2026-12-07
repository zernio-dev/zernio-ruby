# Zernio::AnalyticsShareCard

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **subject** | [**AnalyticsShareCardSubject**](AnalyticsShareCardSubject.md) |  |  |
| **period** | [**AnalyticsShareCardPeriod**](AnalyticsShareCardPeriod.md) |  |  |
| **exposure** | [**AnalyticsShareCardExposure**](AnalyticsShareCardExposure.md) |  |  |
| **followers** | [**AnalyticsShareCardFollowers**](AnalyticsShareCardFollowers.md) |  |  |
| **engagement_rate** | **Float** | Percent: 7.52 means 7.52%. |  |
| **interactions** | [**AnalyticsShareCardInteractions**](AnalyticsShareCardInteractions.md) |  |  |
| **posts_published** | **Integer** |  |  |
| **top_post** | [**AnalyticsShareCardTopPost**](AnalyticsShareCardTopPost.md) |  |  |
| **data_as_of** | **Time** | The time of the newest data the card reads. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::AnalyticsShareCard.new(
  subject: null,
  period: null,
  exposure: null,
  followers: null,
  engagement_rate: null,
  interactions: null,
  posts_published: null,
  top_post: null,
  data_as_of: null
)
```

