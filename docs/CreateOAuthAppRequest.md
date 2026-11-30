# Zernio::CreateOAuthAppRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **platform** | **String** | One of the platforms listed in &#x60;platforms&#x60; of GET /v1/connect/oauth-apps. |  |
| **label** | **String** |  |  |
| **client_id** | **String** |  |  |
| **client_secret** | **String** |  |  |
| **meta_app_id** | **String** | Instagram only: the numeric ID of the Meta app your Instagram app lives in. Zernio uses it with &#x60;metaAppSecret&#x60; to register the webhook. Send both or neither. | [optional] |
| **meta_app_secret** | **String** | Instagram only: the secret of that Meta app. Never returned. | [optional] |
| **slack_signing_secret** | **String** | Slack only: the signing secret from the app&#39;s Basic Information page. Needed to receive events from your Slack app; any other platform is a 400. | [optional] |
| **scope_areas** | **Array&lt;String&gt;** | Areas this app requests. Defaults to every area the platform supports; an area the platform cannot request separately is a 400. | [optional] |
| **callback_on_connect_domain** | **Boolean** | Put the OAuth callback on your active connect domain, so the platform can verify your brand. Allow the returned &#x60;redirectUri&#x60; in your app&#39;s settings. | [optional][default to false] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreateOAuthAppRequest.new(
  platform: null,
  label: null,
  client_id: null,
  client_secret: null,
  meta_app_id: null,
  meta_app_secret: null,
  slack_signing_secret: null,
  scope_areas: null,
  callback_on_connect_domain: null
)
```

