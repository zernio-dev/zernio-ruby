# Zernio::ConnectWhatsAppCredentials200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message** | **String** |  | [optional] |
| **registration_warning** | **String** | Present when the account was created but Meta rejected the Cloud API registration. The number cannot send messages until this is resolved. | [optional] |
| **webhook_notice** | **String** | Present when the WABA webhook subscription (with the Zernio override callback) succeeded. Explains the delivery cutover and warns against unsubscribing the app from the WABA afterward. | [optional] |
| **webhook_warning** | **String** | Present when subscribing its WABA to Zernio webhooks failed, or when a network interruption left the result unconfirmed. The warning includes the next step; it does not claim delivery failed when the result is unknown. | [optional] |
| **account** | [**ConnectWhatsAppCredentials200ResponseAccount**](ConnectWhatsAppCredentials200ResponseAccount.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ConnectWhatsAppCredentials200Response.new(
  message: null,
  registration_warning: null,
  webhook_notice: null,
  webhook_warning: null,
  account: null
)
```

