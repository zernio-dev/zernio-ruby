# Zernio::GetAdTree202Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **campaigns** | [**Array&lt;AdTreeCampaign&gt;**](AdTreeCampaign.md) |  | [optional] |
| **pagination** | [**Pagination**](Pagination.md) |  | [optional] |
| **synced_at** | **Time** | When the most recently synced ad on this page was last read from the platform, or a later metrics refresh of an ad account on the page. UTC ending in Z, such as 2026-12-05T03:05:00.000Z. Other ads on the page can have older reads. Null before the first sync. | [optional] |
| **previous_range** | [**AdTreeResponsePreviousRange**](AdTreeResponsePreviousRange.md) |  | [optional] |
| **result_metrics** | [**Array&lt;CampaignResultMetric&gt;**](CampaignResultMetric.md) | Only with &#x60;results&#x3D;true&#x60;. Your metrics and formulas, to label each campaign&#39;s &#x60;results&#x60;. | [optional] |
| **backfill_pending** | **Boolean** | Always true on this response. Part of the requested range is still being backfilled; retry until the request returns 200. |  |
| **depth** | **String** | The &#x60;depth&#x60; this answer was built at (the request&#39;s, or &#x60;ad&#x60; by default). At &#x60;campaign&#x60; every &#x60;adSets[]&#x60; is empty and at &#x60;adset&#x60; every &#x60;ads[]&#x60; is empty, while the counts still count them. | [optional] |
| **depth_note** | **String** | Only when &#x60;depth&#x60; cut a level: what was left out and the &#x60;depth&#x60; that returns it, for example &#x60;adSets omitted at depth&#x3D;campaign; pass depth&#x3D;adset for ad sets or depth&#x3D;ad for ad sets and ads.&#x60; | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetAdTree202Response.new(
  campaigns: null,
  pagination: null,
  synced_at: null,
  previous_range: null,
  result_metrics: null,
  backfill_pending: null,
  depth: null,
  depth_note: null
)
```

