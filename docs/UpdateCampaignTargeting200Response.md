# Zernio::UpdateCampaignTargeting200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **campaign_id** | **String** |  | [optional] |
| **ad_group_id** | **String** | Demand Gen only: the ad group that received the locations and languages. | [optional] |
| **updated** | **Array&lt;String&gt;** | Which targeting fields were applied. | [optional] |
| **audience_include** | **Array&lt;String&gt;** | User list ids the campaign includes, read back from Google after the edit. | [optional] |
| **audience_exclude** | **Array&lt;String&gt;** | User list ids the campaign excludes, read back from Google after the edit. | [optional] |
| **audience_mode** | **String** | The audience mode read back from Google after the edit. | [optional] |
| **location_targeting_type** | **String** | The value read back from Google after the edit. | [optional] |
| **devices** | [**Array&lt;UpdateCampaignTargeting200ResponseDevicesInner&gt;**](UpdateCampaignTargeting200ResponseDevicesInner.md) |  | [optional] |
| **locations** | [**Array&lt;UpdateCampaignTargeting200ResponseLocationsInner&gt;**](UpdateCampaignTargeting200ResponseLocationsInner.md) |  | [optional] |
| **excluded_locations** | [**Array&lt;UpdateCampaignTargeting200ResponseExcludedLocationsInner&gt;**](UpdateCampaignTargeting200ResponseExcludedLocationsInner.md) | The negative (excluded) location criteria read back after the edit, same item shape as &#x60;locations&#x60;. | [optional] |
| **languages** | [**Array&lt;UpdateCampaignTargeting200ResponseLanguagesInner&gt;**](UpdateCampaignTargeting200ResponseLanguagesInner.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateCampaignTargeting200Response.new(
  campaign_id: null,
  ad_group_id: null,
  updated: null,
  audience_include: null,
  audience_exclude: null,
  audience_mode: null,
  location_targeting_type: null,
  devices: null,
  locations: null,
  excluded_locations: null,
  languages: null
)
```

