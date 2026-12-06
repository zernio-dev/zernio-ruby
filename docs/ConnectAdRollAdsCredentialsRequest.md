# Zernio::ConnectAdRollAdsCredentialsRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **access_token** | **String** | The Server Access Token your AdRoll account manager issued for the Conversions and Events API. |  |
| **advertisable_eid** | **String** | The Advertisable EID (&#x60;adroll_adv_id&#x60; in your AdRoll Pixel code), upper-case letters and digits. |  |
| **pixel_eid** | **String** | The Pixel EID (&#x60;adroll_pix_id&#x60; in your AdRoll Pixel code), upper-case letters and digits. |  |
| **name** | **String** | Optional display name for the connection. | [optional] |
| **profile_id** | **String** | Your Zernio profile ID |  |
| **state** | **String** | Optional state passthrough for the connect flow. | [optional] |
| **redirect_url** | **String** | Optional URL to redirect to after a successful connection, echoed back as redirectUrl. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ConnectAdRollAdsCredentialsRequest.new(
  access_token: null,
  advertisable_eid: null,
  pixel_eid: null,
  name: null,
  profile_id: null,
  state: null,
  redirect_url: null
)
```

