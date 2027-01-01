# Zernio::CreatorCampaignEconomicsCpm

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **count_pin_impressions** | **Boolean** | Count image and carousel pin impressions at the video view rate. Applies to view CPM, post bonuses and pool shares. Defaults to false. | [optional] |
| **type** | **String** |  |  |
| **metric** | **String** | What the rate pays on. &#x60;engagements&#x60; counts the &#x60;engagementTypes&#x60; as each platform reports them, and &#x60;minViewsToEarn&#x60; then applies to engagements. Fixed once the campaign leaves draft. | [optional][default to &#39;views&#39;] |
| **engagement_types** | **Array&lt;String&gt;** | With &#x60;metric: engagements&#x60;, the engagements that count. Missing means all four, and sending it on a views campaign answers 400. YouTube reports likes and comments only, Facebook and Threads have no saves, and Pinterest reports saves only. | [optional] |
| **organic_views_only** | **Boolean** | Count only organic views: views from ads the creator ran do not earn. Every campaign platform must be YouTube or X, which report ad views per post, or the request answers 400. A post earns nothing until its ad views were first read. | [optional][default to false] |
| **rate_per1k_cents** | **Integer** |  |  |
| **min_views_to_earn** | **Integer** | The count a post must reach before it earns, in the campaign metric (views or engagements). |  |
| **max_payout_per_clip_cents** | **Integer** |  | [optional] |
| **budget_cents** | **Integer** |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreatorCampaignEconomicsCpm.new(
  count_pin_impressions: null,
  type: null,
  metric: null,
  engagement_types: null,
  organic_views_only: null,
  rate_per1k_cents: null,
  min_views_to_earn: null,
  max_payout_per_clip_cents: null,
  budget_cents: null
)
```

