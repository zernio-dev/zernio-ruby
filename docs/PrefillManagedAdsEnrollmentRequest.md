# Zernio::PrefillManagedAdsEnrollmentRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **country** | **String** | Two-letter country code. |  |
| **vat_id** | **String** | An EU VAT number. | [optional] |
| **company_number** | **String** | UK only: the Companies House company number. | [optional] |
| **website** | **String** | The website your ads link to, to check it. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::PrefillManagedAdsEnrollmentRequest.new(
  country: null,
  vat_id: null,
  company_number: null,
  website: null
)
```

