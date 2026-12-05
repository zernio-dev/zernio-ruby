# Zernio::ConnectTaboolaAdsCredentials200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  | [optional] |
| **taboola_account_id** | **String** |  | [optional] |
| **account_name** | **String** |  | [optional] |
| **syncs_metrics** | **Boolean** | Whether the connection holds Backstage API credentials, so its campaign results sync into the ads analytics. | [optional] |
| **redirect_url** | **String** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ConnectTaboolaAdsCredentials200Response.new(
  account_id: null,
  taboola_account_id: null,
  account_name: null,
  syncs_metrics: null,
  redirect_url: null
)
```

