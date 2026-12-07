# Zernio::ListTrackingSiteSeenEvents200ResponseEventsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The event name as the site sent it. |  |
| **hits** | **Integer** | Distinct hits in the last 7 days. |  |
| **last_seen_at** | **Time** |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ListTrackingSiteSeenEvents200ResponseEventsInner.new(
  name: null,
  hits: null,
  last_seen_at: null
)
```

