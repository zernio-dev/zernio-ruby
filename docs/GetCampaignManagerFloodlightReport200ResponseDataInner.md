# Zernio::GetCampaignManagerFloodlightReport200ResponseDataInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **date** | **Date** |  | [optional] |
| **activity_id** | **String** |  | [optional] |
| **activity_name** | **String** |  | [optional] |
| **total_conversions** | **Float** |  | [optional] |
| **click_through_conversions** | **Float** |  | [optional] |
| **view_through_conversions** | **Float** |  | [optional] |
| **revenue** | **Float** | Total Floodlight revenue, in the advertiser&#39;s currency. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetCampaignManagerFloodlightReport200ResponseDataInner.new(
  date: null,
  activity_id: 8101234,
  activity_name: Purchase,
  total_conversions: 12,
  click_through_conversions: 9,
  view_through_conversions: 3,
  revenue: 1450.9
)
```

