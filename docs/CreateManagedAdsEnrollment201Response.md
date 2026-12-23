# Zernio::CreateManagedAdsEnrollment201Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **enrollment** | [**ManagedAdsEnrollment**](ManagedAdsEnrollment.md) |  |  |
| **warnings** | [**Array&lt;CreateManagedAdsEnrollment201ResponseWarningsInner&gt;**](CreateManagedAdsEnrollment201ResponseWarningsInner.md) | Applicant-fixable hints from registry, website, and contact checks. These do not independently block submission or approval. VIES-unavailable warnings do not mean the tax ID is invalid. |  |
| **billing_switch** | [**CreateManagedAdsEnrollment201ResponseBillingSwitch**](CreateManagedAdsEnrollment201ResponseBillingSwitch.md) |  | [optional] |
| **next_action** | [**CreateManagedAdsEnrollment201ResponseNextAction**](CreateManagedAdsEnrollment201ResponseNextAction.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreateManagedAdsEnrollment201Response.new(
  enrollment: null,
  warnings: null,
  billing_switch: null,
  next_action: null
)
```

