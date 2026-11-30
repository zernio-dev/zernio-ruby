# Zernio::ConnectChargebeeCredentialsRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **site** | **String** | The Chargebee site name, the part of its URL before .chargebee.com (e.g. acme or acme-test). |  |
| **api_key** | **String** | A Full-Access Chargebee API key for that site. |  |
| **name** | **String** | Optional display name for the account. | [optional] |
| **profile_id** | **String** | Your Zernio profile ID |  |
| **redirect_url** | **String** | Optional URL to redirect to after a successful connection, echoed back as redirectUrl. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ConnectChargebeeCredentialsRequest.new(
  site: null,
  api_key: null,
  name: null,
  profile_id: null,
  redirect_url: null
)
```

