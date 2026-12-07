# Zernio::LogsApi

All URIs are relative to *https://zernio.com/api*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**export_logs**](LogsApi.md#export_logs) | **GET** /v1/logs/export | Export activity logs |
| [**get_log_facets**](LogsApi.md#get_log_facets) | **GET** /v1/logs/facets | Count activity logs by field value |
| [**get_log_histogram**](LogsApi.md#get_log_histogram) | **GET** /v1/logs/histogram | Count activity logs over time |
| [**list_logs**](LogsApi.md#list_logs) | **GET** /v1/logs | List activity logs |


## export_logs

> String export_logs(opts)

Export activity logs

Downloads the logs matching the filters as one file, up to 5,000 rows, newest first. `format` picks NDJSON (one JSON log per line, the default), CSV or a JSON array. The response carries `Content-Disposition: attachment` with a `logs-<timestamp>.<ext>` filename.  Rows have the fields of `GET /v1/logs` items. CSV columns are the fields that hold a value in at least one row; object values are written as JSON.  Filters take the values of `GET /v1/logs`. `type`, `status` and `platform` also take a comma-separated list, and a value prefixed with `!` excludes it (`!messaging`). A restricted API key only exports the log types its resource groups allow.  Unknown query parameters are rejected with 400. Legacy aliases remain accepted: `account_id`, `status_code`, `api_key_id` and `include_read_receipts`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::LogsApi.new
opts = {
  format: 'ndjson', # String | File format
  type: 'type_example', # String | Log category, as on `GET /v1/logs`. `all` exports every category.
  status: 'status_example', # String | Filter by status
  platform: 'platform_example', # String | Filter by platform
  search: 'search_example', # String | Free-text search across log fields
  days: 56, # Integer | Number of days to look back (max 90)
  from: Time.parse('2013-10-20T19:20:30+01:00'), # Time | Precise start instant (ISO 8601); narrows within the day range
  to: Time.parse('2013-10-20T19:20:30+01:00'), # Time | Precise end instant (ISO 8601)
  route: 'route_example', # String | Filter API request logs by route pattern (e.g. /v1/posts/{postId})
  error: 'error_example', # String | Filter failed logs by error message
  account_id: 'account_id_example', # String | Filter by connected account ID
  status_code: 'status_code_example', # String | Filter by exact HTTP status code (api_request logs)
  api_key_id: 'api_key_id_example', # String | Filter by the API key that made the request (api_request logs)
  include_read_receipts: true # Boolean | Include message.read / message.delivered events (hidden by default for messaging logs)
}

begin
  # Export activity logs
  result = api_instance.export_logs(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling LogsApi->export_logs: #{e}"
end
```

#### Using the export_logs_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(String, Integer, Hash)> export_logs_with_http_info(opts)

```ruby
begin
  # Export activity logs
  data, status_code, headers = api_instance.export_logs_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => String
rescue Zernio::ApiError => e
  puts "Error when calling LogsApi->export_logs_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **format** | **String** | File format | [optional][default to &#39;ndjson&#39;] |
| **type** | **String** | Log category, as on &#x60;GET /v1/logs&#x60;. &#x60;all&#x60; exports every category. | [optional][default to &#39;all&#39;] |
| **status** | **String** | Filter by status | [optional] |
| **platform** | **String** | Filter by platform | [optional] |
| **search** | **String** | Free-text search across log fields | [optional] |
| **days** | **Integer** | Number of days to look back (max 90) | [optional][default to 7] |
| **from** | **Time** | Precise start instant (ISO 8601); narrows within the day range | [optional] |
| **to** | **Time** | Precise end instant (ISO 8601) | [optional] |
| **route** | **String** | Filter API request logs by route pattern (e.g. /v1/posts/{postId}) | [optional] |
| **error** | **String** | Filter failed logs by error message | [optional] |
| **account_id** | **String** | Filter by connected account ID | [optional] |
| **status_code** | **String** | Filter by exact HTTP status code (api_request logs) | [optional] |
| **api_key_id** | **String** | Filter by the API key that made the request (api_request logs) | [optional] |
| **include_read_receipts** | **Boolean** | Include message.read / message.delivered events (hidden by default for messaging logs) | [optional][default to false] |

### Return type

**String**

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/x-ndjson, text/csv, application/json


## get_log_facets

> <GetLogFacets200Response> get_log_facets(opts)

Count activity logs by field value

Counts the logs of the last `days` days per value of each filter of `GET /v1/logs` (status, type, platform, route, account, error, status code, API key), across every log type, with readable names for the accounts and API keys counted. Use the values to build `GET /v1/logs` filters.  Route, account, error and API key list the most frequent values only; their `*Total` field says how many distinct values the window holds. A restricted API key only counts the log types its resource groups allow.  Unknown query parameters are rejected with 400. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::LogsApi.new
opts = {
  days: 56, # Integer | Number of days to look back (max 90)
  from: Time.parse('2013-10-20T19:20:30+01:00'), # Time | Precise start instant (ISO 8601); narrows within the day range
  search: 'search_example', # String | Free-text search across log fields
  include_read_receipts: true # Boolean | Include message.read / message.delivered events (hidden by default for messaging logs)
}

begin
  # Count activity logs by field value
  result = api_instance.get_log_facets(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling LogsApi->get_log_facets: #{e}"
end
```

#### Using the get_log_facets_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetLogFacets200Response>, Integer, Hash)> get_log_facets_with_http_info(opts)

```ruby
begin
  # Count activity logs by field value
  data, status_code, headers = api_instance.get_log_facets_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetLogFacets200Response>
rescue Zernio::ApiError => e
  puts "Error when calling LogsApi->get_log_facets_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **days** | **Integer** | Number of days to look back (max 90) | [optional][default to 7] |
| **from** | **Time** | Precise start instant (ISO 8601); narrows within the day range | [optional] |
| **search** | **String** | Free-text search across log fields | [optional] |
| **include_read_receipts** | **Boolean** | Include message.read / message.delivered events (hidden by default for messaging logs) | [optional][default to false] |

### Return type

[**GetLogFacets200Response**](GetLogFacets200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_log_histogram

> <GetWebhookLogHistogram200Response> get_log_histogram(opts)

Count activity logs over time

The logs matching the filters in time buckets of `bucketSeconds`, oldest first, with how many failed.  Filters take the values of `GET /v1/logs`; `type`, `status` and `platform` also take a comma-separated list, and a value prefixed with `!` excludes it. A restricted API key only counts the log types its resource groups allow.  Unknown query parameters are rejected with 400. Legacy aliases remain accepted: `account_id`, `status_code`, `api_key_id`, `include_read_receipts` and `bucket_seconds`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::LogsApi.new
opts = {
  type: 'type_example', # String | Log category, as on `GET /v1/logs`. `all` counts every category.
  status: 'status_example', # String | Filter by status
  platform: 'platform_example', # String | Filter by platform
  days: 56, # Integer | Number of days to look back (max 90)
  bucket_seconds: 56, # Integer | Bucket width in seconds (minimum 60; 3600 is hourly)
  from: Time.parse('2013-10-20T19:20:30+01:00'), # Time | Precise start instant (ISO 8601); narrows within the day range
  to: Time.parse('2013-10-20T19:20:30+01:00'), # Time | Precise end instant (ISO 8601)
  route: 'route_example', # String | Filter API request logs by route pattern (e.g. /v1/posts/{postId})
  error: 'error_example', # String | Filter failed logs by error message
  account_id: 'account_id_example', # String | Filter by connected account ID
  status_code: 'status_code_example', # String | Filter by exact HTTP status code (api_request logs)
  api_key_id: 'api_key_id_example', # String | Filter by the API key that made the request (api_request logs)
  include_read_receipts: true # Boolean | Include message.read / message.delivered events (hidden by default for messaging logs)
}

begin
  # Count activity logs over time
  result = api_instance.get_log_histogram(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling LogsApi->get_log_histogram: #{e}"
end
```

#### Using the get_log_histogram_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWebhookLogHistogram200Response>, Integer, Hash)> get_log_histogram_with_http_info(opts)

```ruby
begin
  # Count activity logs over time
  data, status_code, headers = api_instance.get_log_histogram_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWebhookLogHistogram200Response>
rescue Zernio::ApiError => e
  puts "Error when calling LogsApi->get_log_histogram_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | Log category, as on &#x60;GET /v1/logs&#x60;. &#x60;all&#x60; counts every category. | [optional][default to &#39;all&#39;] |
| **status** | **String** | Filter by status | [optional] |
| **platform** | **String** | Filter by platform | [optional] |
| **days** | **Integer** | Number of days to look back (max 90) | [optional][default to 7] |
| **bucket_seconds** | **Integer** | Bucket width in seconds (minimum 60; 3600 is hourly) | [optional][default to 3600] |
| **from** | **Time** | Precise start instant (ISO 8601); narrows within the day range | [optional] |
| **to** | **Time** | Precise end instant (ISO 8601) | [optional] |
| **route** | **String** | Filter API request logs by route pattern (e.g. /v1/posts/{postId}) | [optional] |
| **error** | **String** | Filter failed logs by error message | [optional] |
| **account_id** | **String** | Filter by connected account ID | [optional] |
| **status_code** | **String** | Filter by exact HTTP status code (api_request logs) | [optional] |
| **api_key_id** | **String** | Filter by the API key that made the request (api_request logs) | [optional] |
| **include_read_receipts** | **Boolean** | Include message.read / message.delivered events (hidden by default for messaging logs) | [optional][default to false] |

### Return type

[**GetWebhookLogHistogram200Response**](GetWebhookLogHistogram200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_logs

> <ListLogs200Response> list_logs(opts)

List activity logs

Unified logs endpoint. Returns logs for publishing, connections, webhooks, and messaging. Filter by type, platform, status, and time range. Logs are retained for 90 days. Legacy query aliases remain accepted: `account_id` for `accountId`, `request_id` for `requestId`, `status_code` for `statusCode`, `api_key_id` for `apiKeyId`, and `include_read_receipts` for `includeReadReceipts`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::LogsApi.new
opts = {
  type: 'all', # String | Log category to query. Use `all` for the unified view across every category, or `api_request` for your API request logs (method, path, status, latency). 
  status: 'success', # String | Filter by status
  platform: 'tiktok', # String | Filter by platform
  action: 'action_example', # String | Filter by action (e.g., post.published, message.sent, message.media_download_failed, account.connected, webhook.delivered)
  search: 'search_example', # String | Free-text search across log fields
  days: 56, # Integer | Number of days to look back (max 90)
  limit: 56, # Integer | Maximum number of logs to return (max 100)
  skip: 56, # Integer | Number of logs to skip (for pagination)
  account_id: 'account_id_example', # String | Filter by connected account ID
  event: 'event_example', # String | Filter webhook logs by event (e.g. post.published, message.received)
  request_id: 'request_id_example', # String | Correlation ID. Returns every log spawned by a single API request
  from: Time.parse('2013-10-20T19:20:30+01:00'), # Time | Precise start instant (ISO 8601); narrows within the day range
  to: Time.parse('2013-10-20T19:20:30+01:00'), # Time | Precise end instant (ISO 8601)
  status_code: 56, # Integer | Filter by exact HTTP status code (api_request logs)
  api_key_id: 'api_key_id_example', # String | Filter by the API key that made the request (api_request logs)
  profile_id: 'profile_id_example', # String | Filter by profile: every log type carries the profile it belongs to, and an API request log carries the profileId the call named
  include_read_receipts: true # Boolean | Include message.read / message.delivered events (hidden by default for messaging logs)
}

begin
  # List activity logs
  result = api_instance.list_logs(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling LogsApi->list_logs: #{e}"
end
```

#### Using the list_logs_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListLogs200Response>, Integer, Hash)> list_logs_with_http_info(opts)

```ruby
begin
  # List activity logs
  data, status_code, headers = api_instance.list_logs_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListLogs200Response>
rescue Zernio::ApiError => e
  puts "Error when calling LogsApi->list_logs_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | Log category to query. Use &#x60;all&#x60; for the unified view across every category, or &#x60;api_request&#x60; for your API request logs (method, path, status, latency).  | [optional][default to &#39;publishing&#39;] |
| **status** | **String** | Filter by status | [optional] |
| **platform** | **String** | Filter by platform | [optional] |
| **action** | **String** | Filter by action (e.g., post.published, message.sent, message.media_download_failed, account.connected, webhook.delivered) | [optional] |
| **search** | **String** | Free-text search across log fields | [optional] |
| **days** | **Integer** | Number of days to look back (max 90) | [optional][default to 90] |
| **limit** | **Integer** | Maximum number of logs to return (max 100) | [optional][default to 50] |
| **skip** | **Integer** | Number of logs to skip (for pagination) | [optional][default to 0] |
| **account_id** | **String** | Filter by connected account ID | [optional] |
| **event** | **String** | Filter webhook logs by event (e.g. post.published, message.received) | [optional] |
| **request_id** | **String** | Correlation ID. Returns every log spawned by a single API request | [optional] |
| **from** | **Time** | Precise start instant (ISO 8601); narrows within the day range | [optional] |
| **to** | **Time** | Precise end instant (ISO 8601) | [optional] |
| **status_code** | **Integer** | Filter by exact HTTP status code (api_request logs) | [optional] |
| **api_key_id** | **String** | Filter by the API key that made the request (api_request logs) | [optional] |
| **profile_id** | **String** | Filter by profile: every log type carries the profile it belongs to, and an API request log carries the profileId the call named | [optional] |
| **include_read_receipts** | **Boolean** | Include message.read / message.delivered events (hidden by default for messaging logs) | [optional][default to false] |

### Return type

[**ListLogs200Response**](ListLogs200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

