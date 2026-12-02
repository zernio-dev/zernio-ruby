# Zernio::UpdateAccountCallAssetsRequestUpdatesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **asset_resource_name** | **String** | Asset resource name returned by a list operation. Must belong to the selected customer. |  |
| **call_asset** | [**GoogleCallAsset**](GoogleCallAsset.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateAccountCallAssetsRequestUpdatesInner.new(
  asset_resource_name: null,
  call_asset: null
)
```

