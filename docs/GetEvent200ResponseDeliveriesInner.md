# Zernio::GetEvent200ResponseDeliveriesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  | [optional] |
| **destination_id** | **String** |  | [optional] |
| **platform** | **String** |  | [optional] |
| **status** | **String** | &#x60;dropped&#x60;: not sent; &#x60;errorCode&#x60; says why (&#x60;consent_denied&#x60; or &#x60;consent_missing&#x60;; Google also &#x60;click_expired&#x60; or &#x60;braid_one_per_click&#x60;). | [optional] |
| **attempt** | **Integer** | Send attempt (1 &#x3D; the first). | [optional] |
| **error** | **String** |  | [optional] |
| **error_code** | **String** |  | [optional] |
| **sent_at** | **Time** |  | [optional] |
| **value_sent** | **Float** | The value this destination got, after its forwarding rule&#39;s &#x60;eventValues&#x60; or &#x60;valueOverride&#x60;. Null when it got none, and on sends before 2026-11-24. | [optional] |
| **currency_sent** | **String** | The currency sent with &#x60;valueSent&#x60;. | [optional] |
| **event_name_sent** | **String** | The event name this destination got when its forwarding rule&#39;s &#x60;eventNameMap&#x60; renamed the event. Null when it got the name the event arrived with, and on sends logged before Zernio recorded it. | [optional] |
| **sent_payload** | **Hash&lt;String, Object&gt;** | What this destination got for the event, without personal data: identifiers show as present, hashes and click ids as their first 8 characters, and fields Zernio does not know to be safe as &#x60;[redacted]&#x60;. Long lists and texts are shortened. Null when not sent, and on older sends. | [optional] |
| **platform_reply** | **Hash&lt;String, Object&gt;** | What the platform answered to that send, when it says more than accepted or refused (Meta, Google Ads, Campaign Manager 360, TikTok, Pinterest, Snapchat): counts, codes, statuses and trace ids, with its messages as &#x60;[redacted]&#x60;. Null otherwise. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetEvent200ResponseDeliveriesInner.new(
  account_id: null,
  destination_id: null,
  platform: null,
  status: null,
  attempt: null,
  error: null,
  error_code: null,
  sent_at: null,
  value_sent: null,
  currency_sent: null,
  event_name_sent: null,
  sent_payload: null,
  platform_reply: null
)
```

