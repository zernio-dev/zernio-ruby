# Zernio::InstallTrackingSiteWithTagManagerRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **store_account_id** | **String** | A Google Tag Manager account connected to the site&#39;s profile. |  |
| **tag_manager_container** | **String** | The container, as &#x60;accounts/{accountId}/containers/{containerId}&#x60; (&#x60;path&#x60; from the containers list). |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::InstallTrackingSiteWithTagManagerRequest.new(
  store_account_id: null,
  tag_manager_container: null
)
```

