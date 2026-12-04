# Zernio::OpenedManagedAdAccountConversions

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **state** | **String** |  | [optional] |
| **automatic** | **Boolean** |  | [optional] |
| **destinations** | [**Array&lt;OpenedManagedAdAccountConversionsDestinationsInner&gt;**](OpenedManagedAdAccountConversionsDestinationsInner.md) |  | [optional] |
| **reason** | **String** | With &#x60;not_connected&#x60;: why. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::OpenedManagedAdAccountConversions.new(
  state: null,
  automatic: null,
  destinations: null,
  reason: null
)
```

