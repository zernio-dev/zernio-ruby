# Zernio::GetManagedAdsEnrollment200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **enrollment** | [**ManagedAdsEnrollment**](ManagedAdsEnrollment.md) |  |  |
| **enrollments** | [**Array&lt;ManagedAdsEnrollment&gt;**](ManagedAdsEnrollment.md) |  |  |
| **google_verifications** | [**Array&lt;GetManagedAdsEnrollment200ResponseGoogleVerificationsInner&gt;**](GetManagedAdsEnrollment200ResponseGoogleVerificationsInner.md) |  |  |
| **prefill** | [**GetManagedAdsEnrollment200ResponsePrefill**](GetManagedAdsEnrollment200ResponsePrefill.md) |  |  |
| **pagination** | [**GetManagedAdsEnrollment200ResponsePagination**](GetManagedAdsEnrollment200ResponsePagination.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetManagedAdsEnrollment200Response.new(
  enrollment: null,
  enrollments: null,
  google_verifications: null,
  prefill: null,
  pagination: null
)
```

