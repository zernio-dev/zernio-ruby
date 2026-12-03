# Zernio::ListCampaignAssets200ResponseOtherAssetsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **asset_resource_name** | **String** |  | [optional] |
| **asset_id** | **String** |  | [optional] |
| **field_type** | **String** | Google Ads AssetFieldType of the link, e.g. LOGO or PROMOTION. | [optional] |
| **asset_type** | **String** | Google Ads AssetType, e.g. IMAGE or PROMOTION. | [optional] |
| **name** | **String** |  | [optional] |
| **text** | **String** | Text of a text asset. Null for other asset types. | [optional] |
| **image_url** | **String** | Google-hosted copy of an image asset. Null for other asset types. | [optional] |
| **campaign_asset_resource_name** | **String** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ListCampaignAssets200ResponseOtherAssetsInner.new(
  asset_resource_name: null,
  asset_id: null,
  field_type: null,
  asset_type: null,
  name: null,
  text: null,
  image_url: null,
  campaign_asset_resource_name: null
)
```

