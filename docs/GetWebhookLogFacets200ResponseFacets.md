# Zernio::GetWebhookLogFacets200ResponseFacets

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **Hash&lt;String, Integer&gt;** | Deliveries per outcome (&#x60;success&#x60;, &#x60;failed&#x60;). An outcome with no deliveries is absent. |  |
| **event** | **Hash&lt;String, Integer&gt;** | Deliveries per event type (e.g. &#x60;post.published&#x60;). An event with no deliveries is absent. |  |
| **latency_avg_ms** | **Integer** | Average response time of your endpoints in milliseconds, over deliveries with a recorded response time. 0 when there are none. |  |
| **latency_p95_ms** | **Integer** | 95th-percentile response time in milliseconds. 0 when there are none. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetWebhookLogFacets200ResponseFacets.new(
  status: null,
  event: null,
  latency_avg_ms: null,
  latency_p95_ms: null
)
```

