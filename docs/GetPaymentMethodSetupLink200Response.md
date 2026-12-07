# Zernio::GetPaymentMethodSetupLink200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **session_id** | **String** |  |  |
| **status** | **String** |  |  |
| **expires_at** | **Time** |  |  |
| **payment_method_id** | **String** | The saved card (&#x60;pm_...&#x60;) once &#x60;status&#x60; is &#x60;complete&#x60;. |  |
| **verification** | [**GetPaymentMethodSetupLink200ResponseVerification**](GetPaymentMethodSetupLink200ResponseVerification.md) |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetPaymentMethodSetupLink200Response.new(
  session_id: null,
  status: null,
  expires_at: null,
  payment_method_id: null,
  verification: null
)
```

