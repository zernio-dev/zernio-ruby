# Zernio::AttachCampaignAssets201Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **campaign_id** | **String** |  | [optional] |
| **sitelink_asset_resource_names** | **Array&lt;String&gt;** |  | [optional] |
| **callout_asset_resource_names** | **Array&lt;String&gt;** |  | [optional] |
| **structured_snippet_asset_resource_names** | **Array&lt;String&gt;** |  | [optional] |
| **call_asset_resource_names** | **Array&lt;String&gt;** |  | [optional] |
| **image_asset_resource_names** | **Array&lt;String&gt;** |  | [optional] |
| **business_name_asset_resource_name** | **String** | Present when the business name was attached. | [optional] |
| **business_logo_asset_resource_name** | **String** | Present when the business logo was attached. | [optional] |
| **warnings** | **Array&lt;String&gt;** | A business name or logo Google refused, while the rest of the request was attached. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::AttachCampaignAssets201Response.new(
  campaign_id: null,
  sitelink_asset_resource_names: null,
  callout_asset_resource_names: null,
  structured_snippet_asset_resource_names: null,
  call_asset_resource_names: null,
  image_asset_resource_names: null,
  business_name_asset_resource_name: null,
  business_logo_asset_resource_name: null,
  warnings: null
)
```

