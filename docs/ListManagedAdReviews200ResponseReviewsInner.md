# Zernio::ListManagedAdReviews200ResponseReviewsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ad_id** | **String** |  |  |
| **status** | **String** |  |  |
| **reason** | **String** | Why the ad did not pass or was paused. |  |
| **stage** | **String** | &#x60;checking&#x60; while the automatic check runs (seconds to minutes), &#x60;staff_review&#x60; while a person checks it, then the decision: &#x60;passed&#x60;, &#x60;not_passed&#x60; or &#x60;paused&#x60;. |  |
| **message** | **String** | The sentence to show. |  |
| **expected_by** | **Time** | When a person should have checked the ad. Only on &#x60;staff_review&#x60;. |  |
| **name** | **String** | The ad&#39;s name. |  |
| **platform** | **String** |  |  |
| **managed_ad_account_id** | **String** |  |  |
| **pause_reason** | **String** | Set when a vehicle ad is paused for something you fix in Merchant Center: &#x60;merchant_link_gone&#x60;, &#x60;vehicle_store_changed&#x60;, &#x60;vehicle_store_unreadable&#x60; or &#x60;vehicle_store_empty&#x60;. Null for any other pause and stage. | [optional] |
| **can_edit** | **Boolean** | Whether customer edits to reviewed fields are allowed on this ad. | [optional] |
| **created_at** | **Time** |  |  |
| **decided_at** | **Time** |  |  |
| **disputed_at** | **Time** | When the customer asked a person to review a rejection. Null otherwise. | [optional] |
| **requested_status** | **String** | What the create asked for: &#x60;active&#x60; switches the ad on when the Zernio check passes; &#x60;paused&#x60; (\&quot;Create as paused\&quot;) leaves it off. Null on older reviews. | [optional] |
| **pending_change** | [**ListManagedAdReviews200ResponseReviewsInnerAllOfPendingChange**](ListManagedAdReviews200ResponseReviewsInnerAllOfPendingChange.md) |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ListManagedAdReviews200ResponseReviewsInner.new(
  ad_id: null,
  status: null,
  reason: null,
  stage: null,
  message: null,
  expected_by: null,
  name: null,
  platform: null,
  managed_ad_account_id: null,
  pause_reason: null,
  can_edit: null,
  created_at: null,
  decided_at: null,
  disputed_at: null,
  requested_status: null,
  pending_change: null
)
```

