# Zernio::GetContentFormatBreakdown200ResponseFormatsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **media_type** | **String** |  |  |
| **post_count** | **Integer** | Posts of this format published in the range. |  |
| **total_impressions** | **Integer** |  |  |
| **total_reach** | **Integer** |  |  |
| **total_views** | **Integer** |  |  |
| **total_likes** | **Integer** |  |  |
| **total_comments** | **Integer** |  |  |
| **total_shares** | **Integer** |  |  |
| **total_saves** | **Integer** |  |  |
| **avg_engagement_rate** | **Float** | Engagement rate of the format&#39;s posts as a percentage: 7.52 means 7.52%. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetContentFormatBreakdown200ResponseFormatsInner.new(
  media_type: null,
  post_count: null,
  total_impressions: null,
  total_reach: null,
  total_views: null,
  total_likes: null,
  total_comments: null,
  total_shares: null,
  total_saves: null,
  avg_engagement_rate: null
)
```

