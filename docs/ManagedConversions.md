# Zernio::ManagedConversions

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **state** | **String** |  |  |
| **automatic** | **Boolean** | With &#x60;connected&#x60;: true only in the answer of the call that just connected it (when the account opened, or &#x60;POST .../conversions&#x60;). Later reads, &#x60;GET /v1/ads/budget&#x60; included, give false. | [optional] |
| **destinations** | [**Array&lt;ManagedConversionsDestinationsInner&gt;**](ManagedConversionsDestinationsInner.md) | With &#x60;connected&#x60;: the conversion destinations sending to the account. | [optional] |
| **missed_events** | [**Array&lt;ManagedConversionsMissedEventsInner&gt;**](ManagedConversionsMissedEventsInner.md) | With &#x60;connected&#x60;, only right after connecting: events the network refused while the others connected. Set them up from Conversions. | [optional] |
| **reason** | **String** | With &#x60;not_connected&#x60;: why. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ManagedConversions.new(
  state: null,
  automatic: null,
  destinations: null,
  missed_events: null,
  reason: null
)
```

