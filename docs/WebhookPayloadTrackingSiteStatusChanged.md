# Zernio::WebhookPayloadTrackingSiteStatusChanged

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Webhook event ID: the dedupe key, also sent as the X-Zernio-Event-Id header. |  |
| **profiles** | [**Array&lt;WebhookProfilesInner&gt;**](WebhookProfilesInner.md) | The profiles this event belongs to, each with the externalId you set on it (null when none is set). Use it to route the event to your tenant without storing Zernio profile ids.  Present on every event tied to a profile, absent on events that belong to none. Events spanning several profiles (a post published to accounts of different profiles) list each once.  | [optional] |
| **test** | **Boolean** | Always true when present: only a sample sent by POST /v1/webhooks/test with an event carries it. Real deliveries never do. | [optional] |
| **truncated** | **Boolean** | Always true when present: the payload was over the delivery size limit (about 125 KB), so its longest text fields, such as an email body, were cut to fit. Fetch the full resource by its id for the cut text. | [optional] |
| **event** | **String** |  |  |
| **tracking_site** | [**TrackingSite**](TrackingSite.md) |  |  |
| **previous_tracking_status** | **String** | The &#x60;trackingStatus&#x60; the site had before this change. The new one is &#x60;trackingSite.trackingStatus&#x60;. |  |
| **profile_id** | **String** |  |  |
| **timestamp** | **Time** | UTC time at which Zernio generated this event (set once when the event payload is built, before delivery is queued). Retries and redeliveries keep the original value, so it reflects the event, not the delivery attempt. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::WebhookPayloadTrackingSiteStatusChanged.new(
  id: null,
  profiles: null,
  test: null,
  truncated: null,
  event: null,
  tracking_site: null,
  previous_tracking_status: null,
  profile_id: null,
  timestamp: null
)
```

