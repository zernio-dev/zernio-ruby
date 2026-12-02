# Zernio::ListAccountCallAssets200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **customer_id** | **String** |  | [optional] |
| **call_assets** | [**Array&lt;ListAccountCallAssets200ResponseCallAssetsInner&gt;**](ListAccountCallAssets200ResponseCallAssetsInner.md) |  | [optional] |
| **cached_at** | **Time** | Time of the cached Google read. Null when no cache was used. | [optional] |
| **stale** | **Boolean** | True when exhausted quota required returning the last successful read. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ListAccountCallAssets200Response.new(
  customer_id: null,
  call_assets: null,
  cached_at: null,
  stale: null
)
```

