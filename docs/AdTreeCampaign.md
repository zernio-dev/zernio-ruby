# Zernio::AdTreeCampaign

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **results** | **Hash&lt;String, Float&gt;** | Only with &#x60;results&#x3D;true&#x60;. The values you sent for this campaign over the range, plus each formula they allow, by metric key. A metric with no value is absent. | [optional] |
| **result_states** | **Hash&lt;String, String&gt;** | Only with &#x60;results&#x3D;true&#x60;, on a Google campaign. Why a formula that reads Google Ads per-conversion-action values has no value in &#x60;results&#x60;, by metric key:  - &#x60;loading&#x60;: those values are still syncing for the range. They usually land within minutes of saving the formula. - &#x60;before_history&#x60;: the range starts more than 90 days ago, and those values are not stored for it.  | [optional] |
| **platform_campaign_id** | **String** |  | [optional] |
| **platform** | **String** |  | [optional] |
| **campaign_name** | **String** |  | [optional] |
| **created_time** | **Time** | Earliest &#x60;platformCreatedAt&#x60; across every ad in the campaign (platform ad creation time; falls back to &#x60;createdAt&#x60;, Zernio&#39;s sync time, for ads synced before that field existed).  Not the platform campaign&#39;s own creation time (Meta&#39;s &#x60;Campaign.created_time&#x60; etc. is not synced). A campaign created empty and populated later shows its first ad&#39;s time, not the campaign&#39;s.  Usable for sorting \&quot;most recently created\&quot; without the numeric-campaign-id heuristic. Same source as &#x60;AdTreeAdSet.createdTime&#x60; and &#x60;Ad.platformCreatedAt&#x60;; mirrors &#x60;AdCampaign.earliestAd&#x60;.  | [optional] |
| **status** | [**AdStatus**](AdStatus.md) | Delivery status derived from child ad statuses. Reads &#x60;paused&#x60; when the campaign is switched off on the platform (&#x60;platformCampaignStatus&#x60;), even while its ads still report their own switch as on. Distinct from &#x60;reviewStatus&#x60;, which reflects the platform-side review state. | [optional] |
| **schedule** | [**AdTreeCampaignSchedule**](AdTreeCampaignSchedule.md) |  | [optional] |
| **review_status** | [**AdReviewStatus**](AdReviewStatus.md) |  | [optional] |
| **platform_campaign_status** | **String** | Raw platform-level campaign status (Meta &#x60;effective_status&#x60;: ACTIVE, PAUSED, DELETED, ARCHIVED, IN_PROCESS, WITH_ISSUES; ChatGPT (OpenAI): the campaign&#39;s own switch, active / paused / archived, independent of the delivery &#x60;status&#x60;; TikTok: the campaign&#39;s own switch &#x60;operation_status&#x60;, ENABLE / DISABLE; Reddit: the campaign&#39;s &#x60;configured_status&#x60;, ACTIVE / PAUSED / ARCHIVED). Distinct from per-ad &#x60;platformStatus&#x60;. | [optional] |
| **campaign_issues_info** | **Array&lt;Object&gt;** | Platform-reported campaign issues (Meta &#x60;issues_info[]&#x60;). Populated only when the platform has delivery issues to report; contains the specific error codes and messages. | [optional] |
| **ad_count** | **Integer** | Total ads across all ad sets | [optional] |
| **ad_set_count** | **Integer** |  | [optional] |
| **budget** | [**AdTreeCampaignBudget**](AdTreeCampaignBudget.md) |  | [optional] |
| **campaign_budget** | [**AdTreeCampaignCampaignBudget**](AdTreeCampaignCampaignBudget.md) |  | [optional] |
| **budget_level** | **String** | Canonical CBO/ABO indicator. &#x60;campaign&#x60; &#x3D; CBO (Advantage Campaign Budget, budget lives on the campaign). &#x60;adset&#x60; &#x3D; ABO (budget lives on each ad set). Route budget updates to the matching Meta entity. | [optional] |
| **is_budget_schedule_enabled** | **Boolean** | Meta-only. Mirrors Campaign.is_budget_schedule_enabled: true when the campaign uses budget scheduling (time-based budget changes). Independent of CBO/ABO. | [optional][default to false] |
| **currency** | **String** | ISO 4217 currency code (e.g. USD, EUR, CLP, JPY) for all budget amounts in this campaign node. Budgets are NOT normalized to USD. | [optional] |
| **metrics** | [**AdMetrics**](AdMetrics.md) |  | [optional] |
| **previous_metrics** | [**AdMetrics**](AdMetrics.md) | Only with &#x60;compare&#x3D;previous&#x60;. The same metrics over &#x60;previousRange&#x60;. | [optional] |
| **platform_ad_account_id** | **String** |  | [optional] |
| **platform_ad_account_name** | **String** | Human-readable advertiser/account name from the platform. Refreshed on every sync. | [optional] |
| **account_id** | **String** |  | [optional] |
| **profile_id** | **String** | Profile the row belongs to: the profile of its owning connection (&#x60;accountId&#x60;); when that connection no longer exists, the requested profile (&#x60;profileId&#x60; filter) that reaches the row ad account, else the profile of the oldest connection of the row owner that reaches it. | [optional] |
| **is_smart_plus** | **Boolean** | TikTok only. true when the campaign is an Upgraded Smart+ campaign (TikTok lists it on /smart_plus/campaign/get/), false when it is not.  Set by ads sync, so the key is absent on other platforms and on TikTok campaigns not synced since this field shipped.  On Smart+ objects Zernio can pause, resume, rename, delete and change the budget of the campaign and ad set, and pause, resume or rename an ad.  The ad set&#39;s targeting and bid amount and the ad&#39;s text and video can change too. Other edits answer 422 and belong in TikTok Ads Manager. | [optional] |
| **advertising_channel_type** | **String** | Google-only. Raw campaign.advertising_channel_type (SEARCH, PERFORMANCE_MAX, LOCAL_SERVICES, VIDEO, DEMAND_GEN, DISPLAY, SHOPPING, ...). Serving surface, distinct from platformObjective (advertiser intent). Null/absent for non-Google platforms. | [optional] |
| **platform_objective** | **String** | Raw Meta campaign objective (e.g. OUTCOME_SALES, OUTCOME_LEADS, OUTCOME_TRAFFIC) | [optional] |
| **optimization_goal** | [**AdTreeCampaignOptimizationGoal**](AdTreeCampaignOptimizationGoal.md) |  | [optional] |
| **bid_strategy** | [**BidStrategy**](BidStrategy.md) |  | [optional] |
| **bid_amount** | **Float** | Representative bid for the campaign, bubbled up from the top-spending ad set (whole currency units). Meta: populated when the ad-set bidStrategy is LOWEST_COST_WITH_BID_CAP or COST_CAP. LinkedIn: the campaign unitCost, which has no bidStrategy gate and where 0 is a real, delivery-stopping value rather than unset. | [optional] |
| **roas_average_floor** | **Float** | Representative ROAS floor for the campaign, bubbled up from the top-spending ad set. Decimal multiplier (2.0 &#x3D; 2.0x). | [optional] |
| **promoted_object** | [**AdTreeCampaignPromotedObject**](AdTreeCampaignPromotedObject.md) |  | [optional] |
| **special_ad_categories** | **Array&lt;String&gt;** | Meta only: the special ad categories the campaign declares, e.g. [\&quot;HOUSING\&quot;], as the sync last read them from Meta (for campaigns created anywhere), or from the ad that created it before the first sync. Absent when none is declared. | [optional] |
| **ad_sets** | [**Array&lt;AdTreeAdSet&gt;**](AdTreeAdSet.md) |  | [optional] |
| **daily** | [**Array&lt;AdDailyMetrics&gt;**](AdDailyMetrics.md) | Per-day metric series for this campaign. Present only when &#x60;GET /v1/ads/tree&#x60; is called with &#x60;timeIncrement&#x3D;1&#x60; (any &#x60;dailyLevel&#x60;). This is the per-campaign daily trend. Summing its additive fields reproduces the campaign &#x60;metrics&#x60; total, except &#x60;reach&#x60;: on Meta the range total is de-duplicated, so daily reach does not sum to it. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::AdTreeCampaign.new(
  results: {revenue&#x3D;7800, sales&#x3D;4, cac_percent&#x3D;31.2, cost_per_sale&#x3D;608.5},
  result_states: {signup_roas&#x3D;loading},
  platform_campaign_id: null,
  platform: null,
  campaign_name: null,
  created_time: null,
  status: null,
  schedule: null,
  review_status: null,
  platform_campaign_status: null,
  campaign_issues_info: null,
  ad_count: null,
  ad_set_count: null,
  budget: null,
  campaign_budget: null,
  budget_level: null,
  is_budget_schedule_enabled: null,
  currency: null,
  metrics: null,
  previous_metrics: null,
  platform_ad_account_id: null,
  platform_ad_account_name: null,
  account_id: null,
  profile_id: null,
  is_smart_plus: null,
  advertising_channel_type: null,
  platform_objective: null,
  optimization_goal: null,
  bid_strategy: null,
  bid_amount: null,
  roas_average_floor: null,
  promoted_object: null,
  special_ad_categories: null,
  ad_sets: null,
  daily: null
)
```

