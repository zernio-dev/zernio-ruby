# Zernio::CreateVoiceWebInboundSessionRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **phone_number_id** | **String** | The phone number to ring this browser for (the &#x60;id&#x60; from GET /v1/phone-numbers). Required with an API key or OAuth token. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreateVoiceWebInboundSessionRequest.new(
  phone_number_id: 66f1a2b3c4d5e6f7a8b9c0d1
)
```

