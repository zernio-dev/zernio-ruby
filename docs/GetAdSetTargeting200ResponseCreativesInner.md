# Zernio::GetAdSetTargeting200ResponseCreativesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **platform_ad_id** | **String** | The LinkedIn creative id, accepted as {adId}. | [optional] |
| **status** | **String** | LinkedIn&#39;s intendedStatus, e.g. ACTIVE, PAUSED, DRAFT. | [optional] |
| **creative** | [**GetAdSetTargeting200ResponseCreativesInnerCreative**](GetAdSetTargeting200ResponseCreativesInnerCreative.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetAdSetTargeting200ResponseCreativesInner.new(
  platform_ad_id: null,
  status: null,
  creative: null
)
```

