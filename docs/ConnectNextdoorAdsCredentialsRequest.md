# Zernio::ConnectNextdoorAdsCredentialsRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **access_token** | **String** | The Conversions API access token generated in Nextdoor Ads Manager (Business Settings, Ads API, Generate token). |  |
| **nextdoor_pixel_id** | **String** | The ID of the Nextdoor pixel the events belong to, from Assets, Pixels in Nextdoor Ads Manager. |  |
| **name** | **String** | Optional display name for the connection. | [optional] |
| **profile_id** | **String** | Your Zernio profile ID |  |
| **state** | **String** | Optional state passthrough for the connect flow. | [optional] |
| **redirect_url** | **String** | Optional URL to redirect to after a successful connection, echoed back as redirectUrl. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ConnectNextdoorAdsCredentialsRequest.new(
  access_token: null,
  nextdoor_pixel_id: null,
  name: null,
  profile_id: null,
  state: null,
  redirect_url: null
)
```

