# Zernio::OpenedManagedAdAccount

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **state** | **String** |  |  |
| **account** | [**OpenedManagedAdAccountAccount**](OpenedManagedAdAccountAccount.md) |  |  |
| **managed_by_zernio** | **Boolean** | Always true. |  |
| **conversions** | [**OpenedManagedAdAccountConversions**](OpenedManagedAdAccountConversions.md) |  | [optional] |
| **waiting_for** | **String** | &#x60;enrollment&#x60;: the workspace&#39;s application is not approved yet. &#x60;funding&#x60;: the request is saved. Add the amount in &#x60;message&#x60; to open the account automatically. &#x60;capacity&#x60;: queued, nothing needed now. &#x60;provisioning&#x60;: being created, usually minutes.  Without enough balance, &#x60;capacity&#x60; can change to &#x60;funding&#x60; when its turn comes. | [optional] |
| **taking_longer** | **Boolean** | True when opening takes longer than usual; &#x60;message&#x60; says so. | [optional] |
| **message** | **String** | The sentence to show. | [optional] |
| **enrollment** | [**OpenedManagedAdAccountEnrollment**](OpenedManagedAdAccountEnrollment.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::OpenedManagedAdAccount.new(
  state: null,
  account: null,
  managed_by_zernio: null,
  conversions: null,
  waiting_for: null,
  taking_longer: null,
  message: null,
  enrollment: null
)
```

