# Zernio::ConnectCustomEndpointCredentialsRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **url** | **String** | The https URL the conversions are POSTed to, on port 443 (or 8443). No user or password in it. |  |
| **headers** | **Hash&lt;String, String&gt;** | Headers sent with every request, such as &#x60;Authorization: Bearer &lt;token&gt;&#x60; or &#x60;X-Api-Key&#x60;. Stored encrypted. &#x60;Content-Type&#x60;, &#x60;User-Agent&#x60;, &#x60;Host&#x60; and the &#x60;webhook-*&#x60; headers are set by Zernio and cannot be replaced. | [optional] |
| **signing_secret** | **String** | The secret requests are signed with: &#x60;whsec_&#x60; and 24 to 64 base64-encoded bytes, the Standard Webhooks format. Leave it out to keep the endpoint&#39;s current one, or to have Zernio make one. | [optional] |
| **name** | **String** | Optional display name. Defaults to the URL&#39;s host. | [optional] |
| **profile_id** | **String** | Your Zernio profile ID |  |
| **state** | **String** | Optional state passthrough for the connect flow. | [optional] |
| **redirect_url** | **String** | Optional URL to redirect to after a successful connection, echoed back as redirectUrl. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ConnectCustomEndpointCredentialsRequest.new(
  url: null,
  headers: null,
  signing_secret: null,
  name: null,
  profile_id: null,
  state: null,
  redirect_url: null
)
```

