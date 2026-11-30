# Zernio::UpdateImessageSenderRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **display_name** | **String** |  | [optional] |
| **contact** | [**UpdateImessageSenderRequestContact**](UpdateImessageSenderRequestContact.md) |  | [optional] |
| **call_forwarding_number** | **String** | E.164 number (leading +) that calls to this sender ring through to, in the same country as the sender. null turns forwarding off. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateImessageSenderRequest.new(
  display_name: null,
  contact: null,
  call_forwarding_number: +12025550199
)
```

