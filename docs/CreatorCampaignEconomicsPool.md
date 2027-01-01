# Zernio::CreatorCampaignEconomicsPool

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **count_pin_impressions** | **Boolean** | Count image and carousel pin impressions at the video view rate. Applies to view CPM, post bonuses and pool shares. Defaults to false. | [optional] |
| **type** | **String** |  |  |
| **budget_cents** | **Integer** |  |  |
| **min_views_to_qualify** | **Integer** |  |  |
| **organic_views_only** | **Boolean** | Count only organic views: views from ads the creator ran do not earn. Every campaign platform must be YouTube or X, which report ad views per post, or the request answers 400. A post earns nothing until its ad views were first read. | [optional][default to false] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreatorCampaignEconomicsPool.new(
  count_pin_impressions: null,
  type: null,
  budget_cents: null,
  min_views_to_qualify: null,
  organic_views_only: null
)
```

