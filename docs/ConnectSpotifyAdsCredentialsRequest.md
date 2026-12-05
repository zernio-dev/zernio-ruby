# Zernio::ConnectSpotifyAdsCredentialsRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **access_token** | **String** | The Conversions API access token generated for this connection in Spotify Ads Manager. Not the Ads API OAuth token. |  |
| **spotify_connection_id** | **String** | The Connection ID from View Conversions API Instructions in Spotify Ads Manager, a UUID. |  |
| **name** | **String** | Optional display name for the connection. | [optional] |
| **profile_id** | **String** | Your Zernio profile ID |  |
| **state** | **String** | Optional state passthrough for the connect flow. | [optional] |
| **redirect_url** | **String** | Optional URL to redirect to after a successful connection, echoed back as redirectUrl. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ConnectSpotifyAdsCredentialsRequest.new(
  access_token: null,
  spotify_connection_id: null,
  name: null,
  profile_id: null,
  state: null,
  redirect_url: null
)
```

