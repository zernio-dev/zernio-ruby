# Zernio::ReviewPostRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **decision** | **String** | approve schedules the post; reject returns it to draft. |  |
| **comment** | **String** | Optional note for the post author, for example what to change. Stored as metadata.review.comment. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ReviewPostRequest.new(
  decision: null,
  comment: null
)
```

