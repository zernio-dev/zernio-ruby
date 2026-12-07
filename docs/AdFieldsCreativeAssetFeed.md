# Zernio::AdFieldsCreativeAssetFeed

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **optimization_type** | **String** | Meta &#x60;optimization_type&#x60;, e.g. PLACEMENT, LANGUAGE or REGULAR (dynamic creative). | [optional] |
| **images** | [**Array&lt;AdFieldsCreativeAssetFeedImagesInner&gt;**](AdFieldsCreativeAssetFeedImagesInner.md) |  | [optional] |
| **videos** | [**Array&lt;AdFieldsCreativeAssetFeedVideosInner&gt;**](AdFieldsCreativeAssetFeedVideosInner.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::AdFieldsCreativeAssetFeed.new(
  optimization_type: null,
  images: null,
  videos: null
)
```

