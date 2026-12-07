# Zernio::AdFieldsCreativeAssets

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **marketing_images** | [**Array&lt;AdFieldsCreativeAssetsMarketingImagesInner&gt;**](AdFieldsCreativeAssetsMarketingImagesInner.md) | Landscape (1.91:1) marketing images. The first item matches &#x60;assetResourceName&#x60;. | [optional] |
| **square_marketing_images** | [**Array&lt;AdFieldsCreativeAssetsSquareMarketingImagesInner&gt;**](AdFieldsCreativeAssetsSquareMarketingImagesInner.md) | Square (1:1) marketing images. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::AdFieldsCreativeAssets.new(
  marketing_images: null,
  square_marketing_images: null
)
```

