# Zernio::GetEventsOverviewDaily200ResponseDuplicatesRemoved

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **repeats_not_sent** | **Integer** | Repeats of an event a destination had already accepted, which Zernio did not send again (once per event and destination). | [optional] |
| **pixel_copies_merged** | **Integer** | Website conversions Zernio sent to a platform whose browser pixel also fired with the same event id, so the platform kept one (once per event and platform). | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetEventsOverviewDaily200ResponseDuplicatesRemoved.new(
  repeats_not_sent: null,
  pixel_copies_merged: null
)
```

