# Zernio::GetAdSetTargeting200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ad_set_id** | **String** |  | [optional] |
| **targeting** | [**TargetingSpec**](TargetingSpec.md) | Only the keys the ad group sets. &#x60;regions&#x60;, &#x60;metros&#x60;, &#x60;cities&#x60; and &#x60;zips&#x60; entries carry &#x60;{ key, name }&#x60;; &#x60;interests&#x60; carry &#x60;{ id, name }&#x60;. | [optional] |
| **start_date** | **String** | The ad group&#39;s start_time, null when it has none. | [optional] |
| **end_date** | **String** | The ad group&#39;s end_time, null when it runs continuously. | [optional] |
| **unmapped_targeting** | [**GetAdSetTargeting200ResponseUnmappedTargeting**](GetAdSetTargeting200ResponseUnmappedTargeting.md) |  | [optional] |
| **creatives** | [**Array&lt;GetAdSetTargeting200ResponseCreativesInner&gt;**](GetAdSetTargeting200ResponseCreativesInner.md) | LinkedIn only. The ad set&#39;s ads, read live. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetAdSetTargeting200Response.new(
  ad_set_id: null,
  targeting: null,
  start_date: null,
  end_date: null,
  unmapped_targeting: null,
  creatives: null
)
```

