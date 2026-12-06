# Zernio::SendEvents200ResponseDestinationsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  | [optional] |
| **destination_id** | **String** |  | [optional] |
| **platform** | **String** |  | [optional] |
| **events_sent** | **Integer** | Events the platform accepted. | [optional] |
| **events_failed** | **Integer** |  | [optional] |
| **events_dropped** | **Integer** | Events this destination did not get because the visitor did not consent (see Consent above). | [optional] |
| **drops** | [**Array&lt;ConsentDrop&gt;**](ConsentDrop.md) |  | [optional] |
| **events_skipped** | **Integer** | Events not sent to this destination: already accepted (same eventId and eventName within 48 hours), being sent by another request, or repeated earlier in this request. With &#x60;testCode&#x60;, also those of a platform without a test mode (&#x60;TEST_MODE_UNSUPPORTED&#x60;). | [optional] |
| **skipped** | [**Array&lt;SendEvents200ResponseDestinationsInnerSkippedInner&gt;**](SendEvents200ResponseDestinationsInnerSkippedInner.md) |  | [optional] |
| **failures** | [**Array&lt;SendEvents200ResponseDestinationsInnerFailuresInner&gt;**](SendEvents200ResponseDestinationsInnerFailuresInner.md) |  | [optional] |
| **retrying_event_ids** | **Array&lt;String&gt;** | Events refused only for now that were queued again on their own; their outcome shows on GET /v1/events/{eventId}. | [optional] |
| **processing_requests** | [**Array&lt;SendEvents200ResponseDestinationsInnerProcessingRequestsInner&gt;**](SendEvents200ResponseDestinationsInnerProcessingRequestsInner.md) | Google Ads only: requests Google accepted to process later, with the events of each. Their final outcome shows on GET /v1/events/{eventId}. | [optional] |
| **error** | **String** | Set when the destination could not be reached at all (account disconnected, unsupported platform, platform error). | [optional] |
| **retrying** | **Boolean** | The destination failed for now (platform error, timeout, rate limit) and the send is queued for retries; its outcome shows on GET /v1/events/{eventId}. | [optional] |
| **trace_id** | **String** | The platform trace ID of the send (Meta &#x60;fbtrace_id&#x60;, Google &#x60;requestId&#x60;, TikTok &#x60;request_id&#x60;), to quote to the platform support. Absent when the platform returns none. | [optional] |
| **platform_messages** | **Array&lt;String&gt;** | Meta&#39;s &#x60;messages&#x60; (warnings about the events it accepted), each distinct one once, at most 20. Absent when the platform sent none. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::SendEvents200ResponseDestinationsInner.new(
  account_id: null,
  destination_id: null,
  platform: null,
  events_sent: null,
  events_failed: null,
  events_dropped: null,
  drops: null,
  events_skipped: null,
  skipped: null,
  failures: null,
  retrying_event_ids: null,
  processing_requests: null,
  error: null,
  retrying: null,
  trace_id: null,
  platform_messages: null
)
```

