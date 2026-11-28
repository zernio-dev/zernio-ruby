# Zernio::ConnectMailchimpCredentialsRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **api_key** | **String** | Mailchimp API key, ending with its data center (e.g. -us6). |  |
| **name** | **String** | Optional display name for the account. | [optional] |
| **profile_id** | **String** | Your Zernio profile ID |  |
| **state** | **String** | Optional state passthrough for the connect flow. | [optional] |
| **redirect_url** | **String** | Optional URL to redirect to after a successful connection, echoed back as redirectUrl. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ConnectMailchimpCredentialsRequest.new(
  api_key: null,
  name: null,
  profile_id: null,
  state: null,
  redirect_url: null
)
```

