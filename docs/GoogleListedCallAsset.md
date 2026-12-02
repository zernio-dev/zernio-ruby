# Zernio::GoogleListedCallAsset

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **country_code** | **String** |  | [optional] |
| **phone_number** | **String** |  | [optional] |
| **conversion_reporting_state** | **String** | Empty when Google returned no setting. | [optional] |
| **conversion_action** | **String** | Empty unless the asset uses its own conversion action. | [optional] |
| **ad_schedule** | [**Array&lt;GoogleCallAssetScheduleWindow&gt;**](GoogleCallAssetScheduleWindow.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GoogleListedCallAsset.new(
  country_code: null,
  phone_number: null,
  conversion_reporting_state: null,
  conversion_action: null,
  ad_schedule: null
)
```

