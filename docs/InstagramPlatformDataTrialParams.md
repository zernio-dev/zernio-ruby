# Zernio::InstagramPlatformDataTrialParams

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **graduation_strategy** | **String** | Needed for a trial: without it the reel is published as a regular reel, with no error. MANUAL (graduate from Instagram app) or SS_PERFORMANCE (Instagram graduates it automatically if it performs well, which shares it with followers without any action from you) | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::InstagramPlatformDataTrialParams.new(
  graduation_strategy: null
)
```

