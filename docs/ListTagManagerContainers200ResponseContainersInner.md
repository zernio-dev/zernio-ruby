# Zernio::ListTagManagerContainers200ResponseContainersInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **path** | **String** | &#x60;accounts/{accountId}/containers/{containerId}&#x60;, the value &#x60;tagManagerContainer&#x60; takes. |  |
| **account_name** | **String** | The Tag Manager account the container is in. |  |
| **name** | **String** |  |  |
| **public_id** | **String** | The &#x60;GTM-XXXX&#x60; id the site loads. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ListTagManagerContainers200ResponseContainersInner.new(
  path: null,
  account_name: null,
  name: null,
  public_id: null
)
```

