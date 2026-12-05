# Zernio::ConsentDrop

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **event_index** | **Integer** | Position of the event in the request&#39;s &#x60;events&#x60; array, counted from 0, also when repeats or events this destination does not take were left out. | [optional] |
| **event_id** | **String** |  | [optional] |
| **reason** | **String** | - &#x60;consent_denied&#x60;: a signal the platform needs is &#x60;DENIED&#x60;. - &#x60;consent_missing&#x60;: the visitor is in the EEA, UK or CH and the signal was never given. - &#x60;click_expired&#x60; (Google): the ad click is older than the conversion action&#39;s click-through window. - &#x60;braid_one_per_click&#x60; (Google): a gbraid or wbraid was the only click id, and the action counts one conversion per click, which takes neither.  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ConsentDrop.new(
  event_index: null,
  event_id: null,
  reason: null
)
```

