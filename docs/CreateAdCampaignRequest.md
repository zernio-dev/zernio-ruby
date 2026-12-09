# Zernio::CreateAdCampaignRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **stage** | **Boolean** | Send true to stage this create instead of sending it. Nothing is created on the ad network; the response is &#x60;202&#x60; with the staged change. Create it with POST /v1/ads/changes/{changeId}/confirm. Meta and Google only; cannot be combined with &#x60;validateOnly&#x60;. | [optional] |
| **account_id** | **String** | Zernio SocialAccount id (posting or ads variant); its platform decides where the campaign is created. |  |
| **ad_account_id** | **String** | Platform ad account id (Meta act_&lt;n&gt;, Google customer id, LinkedIn account id, ...). |  |
| **name** | **String** |  |  |
| **goal** | **String** | Mapped to the ODAX objective (same mapping as POST /v1/ads/create). |  |
| **is_skadnetwork_attribution** | **Boolean** | Meta app promotion only. Immutable campaign flag. Set true for iOS 14+ SKAdNetwork campaigns and supply promotedObject.applicationId plus promotedObject.objectStoreUrl. The campaign receives promotedObject only when this flag is true. Cannot be changed on an existing campaign. | [optional] |
| **promoted_object** | [**AdPromotedObject**](AdPromotedObject.md) |  | [optional] |
| **buying_type** | **String** | Every platform buys at auction by default, so this only needs sending on Meta, and only to choose RESERVED. &#x60;AUCTION&#x60; is accepted on every platform and changes nothing. &#x60;RESERVED&#x60; (Reach &amp; Frequency) is Meta-only and is rejected with a 400 elsewhere. SKAdNetwork app promotion requires AUCTION. | [optional] |
| **validate_only** | **Boolean** | Meta and ChatGPT (OpenAI). Runs campaign validation without creating or persisting a campaign; Idempotency-Key storage is bypassed. Returns HTTP 200 with validateOnly true and status VALIDATED.  OpenAI has no dry-run, so Zernio checks the budget, goal and conversion event itself. &#x60;true&#x60; on any other platform returns 501 &#x60;feature_not_available&#x60; (same as POST /v1/ads/create); &#x60;false&#x60; is ignored.  | [optional] |
| **special_ad_categories** | **Array&lt;String&gt;** | Meta and Reddit only (400 elsewhere). Reddit takes HOUSING, EMPLOYMENT and CREDIT, sent as &#x60;special_ad_categories: [HOUSING_EMPLOYMENT_CREDIT]&#x60;; other values return 400. | [optional] |
| **budget_amount** | **Float** | Campaign-level (CBO) budget in WHOLE currency units (USD: 50 &#x3D; $50.00), NOT cents. Meta&#39;s own Marketing API takes this same number in minor units, so it is an easy and expensive mix-up. Requires budgetType. | [optional] |
| **budget_type** | **String** |  | [optional] |
| **status** | **String** |  | [optional][default to &#39;PAUSED&#39;] |
| **start_date** | **Time** | Reddit, Amazon, AppLovin, Snapchat and Apple Ads only (400 elsewhere). Campaign start (ISO 8601); a value without an offset is read in the ad account time zone. Requires a campaign budget (&#x60;budgetAmount&#x60; + &#x60;budgetType&#x60;, 400 otherwise). AppLovin reads it in UTC and refuses a start before today. Defaults to now. | [optional] |
| **end_date** | **Time** | Reddit, Amazon, AppLovin, Snapchat and Apple Ads only (400 elsewhere). Campaign end (ISO 8601); a value without an offset is read in the ad account time zone. Requires a campaign budget (400 otherwise), and is required for &#x60;budgetType: lifetime&#x60;. On AppLovin no endDate means continuous delivery. | [optional] |
| **countries** | **Array&lt;String&gt;** | AppLovin and Apple Ads only (400 elsewhere), where the campaign carries the targeting: the countries it serves, at least one. | [optional] |
| **regions** | [**Array&lt;CreateAdCampaignRequestRegionsInner&gt;**](CreateAdCampaignRequestRegionsInner.md) | AppLovin only (400 elsewhere). US state codes (&#x60;CA&#x60; or &#x60;US-CA&#x60;), with &#x60;US&#x60; in countries. Never together with metros. | [optional] |
| **metros** | [**Array&lt;CreateAdCampaignRequestMetrosInner&gt;**](CreateAdCampaignRequestMetrosInner.md) | AppLovin only (400 elsewhere). AppLovin metro names, with &#x60;US&#x60; in countries. Never together with regions. | [optional] |
| **platform_specific_data** | [**CreateAdCampaignRequestPlatformSpecificData**](CreateAdCampaignRequestPlatformSpecificData.md) |  | [optional] |
| **location_targeting_type** | [**GoogleLocationTargetingType**](GoogleLocationTargetingType.md) | Google only (400 elsewhere). Written on the new campaign. | [optional] |
| **bid_strategy** | **String** | Campaign bid strategy.  **Meta** stores &#x60;bid_strategy&#x60; alongside the budget, so this REQUIRES &#x60;budgetAmount&#x60; + &#x60;budgetType&#x60; on the same request (400 without a campaign budget).  A campaign carrying a strategy without its &#x60;bid_amount&#x60; makes every ad set under it fail (code 100, subcode 1815857), so that state is rejected up front. To bid at ad-set level, set the strategy there instead.  **Google:**  - LOWEST_COST_WITHOUT_CAP &#x3D; Maximize Conversions - COST_CAP + bidAmount &#x3D; Target CPA - LOWEST_COST_WITH_MIN_ROAS + roasAverageFloor &#x3D; Target ROAS - LOWEST_COST_WITH_BID_CAP + bidAmount &#x3D; Maximize Clicks with a CPC ceiling - LOWEST_COST_WITH_BID_CAP without bidAmount &#x3D; Maximize Clicks with no CPC ceiling - portfolioBidStrategyId attaches a portfolio strategy instead.  | [optional] |
| **bid_amount** | **Float** | Whole currency units (USD: 5 &#x3D; $5.00). Required for LOWEST_COST_WITH_BID_CAP and COST_CAP (on Google, optional for LOWEST_COST_WITH_BID_CAP); ignored otherwise.  - Meta: validated here but NOT stored, since the campaign object only has bid_strategy. The amount takes effect once an ad set joins this campaign (existingCampaignId on POST /v1/ads/create) and supplies its own bidAmount there. - Google: stored directly on the campaign&#39;s bidding strategy. | [optional] |
| **roas_average_floor** | **Float** | Decimal ROAS multiplier (2.0 &#x3D; 2.0x). Required for LOWEST_COST_WITH_MIN_ROAS. | [optional] |
| **portfolio_bid_strategy_id** | **String** | Google only. Attach an existing portfolio bid strategy (numeric id from GET /v1/ads/bid-strategies) to the new campaign instead of a standard one. Exclusive with bidStrategy. | [optional] |
| **target_impression_share** | [**GoogleTargetImpressionShare**](GoogleTargetImpressionShare.md) | Google Search only. Target impression share bidding. Exclusive with bidStrategy, portfolioBidStrategyId and manualCpc; bidAmount is refused alongside it (the ceiling is maxCpc). | [optional] |
| **manual_cpc** | [**GoogleManualCpc**](GoogleManualCpc.md) |  | [optional] |
| **network_settings** | [**GoogleNetworkSettings**](GoogleNetworkSettings.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreateAdCampaignRequest.new(
  stage: null,
  account_id: null,
  ad_account_id: null,
  name: null,
  goal: null,
  is_skadnetwork_attribution: null,
  promoted_object: null,
  buying_type: null,
  validate_only: null,
  special_ad_categories: null,
  budget_amount: null,
  budget_type: null,
  status: null,
  start_date: null,
  end_date: null,
  countries: [&quot;US&quot;,&quot;CA&quot;],
  regions: null,
  metros: null,
  platform_specific_data: null,
  location_targeting_type: null,
  bid_strategy: null,
  bid_amount: null,
  roas_average_floor: null,
  portfolio_bid_strategy_id: null,
  target_impression_share: null,
  manual_cpc: null,
  network_settings: null
)
```

