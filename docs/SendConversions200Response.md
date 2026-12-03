# Zernio::SendConversions200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **platform** | **String** |  | [optional] |
| **events_received** | **Integer** | Events accepted by the platform. | [optional] |
| **events_failed** | **Integer** | Events rejected (see failures). Events the platform refused only for now are queued instead (see &#x60;queued&#x60;). | [optional] |
| **events_dropped** | **Integer** | Events not sent because the visitor did not consent (see &#x60;consent&#x60;). | [optional] |
| **warnings** | [**Array&lt;SendConversions200ResponseWarningsInner&gt;**](SendConversions200ResponseWarningsInner.md) | Left out when there is nothing to warn about. &#x60;consent_missing&#x60;: events whose visitor is in the EEA, UK or Switzerland were not sent because the request carries no consent; send &#x60;consent.adUserData&#x60; \&quot;GRANTED\&quot; when the visitor agreed to ads (&#x60;consent.analyticsStorage&#x60; for Google Analytics). | [optional] |
| **events_queued** | **Integer** | Events the platform refused only for now (rate limit, quota, an outage), which Zernio queued and sends again on its own. Do not resend them: a resend is not sent twice. | [optional] |
| **queued** | [**Array&lt;SendConversions200ResponseQueuedInner&gt;**](SendConversions200ResponseQueuedInner.md) | The queued events, with the reason the platform gave for now. Their final outcome shows on &#x60;GET /v1/events/{id}&#x60;. | [optional] |
| **drops** | [**Array&lt;ConsentDrop&gt;**](ConsentDrop.md) |  | [optional] |
| **failures** | [**Array&lt;SendConversions200ResponseFailuresInner&gt;**](SendConversions200ResponseFailuresInner.md) |  | [optional] |
| **trace_id** | **String** | Platform trace ID for debugging. fbtrace_id for Meta, requestId for Google, request_id for TikTok. Absent for LinkedIn (LinkedIn&#39;s conversionEvents endpoint does not surface a trace ID), OpenAI Ads and Reddit (no trace ID surfaced).  | [optional] |
| **platform_messages** | **Array&lt;String&gt;** | Meta only. Meta&#39;s &#x60;messages&#x60; (warnings about the events it accepted), each distinct one once, at most 20. Absent when Meta sent none. | [optional] |
| **test_code** | **String** | The test code sent to the platform, as received (from &#x60;testCode&#x60; or &#x60;test_event_code&#x60;). &#x60;null&#x60; when the request carried none, so the events were sent as production events. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::SendConversions200Response.new(
  platform: null,
  events_received: null,
  events_failed: null,
  events_dropped: null,
  warnings: null,
  events_queued: null,
  queued: null,
  drops: null,
  failures: null,
  trace_id: null,
  platform_messages: null,
  test_code: null
)
```

