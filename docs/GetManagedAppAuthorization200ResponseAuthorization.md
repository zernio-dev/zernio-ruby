# Zernio::GetManagedAppAuthorization200ResponseAuthorization

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ready** | **Boolean** |  |  |
| **app_id** | **String** |  |  |
| **ad_account_id** | **String** | The id to paste, without the &#x60;act_&#x60; prefix. |  |
| **settings_url** | **String** | The app&#39;s Advanced settings in Meta for Developers. |  |
| **steps** | **Array&lt;String&gt;** |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetManagedAppAuthorization200ResponseAuthorization.new(
  ready: null,
  app_id: null,
  ad_account_id: null,
  settings_url: null,
  steps: null
)
```

