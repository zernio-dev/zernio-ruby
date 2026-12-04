# Zernio::ConnectCriteoAdsCredentialsRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **criteo_partner_id** | **String** | Criteo partner id, digits only: the account your OneTag sets. |  |
| **name** | **String** | Optional display name for the partner. | [optional] |
| **profile_id** | **String** | Your Zernio profile ID |  |
| **state** | **String** | Optional state passthrough for the connect flow. | [optional] |
| **redirect_url** | **String** | Optional URL to redirect to after a successful connection, echoed back as redirectUrl. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ConnectCriteoAdsCredentialsRequest.new(
  criteo_partner_id: null,
  name: null,
  profile_id: null,
  state: null,
  redirect_url: null
)
```

