# Zernio::ConnectQuoraAdsCredentialsRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **access_token** | **String** | The Conversion API token generated in Quora Ads Manager (Conversion API tab, Generate Token). |  |
| **quora_account_id** | **String** | The numeric Quora Ads Account ID, the number after id&#x3D; in the Quora Ads Manager address. |  |
| **name** | **String** | Optional display name for the connection. | [optional] |
| **profile_id** | **String** | Your Zernio profile ID |  |
| **state** | **String** | Optional state passthrough for the connect flow. | [optional] |
| **redirect_url** | **String** | Optional URL to redirect to after a successful connection, echoed back as redirectUrl. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ConnectQuoraAdsCredentialsRequest.new(
  access_token: null,
  quora_account_id: null,
  name: null,
  profile_id: null,
  state: null,
  redirect_url: null
)
```

