# Zernio::TriggerApiCallWorkflow201Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **execution_id** | **String** |  |  |
| **warnings** | [**Array&lt;TriggerApiCallWorkflow201ResponseWarningsInner&gt;**](TriggerApiCallWorkflow201ResponseWarningsInner.md) | Present only when the run&#39;s messages will likely fail, for example outside Meta&#39;s 24-hour messaging window. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::TriggerApiCallWorkflow201Response.new(
  execution_id: null,
  warnings: null
)
```

