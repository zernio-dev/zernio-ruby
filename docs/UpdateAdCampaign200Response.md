# Zernio::UpdateAdCampaign200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **updated** | **Integer** | Local Ad documents mirrored. 0 on the empty-campaign path. | [optional] |
| **name** | **String** | The new campaign name, when the request renamed it. | [optional] |
| **budget** | [**AdCampaignBudget**](AdCampaignBudget.md) |  | [optional] |
| **budget_level** | **String** |  | [optional] |
| **bid_strategy** | [**BidStrategy**](BidStrategy.md) |  | [optional] |
| **bid_amount** | **Float** |  | [optional] |
| **roas_average_floor** | **Float** |  | [optional] |
| **portfolio_bid_strategy_id** | **String** | Google only. Echoed back, but NOT mirrored onto local Ad documents (no column for it yet). | [optional] |
| **target_impression_share** | [**GoogleTargetImpressionShare**](GoogleTargetImpressionShare.md) |  | [optional] |
| **manual_cpc** | [**GoogleManualCpc**](GoogleManualCpc.md) |  | [optional] |
| **network_settings** | [**GoogleNetworkSettings**](GoogleNetworkSettings.md) |  | [optional] |
| **tracking_url_template** | **String** |  | [optional] |
| **final_url_suffix** | **String** |  | [optional] |
| **shared_budget_id** | **String** | Google only. Echoed back when the campaign moved budgets; &#x60;budget&#x60; is then the budget it now uses. | [optional] |
| **platform_specific_data** | **Object** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateAdCampaign200Response.new(
  updated: null,
  name: null,
  budget: null,
  budget_level: null,
  bid_strategy: null,
  bid_amount: null,
  roas_average_floor: null,
  portfolio_bid_strategy_id: null,
  target_impression_share: null,
  manual_cpc: null,
  network_settings: null,
  tracking_url_template: null,
  final_url_suffix: null,
  shared_budget_id: null,
  platform_specific_data: null
)
```

