# Zernio::GetCampaignManagerStandardReport200ResponseDataInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **date** | **Date** |  | [optional] |
| **campaign_id** | **String** |  | [optional] |
| **campaign_name** | **String** |  | [optional] |
| **impressions** | **Float** |  | [optional] |
| **clicks** | **Float** |  | [optional] |
| **media_cost** | **Float** | In the advertiser&#39;s currency. | [optional] |
| **total_conversions** | **Float** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetCampaignManagerStandardReport200ResponseDataInner.new(
  date: null,
  campaign_id: 24680135,
  campaign_name: Black Friday EU,
  impressions: 12000,
  clicks: 340,
  media_cost: 812.5,
  total_conversions: 17
)
```

