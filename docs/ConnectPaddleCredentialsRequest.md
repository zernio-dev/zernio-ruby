# Zernio::ConnectPaddleCredentialsRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **api_key** | **String** | Paddle Billing API key, starting with pdl_live_apikey_ (live) or pdl_sdbx_apikey_ (sandbox). |  |
| **name** | **String** | Optional display name for the account. | [optional] |
| **profile_id** | **String** | Your Zernio profile ID |  |
| **redirect_url** | **String** | Optional URL to redirect to after a successful connection, echoed back as redirectUrl. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ConnectPaddleCredentialsRequest.new(
  api_key: null,
  name: null,
  profile_id: null,
  redirect_url: null
)
```

