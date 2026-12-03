# Zernio::UpdateFacebookPageImagesRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **picture_url** | **String** | Public http(s) URL of the new profile picture. Square images of at least 180x180 work best. | [optional] |
| **cover_url** | **String** | Public http(s) URL of the new cover photo. Facebook recommends 851x315 or larger. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateFacebookPageImagesRequest.new(
  picture_url: null,
  cover_url: null
)
```

