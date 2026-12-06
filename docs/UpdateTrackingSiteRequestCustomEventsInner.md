# Zernio::UpdateTrackingSiteRequestCustomEventsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The event name the site sends. |  |
| **as** | **String** | The name it is recorded as, such as &#x60;Schedule&#x60;. |  |
| **conversion** | **Boolean** | Store and forward it as a conversion. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateTrackingSiteRequestCustomEventsInner.new(
  name: null,
  as: null,
  conversion: null
)
```

