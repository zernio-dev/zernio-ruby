# Zernio::OwnedPhoneNumberSmsInboundWhileOff

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **last_at** | **Time** | When the last such text arrived. | [optional] |
| **count** | **Integer** | How many arrived since SMS was last turned off. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::OwnedPhoneNumberSmsInboundWhileOff.new(
  last_at: null,
  count: null
)
```

