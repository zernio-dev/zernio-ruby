# Zernio::UpdateImessageSenderRequestContact

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **first_name** | **String** |  |  |
| **last_name** | **String** |  | [optional] |
| **photo_url** | **String** | Square image. The filename in the URL can have at most 64 characters. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateImessageSenderRequestContact.new(
  first_name: null,
  last_name: null,
  photo_url: null
)
```

