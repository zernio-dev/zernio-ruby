# Zernio::ConnectCustomEndpointCredentials200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  | [optional] |
| **endpoint_id** | **String** | The destination id forwarding rules send to (&#x60;ep_...&#x60;). | [optional] |
| **account_name** | **String** |  | [optional] |
| **signing_secret** | **String** | The secret every request is signed with. | [optional] |
| **redirect_url** | **String** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ConnectCustomEndpointCredentials200Response.new(
  account_id: null,
  endpoint_id: null,
  account_name: null,
  signing_secret: null,
  redirect_url: null
)
```

