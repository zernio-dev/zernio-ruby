# Zernio::CampaignManagerReportMeta

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  | [optional] |
| **cm_profile_id** | **String** | The CM360 user profile the report runs as. | [optional] |
| **kind** | **String** |  | [optional] |
| **advertiser_id** | **String** | Standard reports only. | [optional] |
| **floodlight_configuration_id** | **String** | Floodlight reports only. | [optional] |
| **from_date** | **Date** |  | [optional] |
| **to_date** | **Date** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CampaignManagerReportMeta.new(
  account_id: null,
  cm_profile_id: null,
  kind: null,
  advertiser_id: null,
  floodlight_configuration_id: null,
  from_date: null,
  to_date: null
)
```

