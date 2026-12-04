# Zernio::CreateManagedAdsEnrollment201ResponseBillingSwitch

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  | [optional] |
| **mode** | **String** |  | [optional] |
| **migrates_at** | **String** |  | [optional] |
| **switch_url** | **String** |  | [optional] |
| **pricing** | **Hash&lt;String, Object&gt;** | The plan paid today compared with usage-based billing. Null when it cannot be read. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreateManagedAdsEnrollment201ResponseBillingSwitch.new(
  status: null,
  mode: null,
  migrates_at: null,
  switch_url: null,
  pricing: null
)
```

