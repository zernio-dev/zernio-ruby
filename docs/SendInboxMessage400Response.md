# Zernio::SendInboxMessage400Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **error** | **String** |  | [optional] |
| **type** | **String** | Present on Meta and TikTok pass-through rejections: platform_error when the platform rejected the send (see platform/platformError below), invalid_request_error for validation failures. | [optional] |
| **code** | **String** | Stable machine-readable reason.  - PLATFORM_LIMITATION: a capability the platform does not offer (e.g. Bluesky and Reddit DMs reject media). - MISSING_PARTICIPANT: the stored conversation has no recipient to send to. - DIRECT_SEND_NOT_ELIGIBLE and DIRECT_SEND_BLOCKED: the WhatsApp Business Account needs Meta to grant or restore Direct Send access. - DIRECT_SEND_LIMITED: temporary; Meta lifts it on its own. - platform_api_error: the platform itself rejected the send (see platformError). - invalid_field_value: a field of the request is not valid (see param), such as a TikTok image whose attachmentUrl cannot be downloaded. Nothing was sent.  | [optional] |
| **param** | **String** | The request field at fault, when one is (e.g. attachmentUrl). | [optional] |
| **platform** | **String** | Present alongside code platform_api_error. The platform that rejected the send (e.g. instagram, facebook, whatsapp, tiktok). | [optional] |
| **platform_error** | [**SendInboxMessage400ResponsePlatformError**](SendInboxMessage400ResponsePlatformError.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::SendInboxMessage400Response.new(
  error: null,
  type: null,
  code: null,
  param: null,
  platform: null,
  platform_error: null
)
```

