# Zernio::TrackingSiteInstall

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **method** | **String** | How the tag is installed. &#x60;snippet&#x60; means you paste it; &#x60;googletagmanager&#x60; means it is published in a Google Tag Manager container. | [optional] |
| **store_account_id** | **String** |  | [optional] |
| **tag_manager_container** | **String** | The Google Tag Manager container the tag is published in (&#x60;accounts/{id}/containers/{id}&#x60;), when installed through Tag Manager. | [optional] |
| **snippet** | **String** | The script tag to paste, already pointing at the custom subdomain once it is active. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::TrackingSiteInstall.new(
  method: null,
  store_account_id: null,
  tag_manager_container: null,
  snippet: null
)
```

