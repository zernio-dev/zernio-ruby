# Zernio::WebhookPayloadCampaignStatusChanged

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Stable webhook event ID: the dedupe key, also sent as the X-Zernio-Event-Id header and identical on every retry and redelivery. |  |
| **profiles** | [**Array&lt;WebhookProfilesInner&gt;**](WebhookProfilesInner.md) | The profiles this event belongs to, each with the externalId you set on it (null when none is set). Use it to route the event to your tenant without storing Zernio profile ids.  Present on every event tied to a profile, absent on events that belong to none. Events spanning several profiles (a post published to accounts of different profiles) list each once.  | [optional] |
| **test** | **Boolean** | Always true when present: only a sample sent by POST /v1/webhooks/test with an event carries it. Real deliveries never do. | [optional] |
| **truncated** | **Boolean** | Always true when present: the payload was over the delivery size limit (about 125 KB), so its longest text fields, such as an email body, were cut to fit. Fetch the full resource by its id for the cut text. | [optional] |
| **event** | **String** |  |  |
| **account** | [**WebhookAdsAccount**](WebhookAdsAccount.md) |  |  |
| **campaign** | [**WebhookPayloadCampaignStatusChangedCampaign**](WebhookPayloadCampaignStatusChangedCampaign.md) |  |  |
| **platform** | **String** | The ad network, as the ads endpoints name it (&#x60;google&#x60;, &#x60;facebook&#x60;, &#x60;tiktok&#x60;, ...). |  |
| **ad_account_id** | **String** | Platform-native ad account ID. |  |
| **status** | [**WebhookPayloadCampaignStatusChangedStatus**](WebhookPayloadCampaignStatusChangedStatus.md) |  |  |
| **reasons** | [**WebhookPayloadCampaignStatusChangedReasons**](WebhookPayloadCampaignStatusChangedReasons.md) |  |  |
| **timestamp** | **Time** | UTC time at which Zernio generated this event. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::WebhookPayloadCampaignStatusChanged.new(
  id: null,
  profiles: null,
  test: null,
  truncated: null,
  event: null,
  account: null,
  campaign: null,
  platform: null,
  ad_account_id: null,
  status: null,
  reasons: null,
  timestamp: null
)
```

