# Zernio::ManagedAdsEnrollmentDnsProof

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **domain** | **String** | The business domain to add the TXT record to. |  |
| **token** | **String** | The exact DNS TXT record value to add. |  |
| **expires_at** | **Time** | When the 72-hour verification window ends. |  |
| **verified_at** | **Time** | When the TXT record was verified, or null while waiting. |  |
| **checked_at** | **Time** | When Zernio last checked DNS for this record, or null before the first check. |  |
| **lookup_failed** | **Boolean** | True when the last DNS lookup hit a temporary resolver error instead of a missing record. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ManagedAdsEnrollmentDnsProof.new(
  domain: null,
  token: null,
  expires_at: null,
  verified_at: null,
  checked_at: null,
  lookup_failed: null
)
```

