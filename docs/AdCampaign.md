# Zernio::AdCampaign

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **platform_campaign_id** | **String** |  | [optional] |
| **platform** | **String** |  | [optional] |
| **campaign_name** | **String** |  | [optional] |
| **status** | [**AdStatus**](AdStatus.md) | Delivery status derived from child ad statuses. Distinct from &#x60;reviewStatus&#x60;. | [optional] |
| **review_status** | [**AdReviewStatus**](AdReviewStatus.md) |  | [optional] |
| **platform_campaign_status** | **String** | Raw platform-level campaign status (Meta &#x60;effective_status&#x60;; ChatGPT (OpenAI): the campaign&#39;s own switch, active / paused / archived; TikTok: the campaign&#39;s own switch &#x60;operation_status&#x60;, ENABLE / DISABLE; Reddit: the campaign&#39;s &#x60;configured_status&#x60;, ACTIVE / PAUSED / ARCHIVED). | [optional] |
| **status_read_at** | **Time** | Only on GET /v1/ads/campaigns with &#x60;live&#x3D;true&#x60;. When &#x60;platformCampaignStatus&#x60; was read from the platform; null when this campaign could not be read live. | [optional] |
| **native_settings** | **Hash&lt;String, Object&gt;** | TikTok only, only on GET /v1/ads/campaigns with &#x60;live&#x3D;true&#x60; and only on campaigns read live. A fixed subset of TikTok&#39;s campaign/get record, not the whole record, each field with TikTok&#39;s own value and present only when TikTok returns it:  - campaign_id, operation_status, objective_type - budget_mode (BUDGET_MODE_INFINITE means no campaign budget, so budget lives on the ad groups) - budget and budget_optimize_on  Plus advertiser_currency and advertiser_timezone from TikTok&#39;s advertiser/info. Whether the campaign is Upgraded Smart+ is &#x60;isSmartPlus&#x60;.  | [optional] |
| **config_read_at** | **Time** | Only on GET /v1/ads/campaigns with &#x60;live&#x3D;true&#x60;. When &#x60;nativeSettings&#x60; was read from the platform. Null whenever native settings were not read now. | [optional] |
| **campaign_issues_info** | **Array&lt;Object&gt;** | Platform-reported campaign issues (Meta &#x60;issues_info[]&#x60;). | [optional] |
| **ad_count** | **Integer** |  | [optional] |
| **budget** | [**AdCampaignBudget**](AdCampaignBudget.md) |  | [optional] |
| **campaign_budget** | [**AdCampaignBudget**](AdCampaignBudget.md) |  | [optional] |
| **budget_level** | **String** | Canonical CBO/ABO indicator. See AdTreeCampaign.budgetLevel. | [optional] |
| **is_budget_schedule_enabled** | **Boolean** | Meta-only. Mirrors Campaign.is_budget_schedule_enabled. | [optional][default to false] |
| **currency** | **String** | ISO 4217 currency code for all budget amounts. Budgets are NOT normalized to USD. | [optional] |
| **metrics** | [**AdMetrics**](AdMetrics.md) |  | [optional] |
| **platform_ad_account_id** | **String** |  | [optional] |
| **platform_ad_account_name** | **String** | Human-readable advertiser/account name from the platform. Refreshed on every sync. | [optional] |
| **account_id** | **String** |  | [optional] |
| **profile_id** | **String** | Profile the row belongs to: the profile of its owning connection (&#x60;accountId&#x60;); when that connection no longer exists, the requested profile (&#x60;profileId&#x60; filter) that reaches the row ad account, else the profile of the oldest connection of the row owner that reaches it. | [optional] |
| **is_smart_plus** | **Boolean** | TikTok only. true when the campaign is an Upgraded Smart+ campaign. See AdTreeCampaign.isSmartPlus. | [optional] |
| **advertising_channel_type** | **String** | Google-only. Raw campaign.advertising_channel_type. See AdTreeCampaign.advertisingChannelType. | [optional] |
| **platform_objective** | **String** | Raw Meta campaign objective (e.g. OUTCOME_SALES, OUTCOME_LEADS, OUTCOME_TRAFFIC) | [optional] |
| **optimization_goal** | [**AdCampaignOptimizationGoal**](AdCampaignOptimizationGoal.md) |  | [optional] |
| **bid_strategy** | [**BidStrategy**](BidStrategy.md) |  | [optional] |
| **bid_amount** | **Float** | Representative bid from the top-spending ad set (whole currency units). Meta: populated when bidStrategy is LOWEST_COST_WITH_BID_CAP or COST_CAP. LinkedIn: the campaign unitCost, ungated, where 0 is a real delivery-stopping value. | [optional] |
| **roas_average_floor** | **Float** | Representative ROAS floor from the top-spending ad set. Decimal multiplier (2.0 &#x3D; 2.0x). | [optional] |
| **promoted_object** | [**AdTreeCampaignPromotedObject**](AdTreeCampaignPromotedObject.md) |  | [optional] |
| **special_ad_categories** | **Array&lt;String&gt;** | Meta only: the special ad categories the campaign declares, e.g. [\&quot;HOUSING\&quot;], as the sync last read them from Meta (for campaigns created anywhere), or from the ad that created it before the first sync. Absent when none is declared. | [optional] |
| **_id** | **String** | Only on a campaign with no ads (&#x60;includeEmpty&#x60;): its &#x60;platformCampaignId&#x60;. | [optional] |
| **goal** | **String** | Only on a campaign with no ads (&#x60;includeEmpty&#x60;): the normalized goal of its Meta objective, when it maps to one. | [optional] |
| **earliest_ad** | **Time** | Creation time of the oldest ad in the campaign. On a campaign with no ads (&#x60;includeEmpty&#x60;), the campaign creation time on the platform, or null when the platform reports none. | [optional] |
| **latest_ad** | **Time** | Creation time of the newest ad in the campaign. On a campaign with no ads (&#x60;includeEmpty&#x60;), the campaign creation time on the platform, or null when the platform reports none. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::AdCampaign.new(
  platform_campaign_id: null,
  platform: null,
  campaign_name: null,
  status: null,
  review_status: null,
  platform_campaign_status: null,
  status_read_at: null,
  native_settings: null,
  config_read_at: null,
  campaign_issues_info: null,
  ad_count: null,
  budget: null,
  campaign_budget: null,
  budget_level: null,
  is_budget_schedule_enabled: null,
  currency: null,
  metrics: null,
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
  _id: null,
  goal: null,
  earliest_ad: null,
  latest_ad: null
)
```

