# Zernio::WebhookPayloadCommerceProduct

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **test** | **Boolean** | Always true when present: only a sample sent by POST /v1/webhooks/test with an event carries it. Real deliveries never do. | [optional] |
| **truncated** | **Boolean** | Always true when present: the payload was over the delivery size limit (about 125 KB), so its longest text fields, such as an email body, were cut to fit. Fetch the full resource by its id for the cut text. | [optional] |
| **id** | **String** |  | [optional] |
| **event** | **String** |  | [optional] |
| **timestamp** | **Time** | UTC time at which Zernio generated this event (set once when the event payload is built, before delivery is queued). Retries and redeliveries keep the original value, so it reflects the event, not the delivery attempt. | [optional] |
| **store** | [**WebhookPayloadCommerceProductStore**](WebhookPayloadCommerceProductStore.md) |  | [optional] |
| **resource** | [**WebhookPayloadCommerceProductResource**](WebhookPayloadCommerceProductResource.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::WebhookPayloadCommerceProduct.new(
  test: null,
  truncated: null,
  id: null,
  event: null,
  timestamp: null,
  store: null,
  resource: null
)
```

