# Zernio::GetEventsOverview200ResponsePlatformsInnerWarningsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **code** | **String** |  | [optional] |
| **events** | **Integer** | Events affected today. | [optional] |
| **message** | **String** | What happened and how to fix it. | [optional] |
| **fix_url** | **String** | Where to fix it, or &#x60;null&#x60;. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetEventsOverview200ResponsePlatformsInnerWarningsInner.new(
  code: null,
  events: null,
  message: null,
  fix_url: null
)
```

