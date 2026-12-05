# Zernio::GetEventsOverview200ResponsePlatformsInnerDroppedToday

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **consent_denied** | **Integer** | The visitor denied a consent signal the platform needs. | [optional] |
| **consent_missing** | **Integer** | A visitor in the EEA, UK or CH with no consent given. | [optional] |
| **click_expired** | **Integer** | Google: the ad click is older than the conversion action&#39;s click-through window. | [optional] |
| **braid_one_per_click** | **Integer** | Google: a gbraid or wbraid was the only click id, and the action counts one conversion per click, which takes neither. | [optional] |
| **invalid** | **Integer** | Refused before sending as invalid (also counted in &#x60;failedToday&#x60;). | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetEventsOverview200ResponsePlatformsInnerDroppedToday.new(
  consent_denied: null,
  consent_missing: null,
  click_expired: null,
  braid_one_per_click: null,
  invalid: null
)
```

