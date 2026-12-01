# Zernio::SendConversions200ResponseQueuedInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **event_index** | **Integer** | Index into the submitted events array. | [optional] |
| **event_id** | **String** |  | [optional] |
| **message** | **String** |  | [optional] |
| **code** | [**SendConversions200ResponseQueuedInnerCode**](SendConversions200ResponseQueuedInnerCode.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::SendConversions200ResponseQueuedInner.new(
  event_index: null,
  event_id: null,
  message: null,
  code: null
)
```

