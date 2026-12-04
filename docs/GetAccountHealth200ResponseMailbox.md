# Zernio::GetAccountHealth200ResponseMailbox

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  | [optional] |
| **reason** | **String** |  | [optional] |
| **message** | **String** |  | [optional] |
| **detected_at** | **Time** | When the provider last answered that the mailbox is unavailable. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetAccountHealth200ResponseMailbox.new(
  status: null,
  reason: null,
  message: null,
  detected_at: null
)
```

