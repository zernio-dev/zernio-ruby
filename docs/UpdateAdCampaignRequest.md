# Zernio::UpdateAdCampaignRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **stage** | **Boolean** | Send true to stage this change instead of applying it. Nothing is written to the ad network; the response is &#x60;202&#x60; with the staged change and its diff. Apply it with POST /v1/ads/changes/{changeId}/confirm. Meta, Google, TikTok, X, Snapchat, Reddit, LinkedIn, Pinterest and Microsoft; cannot be combined with &#x60;validateOnly&#x60; or &#x60;dryRun&#x60;. | [optional] |
| **platform** | **String** | Required: platform campaign IDs are not globally unique. |  |
| **account_id** | **String** | **Meta only.** Zernio SocialAccount id owning the ad account. Needed only for an EMPTY campaign (zero ads); ignored otherwise. | [optional] |
| **bid_strategy** | [**BidStrategy**](BidStrategy.md) | **Meta, Google and AppLovin.**  - Meta: the campaign default that ad sets inherit unless they override it. - Google: the campaign&#39;s own bidding strategy. LOWEST_COST_WITHOUT_CAP &#x3D; Maximize Conversions, COST_CAP + bidAmount &#x3D; Target CPA, LOWEST_COST_WITH_MIN_ROAS + roasAverageFloor &#x3D; Target ROAS, and without roasAverageFloor Maximize Conversion Value with no target ROAS (400 on Demand Gen), LOWEST_COST_WITH_BID_CAP + bidAmount &#x3D; Maximize Clicks with a CPC ceiling, and without bidAmount Maximize Clicks with no ceiling. - Google: portfolioBidStrategyId attaches a portfolio strategy instead. - AppLovin: sets the campaign goal value; the goal type itself cannot change. COST_CAP + bidAmount for a CPI, CPE or CPP goal, LOWEST_COST_WITH_MIN_ROAS + roasAverageFloor for a ROAS goal. - AppLovin app limits, checked before AppLovin is called: CPI below 200, CPE and CPP below 500, AD_ROAS at least 0.1, CHK_ROAS at least 0.01, BLD_ROAS at least 0.05. - AppLovin: a goal set per country, or the other goal family, is a 422.  | [optional] |
| **bid_amount** | **Float** | **Google and AppLovin.** Whole currency units (USD: 12 &#x3D; $12.00). Google: CPA target for COST_CAP (required), optional max CPC ceiling for LOWEST_COST_WITH_BID_CAP (omit it for Maximize Clicks with no ceiling). AppLovin: the CPI, CPE or CPP goal value, with COST_CAP. | [optional] |
| **roas_average_floor** | **Float** | **Google and AppLovin.** Decimal ROAS multiplier (2.0 &#x3D; 2.0x). Google: the target ROAS for LOWEST_COST_WITH_MIN_ROAS (omit it for Maximize Conversion Value with no target ROAS). AppLovin: the ROAS goal value, required for LOWEST_COST_WITH_MIN_ROAS. | [optional] |
| **portfolio_bid_strategy_id** | **String** | **Google only.** Attach an existing portfolio bid strategy (numeric id from GET /v1/ads/bid-strategies) instead of setting bidStrategy. Exclusive with bidStrategy. | [optional] |
| **allow_shared_budget_update** | **Boolean** | Google only. Explicitly allow changing a shared campaign budget (flagged as shared by Google, or used by more than one campaign), affecting every campaign that uses it. Does not bypass an unknown sharing state. Also required to move a campaign onto a shared budget with sharedBudgetId. | [optional][default to false] |
| **target_impression_share** | [**GoogleTargetImpressionShare**](GoogleTargetImpressionShare.md) | Google Search only. Target impression share bidding. Exclusive with bidStrategy, portfolioBidStrategyId and manualCpc; bidAmount is refused alongside it (the ceiling is maxCpc). | [optional] |
| **manual_cpc** | [**GoogleManualCpc**](GoogleManualCpc.md) |  | [optional] |
| **network_settings** | [**GoogleNetworkSettings**](GoogleNetworkSettings.md) |  | [optional] |
| **tracking_url_template** | **String** | **Google only.** campaign.tracking_url_template; an empty string clears it. | [optional] |
| **final_url_suffix** | **String** | **Google only.** campaign.final_url_suffix; an empty string clears it. | [optional] |
| **shared_budget_id** | **String** | **Google only.** Move the campaign onto this shared budget (id from GET /v1/ads/shared-budgets), or null to move it back onto a budget of its own sized by &#x60;budget&#x60;. | [optional] |
| **budget** | [**UpdateAdCampaignRequestBudget**](UpdateAdCampaignRequestBudget.md) |  | [optional] |
| **name** | **String** | Rename the campaign. Every network except Microsoft and OpenAI (501 there). | [optional] |
| **platform_specific_data** | [**UpdateAdCampaignRequestPlatformSpecificData**](UpdateAdCampaignRequestPlatformSpecificData.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateAdCampaignRequest.new(
  stage: null,
  platform: null,
  account_id: null,
  bid_strategy: null,
  bid_amount: null,
  roas_average_floor: null,
  portfolio_bid_strategy_id: null,
  allow_shared_budget_update: null,
  target_impression_share: null,
  manual_cpc: null,
  network_settings: null,
  tracking_url_template: null,
  final_url_suffix: null,
  shared_budget_id: null,
  budget: null,
  name: null,
  platform_specific_data: null
)
```

