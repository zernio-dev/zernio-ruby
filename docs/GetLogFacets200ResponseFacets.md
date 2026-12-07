# Zernio::GetLogFacets200ResponseFacets

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **Hash&lt;String, Integer&gt;** | Logs per status |  |
| **type** | **Hash&lt;String, Integer&gt;** | Logs per log category |  |
| **platform** | **Hash&lt;String, Integer&gt;** | Logs per platform |  |
| **route** | **Hash&lt;String, Integer&gt;** | Most frequent API routes (route pattern to count) |  |
| **route_total** | **Integer** | Distinct routes in the window |  |
| **account** | **Hash&lt;String, Integer&gt;** | Most frequent connected accounts (account ID to count) |  |
| **account_total** | **Integer** | Distinct accounts in the window |  |
| **error** | **Hash&lt;String, Integer&gt;** | Most frequent error messages among failed logs |  |
| **error_total** | **Integer** | Distinct error messages in the window |  |
| **status_code** | **Hash&lt;String, Integer&gt;** | Logs per HTTP status code |  |
| **api_key** | **Hash&lt;String, Integer&gt;** | Most frequent API keys by request count (API key ID to count) |  |
| **api_key_total** | **Integer** | Distinct API keys in the window |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetLogFacets200ResponseFacets.new(
  status: null,
  type: null,
  platform: null,
  route: null,
  route_total: null,
  account: null,
  account_total: null,
  error: null,
  error_total: null,
  status_code: null,
  api_key: null,
  api_key_total: null
)
```

