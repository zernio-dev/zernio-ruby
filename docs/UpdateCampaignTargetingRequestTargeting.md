# Zernio::UpdateCampaignTargetingRequestTargeting

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **devices** | [**Array&lt;UpdateCampaignTargetingRequestTargetingDevicesInner&gt;**](UpdateCampaignTargetingRequestTargetingDevicesInner.md) | Devices to include. Devices not listed become excluded (negative) criteria, same contract as the existing devices-only edit. | [optional] |
| **locations** | [**UpdateCampaignTargetingRequestTargetingLocations**](UpdateCampaignTargetingRequestTargetingLocations.md) |  | [optional] |
| **languages** | **Array&lt;String&gt;** | Google&#39;s language codes (ISO 639-1, plus variants such as &#x60;zh_CN&#x60;), e.g. [\&quot;en\&quot;, \&quot;de\&quot;]. | [optional] |
| **excluded_locations** | [**UpdateCampaignTargetingRequestTargetingExcludedLocations**](UpdateCampaignTargetingRequestTargetingExcludedLocations.md) |  | [optional] |
| **location_targeting_type** | [**GoogleLocationTargetingType**](GoogleLocationTargetingType.md) |  | [optional] |
| **audience_include** | **Array&lt;String&gt;** | Google Ads user list ids the campaign includes. Replaces the included set; [] or null clears it. | [optional] |
| **audience_exclude** | **Array&lt;String&gt;** | Google Ads user list ids the campaign excludes. Replaces the excluded set; [] or null clears it. | [optional] |
| **audience_mode** | **String** | How every included list on the campaign acts: observation (bid only) or targeting (restricts the campaign to its lists). Left out with included lists: the campaign keeps its mode, or gets observation when it has none. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateCampaignTargetingRequestTargeting.new(
  devices: null,
  locations: null,
  languages: null,
  excluded_locations: null,
  location_targeting_type: null,
  audience_include: null,
  audience_exclude: null,
  audience_mode: null
)
```

