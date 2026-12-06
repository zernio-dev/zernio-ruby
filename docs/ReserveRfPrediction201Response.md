# Zernio::ReserveRfPrediction201Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ad_account_id** | **String** |  | [optional] |
| **prediction** | [**RfPrediction**](RfPrediction.md) |  | [optional] |
| **warnings** | **Array&lt;String&gt;** | Present only when the reserve succeeded but its details could not be read back from Meta. &#x60;prediction&#x60; then holds only &#x60;predictionId&#x60;: the reservation exists, so use it or release it with DELETE. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ReserveRfPrediction201Response.new(
  ad_account_id: null,
  prediction: null,
  warnings: null
)
```

