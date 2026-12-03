# Zernio::WebhookPayloadCampaignUpdated

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Stable webhook event ID: the dedupe key, also sent as the X-Zernio-Event-Id header and identical on every retry and redelivery. |  |
| **profiles** | [**Array&lt;WebhookProfilesInner&gt;**](WebhookProfilesInner.md) | The profiles this event belongs to, each with the externalId you set on it (null when none is set). Use it to route the event to your tenant without storing Zernio profile ids.  Present on every event tied to a profile, absent on events that belong to none. Events spanning several profiles (a post published to accounts of different profiles) list each once.  | [optional] |
| **test** | **Boolean** | Always true when present: only a sample sent by POST /v1/webhooks/test with an event carries it. Real deliveries never do. | [optional] |
| **truncated** | **Boolean** | Always true when present: the payload was over the delivery size limit (about 125 KB), so its longest text fields, such as an email body, were cut to fit. Fetch the full resource by its id for the cut text. | [optional] |
| **event** | **String** |  |  |
| **account** | [**WebhookAdsAccount**](WebhookAdsAccount.md) |  |  |
| **ad_object** | [**WebhookPayloadCampaignCreatedAdObject**](WebhookPayloadCampaignCreatedAdObject.md) |  |  |
| **changes** | **Array&lt;String&gt;** | Fields edited by this request. &#x60;status&#x60; is the campaign&#39;s own on/off switch. Ignore values you do not know. |  |
| **source** | **String** | Where the edit was made. &#x60;zernio&#x60; for edits through Zernio, &#x60;platform&#x60; for edits the sync detected outside Zernio. |  |
| **timestamp** | **Time** | UTC time at which Zernio generated this event. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::WebhookPayloadCampaignUpdated.new(
  id: null,
  profiles: null,
  test: null,
  truncated: null,
  event: null,
  account: null,
  ad_object: null,
  changes: null,
  source: null,
  timestamp: null
)
```

