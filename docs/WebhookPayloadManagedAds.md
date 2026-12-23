# Zernio::WebhookPayloadManagedAds

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Stable webhook event ID: the dedupe key, also sent as the X-Zernio-Event-Id header. It follows the entity and the state the event reports, so the same state is never sent under two ids. |  |
| **profiles** | [**Array&lt;WebhookProfilesInner&gt;**](WebhookProfilesInner.md) | The profiles this event belongs to, each with the externalId you set on it (null when none is set). Use it to route the event to your tenant without storing Zernio profile ids.  Present on every event tied to a profile, absent on events that belong to none. Events spanning several profiles (a post published to accounts of different profiles) list each once.  | [optional] |
| **test** | **Boolean** | Always true when present: only a sample sent by POST /v1/webhooks/test with an event carries it. Real deliveries never do. | [optional] |
| **event** | **String** |  |  |
| **workspace_id** | **String** |  |  |
| **enrollment_id** | **String** | The business&#39;s application (enrollment) for ad accounts by Zernio. A workspace can hold several businesses. |  |
| **managed_ad_account_id** | **String** | The ad account by Zernio. Null for application and balance events. |  |
| **platform** | **String** |  |  |
| **platform_ad_account_id** | **String** | The ad account&#39;s id at Google (customer id) or Meta (&#x60;act_&#x60; id). |  |
| **account_id** | **String** | The connected Zernio ads account, once the ad account is connected. |  |
| **profile_id** | **String** |  |  |
| **reason** | **String** | What happened and what to do, in a sentence for people. |  |
| **application** | [**WebhookPayloadManagedAdsApplication**](WebhookPayloadManagedAdsApplication.md) |  | [optional] |
| **account** | [**WebhookPayloadManagedAdsAccount**](WebhookPayloadManagedAdsAccount.md) |  | [optional] |
| **failure_reason** | **String** | managed_ads.account.failed only: customer-safe reason code for why the account could not be opened. | [optional] |
| **closes_unused_at** | **Time** | managed_ads.account.unused_warned only: when Zernio closes the account if no campaign starts and Keep is not used. | [optional] |
| **close_reason** | **String** | managed_ads.account.settling and managed_ads.account.closed only. | [optional] |
| **settling_since** | **Time** | managed_ads.account.settling only: when settling started. | [optional] |
| **settled** | **Boolean** | managed_ads.account.closed only: true once final settlement ran; false when an unopened request closed directly. | [optional] |
| **final_spend_cents** | **Integer** | managed_ads.account.closed only: final media spend charged on the account in US cents. | [optional] |
| **final_fee_cents** | **Integer** | managed_ads.account.closed only: final Zernio fee charged on the account in US cents. | [optional] |
| **daily_budget_limit** | [**WebhookPayloadManagedAdsDailyBudgetLimit**](WebhookPayloadManagedAdsDailyBudgetLimit.md) |  | [optional] |
| **pause_reason** | **String** | managed_ads.account.paused only. | [optional] |
| **pause_reasons** | **Array&lt;String&gt;** | managed_ads.account.paused only: every reason that applied. | [optional] |
| **resumed_from** | **String** | managed_ads.account.resumed only. | [optional] |
| **verification** | [**WebhookPayloadManagedAdsVerification**](WebhookPayloadManagedAdsVerification.md) |  | [optional] |
| **balance** | [**WebhookPayloadManagedAdsBalance**](WebhookPayloadManagedAdsBalance.md) |  | [optional] |
| **funding_url** | **String** | managed_ads.balance.low only: where to add funds. | [optional] |
| **ad** | [**WebhookPayloadManagedAdsAd**](WebhookPayloadManagedAdsAd.md) |  | [optional] |
| **review** | [**WebhookPayloadManagedAdsReview**](WebhookPayloadManagedAdsReview.md) |  | [optional] |
| **timestamp** | **Time** | UTC time at which Zernio generated this event (set once when the event payload is built, before delivery is queued). Retries and redeliveries keep the original value, so it reflects the event, not the delivery attempt. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::WebhookPayloadManagedAds.new(
  id: null,
  profiles: null,
  test: null,
  event: null,
  workspace_id: null,
  enrollment_id: null,
  managed_ad_account_id: null,
  platform: null,
  platform_ad_account_id: null,
  account_id: null,
  profile_id: null,
  reason: null,
  application: null,
  account: null,
  failure_reason: null,
  closes_unused_at: null,
  close_reason: null,
  settling_since: null,
  settled: null,
  final_spend_cents: null,
  final_fee_cents: null,
  daily_budget_limit: null,
  pause_reason: null,
  pause_reasons: null,
  resumed_from: null,
  verification: null,
  balance: null,
  funding_url: null,
  ad: null,
  review: null,
  timestamp: null
)
```

