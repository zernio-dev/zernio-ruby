# Zernio::WebhookPayloadWhatsAppAccountHealthUpdatedHealth

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **source** | **String** | &#x60;status_check&#x60; is Zernio&#39;s periodic read of every number (each number about every 16 hours). &#x60;number_info&#x60; is a live read of the number&#39;s info through the API. |  |
| **changed** | **Array&lt;String&gt;** | Which parts of the health changed in this event. |  |
| **send_blocked** | **Boolean** | True when Meta blocks the number from starting new conversations (&#x60;health_status.can_send_message&#x60; is BLOCKED). A limited number is not blocked. |  |
| **previous_send_blocked** | **Boolean** |  |  |
| **send_block_reasons** | **Array&lt;String&gt;** | The reasons Meta gives for the block. Empty when the number is not blocked. |  |
| **send_block_solution** | **String** | Meta&#39;s suggested fix for the block. Null when the number is not blocked or Meta gives none. |  |
| **phone_status** | **String** | The number&#39;s status on Meta, for example CONNECTED, FLAGGED, RESTRICTED, BANNED, DISCONNECTED. |  |
| **previous_phone_status** | **String** |  |  |
| **inbound_reaches_zernio** | **Boolean** | False when Meta reports that incoming messages for this number no longer reach Zernio&#39;s app. |  |
| **previous_inbound_reaches_zernio** | **Boolean** |  |  |
| **display_phone_number** | **String** |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::WebhookPayloadWhatsAppAccountHealthUpdatedHealth.new(
  source: null,
  changed: null,
  send_blocked: null,
  previous_send_blocked: null,
  send_block_reasons: null,
  send_block_solution: null,
  phone_status: null,
  previous_phone_status: null,
  inbound_reaches_zernio: null,
  previous_inbound_reaches_zernio: null,
  display_phone_number: null
)
```

