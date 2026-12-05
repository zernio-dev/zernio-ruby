# Zernio::CreateCreatorCampaignRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Profile the campaign lives in. Creator accounts connect into the same workspace. |  |
| **name** | **String** |  |  |
| **brand_name** | **String** |  |  |
| **economics** | [**CreatorCampaignEconomics**](CreatorCampaignEconomics.md) |  |  |
| **caps** | [**CreatorCampaignCapsInput**](CreatorCampaignCapsInput.md) | Omitted, the campaign starts with authenticityThreshold 40 and no other caps. Sent without &#x60;authenticityThreshold&#x60;, that one starts at 40 too. | [optional] |
| **platforms** | **Array&lt;String&gt;** | Platforms creators may post on. At least one is needed to activate. &#x60;twitter&#x60; (X) needs usage-based billing: X reads are billed at cost, up to &#x60;caps.maxXReadSpendCents&#x60;, and X views are the post&#39;s impressions. &#x60;facebook&#x60; takes Page reels and videos only. | [optional] |
| **content_rules** | **String** |  | [optional] |
| **starts_at** | **Time** |  | [optional] |
| **ends_at** | **Time** |  | [optional] |
| **tracking_days** | **Integer** |  | [optional][default to 30] |
| **tracking_from** | **String** | &#x60;submission&#x60; (the default) counts &#x60;trackingDays&#x60; from when a post is submitted. &#x60;publish&#x60; counts them from when it went live: later views never count, and an older post is refused. | [optional][default to &#39;submission&#39;] |
| **hold_days** | **Integer** |  | [optional][default to 10] |
| **max_post_age_minutes** | **Integer** | Optional maximum age in minutes of a post when it is submitted. Null or omitted (the default) accepts any age. Posts published before the campaign started are always refused. | [optional] |
| **settlement** | **String** |  | [optional][default to &#39;none&#39;] |
| **branding** | [**CreatorCampaignBranding**](CreatorCampaignBranding.md) |  | [optional] |
| **landing_url** | **String** | The page creator tracking links open. Required unless &#x60;attribution&#x60; is &#x60;code&#x60;. | [optional] |
| **code_discount_percent** | **Integer** | What each creator&#39;s discount code takes off an order. Required unless &#x60;attribution&#x60; is &#x60;link&#x60;. | [optional] |
| **auto_payout** | [**CreatorCampaignAutoPayout**](CreatorCampaignAutoPayout.md) |  | [optional] |
| **join_approval** | **String** | manual holds creators who join through the open link as &#x60;pending&#x60; until you approve them. Personal invites are never held. | [optional][default to &#39;auto&#39;] |
| **require_draft_approval** | **Boolean** | Creators upload a draft for review before publishing, and each submitted post must name an approved draft. | [optional][default to false] |
| **store_account_id** | **String** | A connected Shopify or WooCommerce store account. On &#x60;commission&#x60; and smart &#x60;retainer&#x60; economics its orders pay commission: required there, and fixed once such a campaign leaves draft.  On any campaign creators can ask for free samples of its products (&#x60;sampleProductIds&#x60;). Changing it without &#x60;sampleProductIds&#x60; clears the sample products; null removes the store and the products.  | [optional] |
| **sample_product_ids** | **Array&lt;String&gt;** | Product ids in the store that creators can ask a free sample of. Each is read from the store and saved as &#x60;sampleProducts&#x60;; an unknown product answers 404 &#x60;product_not_found&#x60;. Needs a store, otherwise 400 &#x60;missing_required_field&#x60; (&#x60;param: storeAccountId&#x60;). | [optional] |
| **sample_content_due_days** | **Integer** | Days after a sample is approved before a creator with no post since shows as owing content. | [optional][default to 14] |
| **creator_return_origins** | **Array&lt;String&gt;** | Up to 5 origins a creator may be sent back to after connecting an account or setting up payouts (&#x60;returnUrl&#x60; on the creator portal endpoints).  Each is &#x60;https://&#x60; plus a host and an optional port, with no path, for example &#x60;https://app.brand.com&#x60;. A &#x60;returnUrl&#x60; must match one exactly: same scheme, host and port. IP addresses, wildcards, usernames and &#x60;localhost&#x60; are refused.  | [optional] |
| **hosted_join_page** | **Boolean** | Set false when you run your own creator area. Our join and link recovery pages then only say the campaign runs on your site, linking to &#x60;creatorPortalUrl&#x60;, so creators cannot connect, submit or set up payouts there. The creator portal endpoints keep working. | [optional][default to true] |
| **creator_portal_url** | **String** | Your creator area, linked from our join pages while &#x60;hostedJoinPage&#x60; is false. Must be on one of &#x60;creatorReturnOrigins&#x60;, otherwise 400 &#x60;invalid_field_value&#x60; (&#x60;param: creatorPortalUrl&#x60;). | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreateCreatorCampaignRequest.new(
  profile_id: null,
  name: null,
  brand_name: null,
  economics: null,
  caps: null,
  platforms: null,
  content_rules: null,
  starts_at: null,
  ends_at: null,
  tracking_days: null,
  tracking_from: null,
  hold_days: null,
  max_post_age_minutes: null,
  settlement: null,
  branding: null,
  landing_url: null,
  code_discount_percent: null,
  auto_payout: null,
  join_approval: null,
  require_draft_approval: null,
  store_account_id: null,
  sample_product_ids: null,
  sample_content_due_days: null,
  creator_return_origins: null,
  hosted_join_page: null,
  creator_portal_url: null
)
```

