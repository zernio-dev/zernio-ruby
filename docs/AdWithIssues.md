# Zernio::AdWithIssues

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The ad id, on single-ad responses (create, boost, update and GET /v1/ads/{adId}). | [optional] |
| **_id** | **String** | The ad id, on list responses (GET /v1/ads, the ad nodes of GET /v1/ads/tree). | [optional] |
| **name** | **String** |  | [optional] |
| **platform** | **String** |  | [optional] |
| **profile_id** | **String** | Profile the row belongs to: the profile of its owning connection (&#x60;accountId&#x60;); when that connection no longer exists, the requested profile (&#x60;profileId&#x60; filter) that reaches the row ad account, else the profile of the oldest connection of the row owner that reaches it. | [optional] |
| **status** | [**AdStatus**](AdStatus.md) | Delivery status. Derived from the platform &#x60;effective_status&#x60;, so it inherits ancestor pauses (an ACTIVE ad under a PAUSED campaign reads &#x60;paused&#x60;). For the ad&#39;s own on/off toggle use &#x60;configuredStatus&#x60;; for the review state use &#x60;reviewStatus&#x60;. | [optional] |
| **configured_status** | **String** | The ad&#39;s own on/off switch as configured on the platform, independent of its parents. An ACTIVE ad under a paused ad set or campaign still reads ACTIVE here while &#x60;status&#x60; reads &#x60;paused&#x60;.  **Sources:**  - Meta: &#x60;configured_status&#x60;. - TikTok: ad &#x60;operation_status&#x60; (ENABLE -&gt; ACTIVE, DISABLE -&gt; PAUSED). - ChatGPT (OpenAI): ad &#x60;status&#x60; (ACTIVE / PAUSED, plus ARCHIVED on OpenAI). - Reddit: &#x60;configured_status&#x60; (ACTIVE / PAUSED / ARCHIVED).  On create it is read back from the platform, not copied from the request. A &#x60;PAUSED&#x60; create pauses only the top-most object it creates, so an ad under a new paused campaign or ad set reads ACTIVE with &#x60;status: paused&#x60;; only an ad attached to an existing ad set reads PAUSED.  Distinct from &#x60;status&#x60;, the ancestor-cascaded delivery status. Present only for Meta, TikTok, OpenAI and Reddit ads created or synced after the field was added for that platform; null otherwise.  | [optional] |
| **review_status** | [**AdReviewStatus**](AdReviewStatus.md) | Platform review state of this ad, independent of delivery &#x60;status&#x60; / &#x60;configuredStatus&#x60;. Absent when the platform reports no review signal. Google: from &#x60;ad_group_ad.policy_summary.approval_status&#x60;, and for a Performance Max asset group from its primary status (DISAPPROVED -&gt; &#x60;rejected&#x60;, under review -&gt; &#x60;in_review&#x60;, ELIGIBLE or LIMITED -&gt; &#x60;approved&#x60;). | [optional] |
| **ad_type** | **String** |  | [optional] |
| **creative_type** | **String** | Creative format. Returned by &#x60;GET /v1/ads&#x60;, &#x60;GET /v1/ads/{adId}&#x60; and the ad nodes of &#x60;GET /v1/ads/tree&#x60;. &#x60;text&#x60; was added in 1.522.0, so treat unknown values as unclassified.  - Google: from the ad type. Search ads (&#x60;RESPONSIVE_SEARCH_AD&#x60;, &#x60;EXPANDED_TEXT_AD&#x60;, &#x60;TEXT_AD&#x60;, &#x60;EXPANDED_DYNAMIC_SEARCH_AD&#x60;, &#x60;CALL_AD&#x60;) are &#x60;text&#x60;, video ads or any ad with a YouTube video are &#x60;video&#x60;, &#x60;DEMAND_GEN_CAROUSEL_AD&#x60; is &#x60;carousel&#x60;, other ads with images are &#x60;image&#x60;. - Pinterest: from &#x60;creative_type&#x60;. &#x60;VIDEO&#x60; and &#x60;MAX_VIDEO&#x60; are &#x60;video&#x60;, &#x60;CAROUSEL&#x60; is &#x60;carousel&#x60;, &#x60;REGULAR&#x60; and &#x60;SHOPPING&#x60; are &#x60;image&#x60;, others are &#x60;image&#x60; when the pin has an image. - X: from the tweet media. &#x60;photo&#x60; is &#x60;image&#x60;, &#x60;video&#x60; and &#x60;animated_gif&#x60; are &#x60;video&#x60;. Card and text-only tweets are &#x60;null&#x60;. - Other platforms: from the media the creative carries. Two or more images or cards are &#x60;carousel&#x60;.  &#x60;null&#x60; when nothing classifies it: no media and no known format, or a Performance Max asset group. A Google ad not re-synced since 1.522.0 is still classified by its media until the next sync (about 3 hours).  | [optional] |
| **platform_creative_type** | **String** | The platform&#39;s own creative or ad type, as stored by the last sync. Omitted when the platform reports none.  - Google: &#x60;ad_group_ad.ad.type&#x60; (e.g. &#x60;RESPONSIVE_SEARCH_AD&#x60;, &#x60;RESPONSIVE_DISPLAY_AD&#x60;, &#x60;VIDEO_RESPONSIVE_AD&#x60;). - Pinterest: the ad &#x60;creative_type&#x60; (e.g. &#x60;REGULAR&#x60;, &#x60;VIDEO&#x60;, &#x60;CAROUSEL&#x60;). - X: the promoted tweet&#39;s media type (&#x60;photo&#x60;, &#x60;video&#x60;, &#x60;animated_gif&#x60;). - TikTok: &#x60;ad_format&#x60;. LinkedIn: the campaign &#x60;format&#x60;. Meta: the creative &#x60;object_type&#x60;.  | [optional] |
| **goal** | **String** | Available goals vary by platform:  - **Meta (Facebook/Instagram):** all 11, including &#x60;lead_conversion&#x60; (website pixel lead optimization), &#x60;catalog_sales&#x60; (Advantage+ catalog ads), &#x60;page_likes&#x60; (Page Likes conversion location under Engagement) and &#x60;page_visits&#x60; (Page visits and followers under Traffic). - **TikTok:** engagement, traffic, awareness, video_views, lead_generation, conversions, app_promotion. - **LinkedIn:** all Meta goals except app_promotion / lead_conversion / catalog_sales / page_likes / page_visits. - **X:** engagement, traffic, awareness, video_views, app_promotion. - **Pinterest:** only engagement, traffic, awareness, video_views. - **Google Ads:** only engagement, traffic, awareness (video_views is rejected at create with 422 FEATURE_NOT_AVAILABLE). | [optional] |
| **is_external** | **Boolean** | True for ads synced from platform ad managers | [optional] |
| **synced** | **Boolean** | Only on GET /v1/ads/{adId}. True when the ad comes from Zernio&#39;s synced store; false when it was read live from Meta because it is not synced yet (request made with &#x60;accountId&#x60;). An unsynced ad has no &#x60;id&#x60;. | [optional] |
| **budget** | [**AdBudget**](AdBudget.md) |  | [optional] |
| **metrics** | [**AdMetrics**](AdMetrics.md) |  | [optional] |
| **platform_ad_id** | **String** |  | [optional] |
| **platform_ad_account_id** | **String** |  | [optional] |
| **platform_campaign_id** | **String** |  | [optional] |
| **platform_ad_set_id** | **String** |  | [optional] |
| **campaign_name** | **String** |  | [optional] |
| **ad_set_name** | **String** |  | [optional] |
| **platform_objective** | **String** | The platform&#39;s own campaign objective, verbatim, alongside the normalized &#x60;goal&#x60; it maps to. The mapping is many-to-one, so &#x60;goal&#x60; alone cannot be mapped back to it.  - Meta: campaign &#x60;objective&#x60; (e.g. OUTCOME_SALES, OUTCOME_LEADS, OUTCOME_TRAFFIC). - LinkedIn: campaign &#x60;objectiveType&#x60; (e.g. WEBSITE_VISIT, LEAD_GENERATION, BRAND_AWARENESS,   VIDEO_VIEW, ENGAGEMENT, JOB_APPLICANT, WEBSITE_CONVERSION). The list is open, so treat an   unrecognized value as valid rather than an error. - TikTok and Pinterest: their raw objective_type.  Null on platforms that report none, and on LinkedIn ads not yet re-synced.  | [optional] |
| **optimization_goal** | **String** | What the delivery system optimizes for, at ad-set level. The value space depends on &#x60;platform&#x60;:  - Meta: ad set &#x60;optimization_goal&#x60; (e.g. OFFSITE_CONVERSIONS, VALUE, LEAD_GENERATION, LINK_CLICKS). - LinkedIn: the campaign&#39;s EFFECTIVE &#x60;optimizationTargetType&#x60;, refreshed from LinkedIn on every sync rather than echoing the create input. &#x60;NONE&#x60; means manual bidding: a real value, not missing data. - LinkedIn auto-bid values: MAX_IMPRESSION / MAX_CLICK / MAX_CONVERSION / MAX_VIDEO_VIEW / MAX_LEAD / MAX_REACH. - LinkedIn target-cost values: TARGET_COST_PER_CLICK / TARGET_COST_PER_IMPRESSION / TARGET_COST_PER_VIDEO_VIEW. Cost-cap values: the CAP_COST_AND_MAXIMIZE_* family.  | [optional] |
| **cost_type** | **String** | LinkedIn only. The campaign&#39;s EFFECTIVE cost model (billing event) as applied by LinkedIn, refreshed on every sync rather than echoing what was passed on create. &#x60;null&#x60; for non-LinkedIn ads.  - &#x60;CPM&#x60;: cost per thousand impressions. For campaign type SPONSORED_INMAILS, &#x60;CPM&#x60; bills as cost-per-send x 1000. - &#x60;CPC&#x60;: cost per click. - &#x60;CPV&#x60;: cost per video view.  On LinkedIn this is the axis that pairs with &#x60;bidAmount&#x60;; there is no &#x60;bidStrategy&#x60;.  | [optional] |
| **serving_statuses** | **Array&lt;String&gt;** | LinkedIn only. Why the parent campaign is (or is not) delivering, verbatim from LinkedIn. A campaign can report &#x60;status: ACTIVE&#x60; and still serve nothing; this array says so.  - &#x60;[]&#x60;: no serving data (a non-LinkedIn ad, or a LinkedIn ad not yet re-synced). - &#x60;[\&quot;RUNNABLE\&quot;]&#x60;: the campaign is eligible to serve. - Anything else is a hold. Known values: ACCOUNT_SERVING_HOLD, ACCOUNT_TOTAL_BUDGET_HOLD, ACCOUNT_END_DATE_HOLD, CAMPAIGN_START_DATE_HOLD, CAMPAIGN_END_DATE_HOLD, CAMPAIGN_TOTAL_BUDGET_HOLD, CAMPAIGN_AUDIENCE_COUNT_HOLD, CAMPAIGN_GROUP_START_DATE_HOLD, CAMPAIGN_GROUP_END_DATE_HOLD, CAMPAIGN_GROUP_TOTAL_BUDGET_HOLD, CAMPAIGN_GROUP_STATUS_HOLD, STOPPED.  The list is open on purpose: treat unrecognized values as holds, not errors. End-date and total-budget holds are terminal and surface as &#x60;status: completed&#x60;; the rest surface as &#x60;status: paused&#x60;.  A hold is not the only cause of zero delivery: with manual, target-cost or cost-cap bidding, a &#x60;bidAmount&#x60; of 0 stops delivery while &#x60;servingStatuses&#x60; still reads &#x60;[\&quot;RUNNABLE\&quot;]&#x60;. Check &#x60;costType&#x60; / &#x60;bidAmount&#x60; / &#x60;optimizationGoal&#x60; as well.  | [optional] |
| **platform_ad_account_name** | **String** | Human-readable advertiser/account name (Meta &#x60;AdAccount.name&#x60;, TikTok &#x60;advertiser_name&#x60;, LinkedIn / X / Pinterest equivalents). Refreshed every sync so platform-side renames propagate within one cycle. &#x60;null&#x60; when the platform doesn&#39;t return a name or the sync hasn&#39;t run yet.  | [optional] |
| **platform_created_at** | **Time** | Platform-reported creation timestamp (Meta &#x60;created_time&#x60;, TikTok &#x60;create_time&#x60;). Read this field to sort or filter by when the ad was actually created on the platform.  Distinct from &#x60;createdAt&#x60;, which is when Zernio first synced the doc.  &#x60;null&#x60; for legacy ads synced before this field was added; aggregations then fall back to &#x60;createdAt&#x60;.  | [optional] |
| **bid_strategy** | [**BidStrategy**](BidStrategy.md) |  | [optional] |
| **bid_amount** | **Float** | Bid amount in WHOLE currency units of the ad account (USD: 5 &#x3D; $5.00; JPY: 100 &#x3D; ¥100).  - Meta: &#x60;bid_amount&#x60; on the ad set (smallest-denomination int, decoded here). Populated when bidStrategy is &#x60;LOWEST_COST_WITH_BID_CAP&#x60; or &#x60;COST_CAP&#x60;; &#x60;null&#x60; for auto-bid (&#x60;LOWEST_COST_WITHOUT_CAP&#x60;). - TikTok: priority order &#x60;bid_price&#x60; -&gt; &#x60;conversion_bid_price&#x60; -&gt; &#x60;deep_cpa_bid&#x60; (whichever is set on the ad group). TikTok stores all three in whole currency units. - LinkedIn: the campaign&#39;s EFFECTIVE &#x60;unitCost&#x60;, refreshed on every sync rather than echoing what was passed on create. Its meaning depends on the bidding mode implied by &#x60;optimizationGoal&#x60;: bid amount (manual), target cost, or cost cap. - LinkedIn pairing: it pairs with &#x60;costType&#x60;, NOT with &#x60;bidStrategy&#x60;, which LinkedIn does not have. A value of &#x60;0&#x60; is a real, delivery-stopping configuration, not \&quot;unset\&quot;, so do not gate this field on &#x60;bidStrategy&#x60; for LinkedIn ads.  Source: facebook-business-sdk-codegen api_specs/specs/AdSet.json (&#x60;bid_amount&#x60;).  | [optional] |
| **roas_average_floor** | **Float** | Minimum ROAS as a decimal multiplier (2.0 &#x3D; 2.0x ROAS). Populated when bidStrategy is &#x60;LOWEST_COST_WITH_MIN_ROAS&#x60;.  - Meta source: decoded from &#x60;bid_constraints.roas_average_floor&#x60; (Meta stores as   fixed-point int × 10000; we return the decimal). - TikTok source: &#x60;roas_bid&#x60; on the ad group (already a decimal).  Source: facebook-business-sdk-codegen api_specs/specs/AdCampaignBidConstraint.json.  | [optional] |
| **special_ad_categories** | **Array&lt;String&gt;** | Special ad categories declared when Zernio created this ad (&#x60;specialAdCategories&#x60; on POST /v1/ads/create or /v1/ads/boost), e.g. [\&quot;HOUSING\&quot;]. Empty or absent when none was declared or the ad was created outside Zernio. | [optional] |
| **promoted_object** | [**AdPromotedObject**](AdPromotedObject.md) |  | [optional] |
| **creative** | [**AdCreative**](AdCreative.md) |  | [optional] |
| **targeting** | **Object** | The ad set&#39;s targeting (age, gender, geo, interests, placements, audience inclusions/exclusions). May be absent if the ad set exposes no targeting or the lookup fails.  - Ads created through Zernio: the spec you supplied. - External ads (synced from Meta Ads Manager, &#x60;isExternal: true&#x60;): targeting lives at the ad set and isn&#39;t stored at ingest. On the first &#x60;GET /v1/ads/{adId}&#x60; Zernio resolves it live from Meta and caches it on the ad. - External ads, value shape: Meta&#39;s raw &#x60;targeting&#x60; shape (snake_case, e.g. &#x60;geo_locations&#x60;, &#x60;age_min&#x60;), the same object Ads Manager shows.  | [optional] |
| **schedule** | [**AdSchedule**](AdSchedule.md) |  | [optional] |
| **rejection_reason** | **String** |  | [optional] |
| **created_at** | **Time** |  | [optional] |
| **updated_at** | **Time** |  | [optional] |
| **user_id** | **String** | The Zernio user that owns the ad. | [optional] |
| **account_id** | **String** | The connected account the ad was created or synced through: the posting account for ads created with POST /v1/ads/create or /v1/ads/boost, the ads account for synced ones. | [optional] |
| **post_id** | [**AdPostId**](AdPostId.md) |  | [optional] |
| **platform_post_id** | **String** | Boosted ads only. The platform id of the boosted post. | [optional] |
| **workflow_id** | **String** | The workflow bound to a Meta messaging ad. | [optional] |
| **platform_status** | **String** | The raw platform status the delivery &#x60;status&#x60; was derived from (e.g. Meta &#x60;effective_status&#x60;). | [optional] |
| **platform_campaign_status** | **String** | The raw platform status of the parent campaign. | [optional] |
| **campaign_issues_info** | **Array&lt;Object&gt;** | The platform issues reported on the parent campaign (Meta &#x60;issues_info&#x60;). | [optional] |
| **advertising_channel_type** | **String** | Google campaign channel type (e.g. SEARCH, PERFORMANCE_MAX). | [optional] |
| **is_smart_plus** | **Boolean** | TikTok Smart+ campaign. | [optional] |
| **campaign_budget** | [**AdCampaignBudget**](AdCampaignBudget.md) |  | [optional] |
| **ad_set_budget** | [**AdAdSetBudget**](AdAdSetBudget.md) |  | [optional] |
| **budget_level** | **String** | Where the budget lives. | [optional] |
| **is_budget_schedule_enabled** | **Boolean** | Meta budget scheduling is on for the campaign. | [optional] |
| **currency** | **String** | Currency of the ad account, as an ISO 4217 code. | [optional] |
| **tracking** | [**AdTracking**](AdTracking.md) |  | [optional] |
| **ad_set_learning** | [**AdAdSetLearning**](AdAdSetLearning.md) |  | [optional] |
| **last_synced_at** | **Time** | When the ad was last synced from the platform. | [optional] |
| **initial_backfill_counted** | **Boolean** | Internal sync bookkeeping, sent only by GET /v1/ads and GET /v1/ads/{adId}. Do not rely on it: it may be removed. | [optional] |
| **next_sync_due_at** | **Time** | Internal sync bookkeeping, sent only by GET /v1/ads and GET /v1/ads/{adId}. Do not rely on it: it may be removed. | [optional] |
| **ads_sync_failure_count** | **Integer** | Internal sync bookkeeping, sent only by GET /v1/ads and GET /v1/ads/{adId}. Do not rely on it: it may be removed. | [optional] |
| **deletion_check_count** | **Integer** | Internal sync bookkeeping, sent only by GET /v1/ads and GET /v1/ads/{adId}. Do not rely on it: it may be removed. | [optional] |
| **last_ads_sync_error** | **String** | Internal sync bookkeeping, sent only by GET /v1/ads and GET /v1/ads/{adId}, present only after a failed sync. Do not rely on it: it may be removed. | [optional] |
| **issues_info** | [**Array&lt;AdWithIssuesAllOfIssuesInfo&gt;**](AdWithIssuesAllOfIssuesInfo.md) | Meta only. The ad&#39;s &#x60;issues_info&#x60; from the last Meta read whose issues Zernio stored: at most 10 issues, each text cut to 500 characters, with credentials redacted. A field Meta left out is absent.  It can include ad set and account level issues (see &#x60;level&#x60;), which are not necessarily why an ad was rejected.  Returned by &#x60;GET /v1/ads&#x60;, &#x60;GET /v1/ads/{adId}&#x60;, the ad of the boost and update responses and the ads of &#x60;POST /v1/ads/create&#x60;. An ad with &#x60;synced: false&#x60; carries the issues just read from Meta, and nothing is stored.  &#x60;null&#x60; when that read found no issues, when no read has stored them yet, and on every other network.  The sync adds no Meta request for this. Its recurring walk reads ads Meta lists as changed, plus the ads of changed campaigns and ad sets. An existing ad fills in when one of those reads, or a single-ad read, covers it.  A resolved issue can stay here until a later read of the ad finds none, so &#x60;null&#x60; or a listed issue is not a live answer. Read &#x60;GET /v1/ads/{adId}/review&#x60; for the issues Meta reports now.  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::AdWithIssues.new(
  id: null,
  _id: null,
  name: null,
  platform: null,
  profile_id: null,
  status: null,
  configured_status: ACTIVE,
  review_status: null,
  ad_type: null,
  creative_type: video,
  platform_creative_type: RESPONSIVE_SEARCH_AD,
  goal: null,
  is_external: null,
  synced: null,
  budget: null,
  metrics: null,
  platform_ad_id: null,
  platform_ad_account_id: null,
  platform_campaign_id: null,
  platform_ad_set_id: null,
  campaign_name: null,
  ad_set_name: null,
  platform_objective: OUTCOME_SALES,
  optimization_goal: OFFSITE_CONVERSIONS,
  cost_type: CPC,
  serving_statuses: [ACCOUNT_TOTAL_BUDGET_HOLD],
  platform_ad_account_name: Zernio - previously Late,
  platform_created_at: null,
  bid_strategy: null,
  bid_amount: 5,
  roas_average_floor: 2,
  special_ad_categories: null,
  promoted_object: null,
  creative: null,
  targeting: null,
  schedule: null,
  rejection_reason: null,
  created_at: null,
  updated_at: null,
  user_id: null,
  account_id: null,
  post_id: null,
  platform_post_id: null,
  workflow_id: null,
  platform_status: null,
  platform_campaign_status: null,
  campaign_issues_info: null,
  advertising_channel_type: null,
  is_smart_plus: null,
  campaign_budget: null,
  ad_set_budget: null,
  budget_level: null,
  is_budget_schedule_enabled: null,
  currency: null,
  tracking: null,
  ad_set_learning: null,
  last_synced_at: null,
  initial_backfill_counted: null,
  next_sync_due_at: null,
  ads_sync_failure_count: null,
  deletion_check_count: null,
  last_ads_sync_error: null,
  issues_info: null
)
```

