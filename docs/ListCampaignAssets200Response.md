# Zernio::ListCampaignAssets200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **campaign_id** | **String** |  | [optional] |
| **sitelinks** | [**Array&lt;ListCampaignAssets200ResponseSitelinksInner&gt;**](ListCampaignAssets200ResponseSitelinksInner.md) |  | [optional] |
| **callouts** | [**Array&lt;ListCampaignAssets200ResponseCalloutsInner&gt;**](ListCampaignAssets200ResponseCalloutsInner.md) |  | [optional] |
| **structured_snippets** | [**Array&lt;ListCampaignAssets200ResponseStructuredSnippetsInner&gt;**](ListCampaignAssets200ResponseStructuredSnippetsInner.md) |  | [optional] |
| **call_assets** | [**Array&lt;ListCampaignAssets200ResponseCallAssetsInner&gt;**](ListCampaignAssets200ResponseCallAssetsInner.md) |  | [optional] |
| **images** | [**Array&lt;ListCampaignAssets200ResponseImagesInner&gt;**](ListCampaignAssets200ResponseImagesInner.md) |  | [optional] |
| **business_names** | [**Array&lt;ListCampaignAssets200ResponseBusinessNamesInner&gt;**](ListCampaignAssets200ResponseBusinessNamesInner.md) | The campaign&#39;s business name (Search), with its approval. Usually one. | [optional] |
| **business_logos** | [**Array&lt;ListCampaignAssets200ResponseBusinessLogosInner&gt;**](ListCampaignAssets200ResponseBusinessLogosInner.md) | The campaign&#39;s business logo (Search), with its approval. Usually one. | [optional] |
| **other_assets** | [**Array&lt;ListCampaignAssets200ResponseOtherAssetsInner&gt;**](ListCampaignAssets200ResponseOtherAssetsInner.md) | Every other linked asset, such as logos or promotions Google added automatically. Detach one with DELETE using its campaignAssetResourceName. | [optional] |
| **cached_at** | **Time** | Time of the cached Google read. Null when no cache was used. | [optional] |
| **stale** | **Boolean** | True when exhausted quota required returning the last successful read. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ListCampaignAssets200Response.new(
  campaign_id: null,
  sitelinks: null,
  callouts: null,
  structured_snippets: null,
  call_assets: null,
  images: null,
  business_names: null,
  business_logos: null,
  other_assets: null,
  cached_at: null,
  stale: null
)
```

