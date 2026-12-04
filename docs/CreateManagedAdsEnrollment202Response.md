# Zernio::CreateManagedAdsEnrollment202Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **enrollment** | **Object** | Always null: the application was not stored. |  |
| **billing_switch** | [**CreateManagedAdsEnrollment202ResponseBillingSwitch**](CreateManagedAdsEnrollment202ResponseBillingSwitch.md) |  |  |
| **message** | **String** |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreateManagedAdsEnrollment202Response.new(
  enrollment: null,
  billing_switch: null,
  message: null
)
```

