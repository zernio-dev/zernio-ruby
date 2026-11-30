# Zernio::GetLinkedInPostAnalytics200ResponseAnalytics

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **impressions** | **Integer** | Times the post was shown | [optional] |
| **reach** | **Integer** | Unique members who saw the post | [optional] |
| **likes** | **Integer** | Reactions on the post | [optional] |
| **comments** | **Integer** | Comments on the post | [optional] |
| **shares** | **Integer** | Reshares of the post | [optional] |
| **saves** | **Integer** | Times the post was saved (personal accounts only; 0 for organization accounts) | [optional] |
| **sends** | **Integer** | Times the post was sent via LinkedIn messaging (personal accounts only; 0 for organization accounts) | [optional] |
| **clicks** | **Integer** | Organization accounts: all clicks on the post (LinkedIn clickCount). Personal accounts: clicks on links in the post. | [optional] |
| **profile_views** | **Integer** | Profile views that came from the post (personal accounts only; 0 for organization accounts) | [optional] |
| **follows** | **Integer** | Follows gained from the post (personal accounts only; 0 for organization accounts) | [optional] |
| **premium_cta_clicks** | **Integer** | Clicks on the author&#39;s LinkedIn Premium custom button from this post (personal accounts only; 0 for organization accounts) | [optional] |
| **views** | **Integer** | Video views (video posts only) | [optional] |
| **engagement_rate** | **Float** | Engagement rate, as a percentage rounded to 2 decimals: (likes + comments + shares + clicks + saves + sends) / impressions * 100.  Unlike PostAnalytics.engagementRate on GET /v1/analytics, this one DOES count clicks and has no fallback denominator, so it is 0 whenever impressions is 0.  For organization accounts the value is the rate LinkedIn returns, not one computed here. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetLinkedInPostAnalytics200ResponseAnalytics.new(
  impressions: null,
  reach: null,
  likes: null,
  comments: null,
  shares: null,
  saves: null,
  sends: null,
  clicks: null,
  profile_views: null,
  follows: null,
  premium_cta_clicks: null,
  views: null,
  engagement_rate: null
)
```

