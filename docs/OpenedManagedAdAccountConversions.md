# Zernio::OpenedManagedAdAccountConversions

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **state** | **String** |  | [optional] |
| **automatic** | **Boolean** |  | [optional] |
| **destinations** | [**Array&lt;OpenedManagedAdAccountConversionsDestinationsInner&gt;**](OpenedManagedAdAccountConversionsDestinationsInner.md) |  | [optional] |
| **pixel_id** | **String** | Meta only: the Pixel created or reused for this account on open. Matches destinations[0].destinationId when connected; also returned with needs_tag while CAPI forwarding waits for an active, tag-confirmed site. | [optional] |
| **missed_events** | [**Array&lt;OpenedManagedAdAccountConversionsMissedEventsInner&gt;**](OpenedManagedAdAccountConversionsMissedEventsInner.md) | With &#x60;connected&#x60;: events the network refused while the others connected. Set them up from Conversions. | [optional] |
| **reason** | **String** | With &#x60;not_connected&#x60;: why. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::OpenedManagedAdAccountConversions.new(
  state: null,
  automatic: null,
  destinations: null,
  pixel_id: null,
  missed_events: null,
  reason: null
)
```

