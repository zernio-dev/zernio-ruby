# Zernio::GetAdBudget200ResponseAdBudgetEnrollment

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** | &#x60;approved&#x60; when the checks passed, &#x60;pending&#x60; while Zernio reviews it, or &#x60;rejected&#x60; with &#x60;reason&#x60;. &#x60;awaiting_email_verification&#x60; is a legacy status only; no email verification code is sent or required. | [optional] |
| **reason** | **String** |  | [optional] |
| **legal_name** | **String** |  | [optional] |
| **fee_accepted_at** | **Time** |  | [optional] |
| **review** | **String** | While &#x60;pending&#x60;: &#x60;automatic&#x60; while the automatic check decides it (usually a few minutes), &#x60;person&#x60; once a person at Zernio reviews it (usually within a business day). Null once decided. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetAdBudget200ResponseAdBudgetEnrollment.new(
  status: null,
  reason: null,
  legal_name: null,
  fee_accepted_at: null,
  review: null
)
```

