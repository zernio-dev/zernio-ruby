# Zernio::PostPlatformError

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **code** | **Integer** | Numeric platform error code, when the platform sent one (Meta error code or TikTok Business API code). | [optional] |
| **subcode** | **Integer** | Meta error_subcode, when Meta sent one. | [optional] |
| **reason** | **String** | Machine-readable failure reason returned by the platform (for example TikTok fail_reason such as spam_risk or file_format_check_failed). | [optional] |
| **publish_id** | **String** | Platform publish or upload id for the failed attempt (TikTok publish_id / share_id), when available. | [optional] |
| **request_id** | **String** | Platform request or log id (TikTok request_id / X-Tt-Logid) to quote in platform support tickets, when available. | [optional] |
| **message** | **String** | The platform&#39;s raw error message or media processing status text. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::PostPlatformError.new(
  code: null,
  subcode: null,
  reason: null,
  publish_id: null,
  request_id: null,
  message: null
)
```

