# Zernio::SendTrackingSiteInstallEmailRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **to** | **String** | The address to send the install line to. |  |
| **platform** | **String** | The site builder, so the email adds its install steps. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::SendTrackingSiteInstallEmailRequest.new(
  to: null,
  platform: null
)
```

