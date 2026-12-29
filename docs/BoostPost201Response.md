# Zernio::BoostPost201Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ad** | [**SingleAdWithIssues**](SingleAdWithIssues.md) |  | [optional] |
| **message** | **String** |  | [optional] |
| **instagram_video_fallback** | [**InstagramVideoFallback**](InstagramVideoFallback.md) |  | [optional] |
| **recovered_writes** | [**Array&lt;MetaRecoveredWritesInner&gt;**](MetaRecoveredWritesInner.md) | Meta only, present only when needed. Every object this request did not get confirmed by its first POST: found by name after Meta lost or failed its answer (&#x60;adopted&#x60;), or created by a second POST after a Meta 5xx (&#x60;repostedAfter&#x60;).  A re-POSTed object may have a twin from the first POST that Meta wrote late: check its parent for a duplicate name. Send &#x60;retryOnServerError: false&#x60; to never re-POST.  | [optional] |
| **managed_review** | [**ManagedAdReview**](ManagedAdReview.md) | Only on an ad account opened with &#x60;POST /v1/connect/{platform}/zernio-managed&#x60;: the boost is created paused and waits for the Zernio check. The decision arrives as &#x60;ad.review.approved&#x60; or &#x60;ad.review.rejected&#x60;. | [optional] |
| **ignored_fields** | **Array&lt;String&gt;** | Top-level request fields this endpoint does not accept. Nothing is applied from them. | [optional] |
| **warnings** | **Array&lt;String&gt;** | Human-readable notes about the boost.  - **With instagramVideoFallback:** one line saying how the Instagram video was boosted. - **&#x60;activation_failed:&#x60; (Meta):** Meta refused the final switch to ACTIVE of the campaign, ad set or ad this boost created. Nothing was deleted and &#x60;message&#x60; says not everything is ACTIVE. - **&#x60;activation_failed:&#x60; content:** names what was kept PAUSED and what was switched ACTIVE, and quotes Meta&#39;s error and the status calls that switch the PAUSED ones on later. - **&#x60;tiktok_daily_budget_is_weekly_average:&#x60;** (TikTok): Zernio created the request as Smart+, where TikTok can spend up to 125% of the daily budget on one day. - **&#x60;replayed_paused:&#x60;:** a retry without Idempotency-Key inside the 10-minute dedup window found the stored ad PAUSED although it asks for ACTIVE. Carries the same status calls. - **&#x60;Ignored fields&#x60;:** names the request fields this endpoint does not accept, listed in &#x60;ignoredFields&#x60;.  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::BoostPost201Response.new(
  ad: null,
  message: null,
  instagram_video_fallback: null,
  recovered_writes: null,
  managed_review: null,
  ignored_fields: null,
  warnings: null
)
```

