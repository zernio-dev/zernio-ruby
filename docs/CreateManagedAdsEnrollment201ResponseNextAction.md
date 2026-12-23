# Zernio::CreateManagedAdsEnrollment201ResponseNextAction

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | Action needed so the ad account opens straight away on approval. |  |
| **url** | **String** | Hosted Zernio Billing funding link. Expires after 24 hours, is bound to this enrollment and billing owner, and accepts one top-up attempt. |  |
| **reason** | **String** | Plain-English explanation of why funding is needed and the refund-if-not-approved guarantee. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreateManagedAdsEnrollment201ResponseNextAction.new(
  type: null,
  url: null,
  reason: null
)
```

