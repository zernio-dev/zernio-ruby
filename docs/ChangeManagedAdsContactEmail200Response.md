# Zernio::ChangeManagedAdsContactEmail200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **enrollment** | [**ManagedAdsEnrollment**](ManagedAdsEnrollment.md) |  |  |
| **deprecated** | **Boolean** | Always true; email verification codes are no longer required. | [optional] |
| **sent** | **Boolean** | Always false; no email verification code is sent. | [optional] |
| **message** | **String** | Explains that the contact email was updated and no email verification code was sent. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ChangeManagedAdsContactEmail200Response.new(
  enrollment: null,
  deprecated: null,
  sent: null,
  message: null
)
```

