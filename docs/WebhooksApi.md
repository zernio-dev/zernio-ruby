# Zernio::WebhooksApi

All URIs are relative to *https://zernio.com/api*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_webhook_settings**](WebhooksApi.md#create_webhook_settings) | **POST** /v1/webhooks/settings | Create webhook |
| [**delete_webhook_settings**](WebhooksApi.md#delete_webhook_settings) | **DELETE** /v1/webhooks/settings | Delete webhook |
| [**get_webhook_delivery_stats**](WebhooksApi.md#get_webhook_delivery_stats) | **GET** /v1/webhooks/logs/stats | Get delivery stats per webhook |
| [**get_webhook_log_facets**](WebhooksApi.md#get_webhook_log_facets) | **GET** /v1/webhooks/logs/facets | Count webhook deliveries by status and event |
| [**get_webhook_log_histogram**](WebhooksApi.md#get_webhook_log_histogram) | **GET** /v1/webhooks/logs/histogram | Count webhook deliveries over time |
| [**get_webhook_logs**](WebhooksApi.md#get_webhook_logs) | **GET** /v1/webhooks/logs | List webhook delivery logs |
| [**get_webhook_settings**](WebhooksApi.md#get_webhook_settings) | **GET** /v1/webhooks/settings | List webhooks |
| [**redeliver_webhook_event**](WebhooksApi.md#redeliver_webhook_event) | **POST** /v1/webhooks/logs/redeliver | Redeliver a webhook event |
| [**test_webhook**](WebhooksApi.md#test_webhook) | **POST** /v1/webhooks/test | Send test webhook |
| [**update_webhook_settings**](WebhooksApi.md#update_webhook_settings) | **PUT** /v1/webhooks/settings | Update webhook |


## create_webhook_settings

> <UpdateWebhookSettings200Response> create_webhook_settings(create_webhook_settings_request)

Create webhook

Create a new webhook configuration. Maximum 50 webhooks per user.  Only the account owner and admins (and their API keys) can create, update or delete webhooks. Any other team member gets 403 and can still list them.  `name`, `url` and `events` are required. `url` must be a valid URL and `events` must contain at least one event. Whitespace is trimmed from `url` before validation.  ### Auto-disable  A webhook is auto-disabled only once the endpoint has had no successful delivery for 3 days AND either:  - has reached 20 consecutive terminal failures (each one an event that exhausted the full retry ladder), or - has been failing continuously for 3 days.  The owner is emailed; re-enable it with `isActive: true`.  ### Restricted keys  A restricted (zrk_) API key can only subscribe to events whose resource group the key holds. An event outside the key's groups is rejected with 403, so a restricted key can never create a subscription broader than itself.  ### Filtering what is delivered  `disabledResourceGroups` restricts the subscription itself, independently of which key or session later reads it. Events in a disabled group are dropped before delivery to this endpoint, even if they are listed in `events`. This applies on live delivery and on every replay path (test fire, redelivery, dead-letter requeue).  Omit it to receive everything in `events`, which is how existing subscriptions behave. A restricted key's own disabled groups are always unioned in.  `profileIds` pins the subscription to a set of profiles and `accountIds` to a set of connected accounts. Only events attributable to one of the listed ids are delivered, and a subscription with both lists must match on both. Use them to send test accounts to a staging endpoint.  Ids outside your team are rejected with 404 (`profile_not_found`, `account_not_found`). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WebhooksApi.new
create_webhook_settings_request = Zernio::CreateWebhookSettingsRequest.new({name: 'name_example', url: 'url_example', events: ['post.scheduled']}) # CreateWebhookSettingsRequest | 

begin
  # Create webhook
  result = api_instance.create_webhook_settings(create_webhook_settings_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->create_webhook_settings: #{e}"
end
```

#### Using the create_webhook_settings_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateWebhookSettings200Response>, Integer, Hash)> create_webhook_settings_with_http_info(create_webhook_settings_request)

```ruby
begin
  # Create webhook
  data, status_code, headers = api_instance.create_webhook_settings_with_http_info(create_webhook_settings_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateWebhookSettings200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->create_webhook_settings_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_webhook_settings_request** | [**CreateWebhookSettingsRequest**](CreateWebhookSettingsRequest.md) |  |  |

### Return type

[**UpdateWebhookSettings200Response**](UpdateWebhookSettings200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_webhook_settings

> <UpdateYoutubeDefaultPlaylist200Response> delete_webhook_settings(opts)

Delete webhook

Permanently delete a webhook configuration.  Only the account owner and admins (and their API keys) can create, update or delete webhooks. Any other team member gets 403 and can still list them. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WebhooksApi.new
opts = {
  webhook_id: 'webhook_id_example', # String | Webhook ID to delete, the same name the other /v1/webhooks operations use (logs, redeliver, test). Required unless the deprecated `id` is sent instead.
  id: 'id_example' # String | Alias of webhookId, kept for existing callers
}

begin
  # Delete webhook
  result = api_instance.delete_webhook_settings(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->delete_webhook_settings: #{e}"
end
```

#### Using the delete_webhook_settings_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateYoutubeDefaultPlaylist200Response>, Integer, Hash)> delete_webhook_settings_with_http_info(opts)

```ruby
begin
  # Delete webhook
  data, status_code, headers = api_instance.delete_webhook_settings_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateYoutubeDefaultPlaylist200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->delete_webhook_settings_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_id** | **String** | Webhook ID to delete, the same name the other /v1/webhooks operations use (logs, redeliver, test). Required unless the deprecated &#x60;id&#x60; is sent instead. | [optional] |
| **id** | **String** | Alias of webhookId, kept for existing callers | [optional] |

### Return type

[**UpdateYoutubeDefaultPlaylist200Response**](UpdateYoutubeDefaultPlaylist200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_webhook_delivery_stats

> <GetWebhookDeliveryStats200Response> get_webhook_delivery_stats(opts)

Get delivery stats per webhook

For each webhook subscription with deliveries in the last `days` days: how many deliveries were attempted, how many failed, and when the last one was. Use it to spot a subscription whose endpoint keeps failing.  Only the account owner or a full-access team member (and their full-access API keys) can call this. A profile-scoped or handed-over API key, or any other team member, gets 403. In a workspace, only the workspace's webhooks are listed. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WebhooksApi.new
opts = {
  days: 56 # Integer | Number of days to look back
}

begin
  # Get delivery stats per webhook
  result = api_instance.get_webhook_delivery_stats(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->get_webhook_delivery_stats: #{e}"
end
```

#### Using the get_webhook_delivery_stats_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWebhookDeliveryStats200Response>, Integer, Hash)> get_webhook_delivery_stats_with_http_info(opts)

```ruby
begin
  # Get delivery stats per webhook
  data, status_code, headers = api_instance.get_webhook_delivery_stats_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWebhookDeliveryStats200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->get_webhook_delivery_stats_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **days** | **Integer** | Number of days to look back | [optional][default to 7] |

### Return type

[**GetWebhookDeliveryStats200Response**](GetWebhookDeliveryStats200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_webhook_log_facets

> <GetWebhookLogFacets200Response> get_webhook_log_facets(opts)

Count webhook deliveries by status and event

Counts the recorded webhook deliveries of the last `days` days per delivery status and per event type, plus the average and 95th-percentile response time of your endpoints. Pass `webhookId` to count one subscription's deliveries.  The counts ignore the `status` and `event` filters of `GET /v1/webhooks/logs`, so they stay the same while you narrow the list with them.  Only the account owner or a full-access team member (and their full-access API keys) can call this. A profile-scoped or handed-over API key, or any other team member, gets 403. In a workspace, only the workspace's webhooks are counted; a `webhookId` outside the workspace counts nothing. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WebhooksApi.new
opts = {
  webhook_id: 'webhook_id_example', # String | Filter by webhook configuration ID
  days: 56 # Integer | Number of days to look back
}

begin
  # Count webhook deliveries by status and event
  result = api_instance.get_webhook_log_facets(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->get_webhook_log_facets: #{e}"
end
```

#### Using the get_webhook_log_facets_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWebhookLogFacets200Response>, Integer, Hash)> get_webhook_log_facets_with_http_info(opts)

```ruby
begin
  # Count webhook deliveries by status and event
  data, status_code, headers = api_instance.get_webhook_log_facets_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWebhookLogFacets200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->get_webhook_log_facets_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_id** | **String** | Filter by webhook configuration ID | [optional] |
| **days** | **Integer** | Number of days to look back | [optional][default to 7] |

### Return type

[**GetWebhookLogFacets200Response**](GetWebhookLogFacets200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_webhook_log_histogram

> <GetWebhookLogHistogram200Response> get_webhook_log_histogram(opts)

Count webhook deliveries over time

Recorded webhook deliveries of the last `days` days in time buckets of `bucketSeconds`, oldest first, with how many failed. Buckets with no deliveries are included with zero counts.  Only the account owner or a full-access team member (and their full-access API keys) can call this. A profile-scoped or handed-over API key, or any other team member, gets 403. In a workspace, only the workspace's webhooks are counted. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WebhooksApi.new
opts = {
  status: 'success', # String | Filter by delivery outcome
  event: 'event_example', # String | Filter by event type (e.g. post.published)
  webhook_id: 'webhook_id_example', # String | Filter by webhook configuration ID
  days: 56, # Integer | Number of days to look back
  bucket_seconds: 56 # Integer | Bucket width in seconds (60 to 86400; 3600 is hourly, 86400 daily)
}

begin
  # Count webhook deliveries over time
  result = api_instance.get_webhook_log_histogram(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->get_webhook_log_histogram: #{e}"
end
```

#### Using the get_webhook_log_histogram_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWebhookLogHistogram200Response>, Integer, Hash)> get_webhook_log_histogram_with_http_info(opts)

```ruby
begin
  # Count webhook deliveries over time
  data, status_code, headers = api_instance.get_webhook_log_histogram_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWebhookLogHistogram200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->get_webhook_log_histogram_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** | Filter by delivery outcome | [optional] |
| **event** | **String** | Filter by event type (e.g. post.published) | [optional] |
| **webhook_id** | **String** | Filter by webhook configuration ID | [optional] |
| **days** | **Integer** | Number of days to look back | [optional][default to 7] |
| **bucket_seconds** | **Integer** | Bucket width in seconds (60 to 86400; 3600 is hourly, 86400 daily) | [optional][default to 3600] |

### Return type

[**GetWebhookLogHistogram200Response**](GetWebhookLogHistogram200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_webhook_logs

> <GetWebhookLogs200Response> get_webhook_logs(opts)

List webhook delivery logs

Retrieve recorded webhook delivery attempts for the authenticated user, most recent first.  Delivery logs carry full payloads, so only the account owner and admins (and their API keys) can read them. Any other team member, a profile-scoped API key, or a team member limited to specific profiles, gets 403.  Logs are retained for 30 days. Supports filtering by status, event type, webhook ID, and event ID, plus offset-based pagination.  ### Restricted keys  For a restricted (zrk_) API key:  - Rows for events outside the key's resource groups are omitted (`pagination.total` may over-count). - An `event` filter naming such an event is rejected with 403.  ### Denylisted events  Events blocked by a subscription's own `disabledResourceGroups` are dropped before delivery, so they produce no log rows for anyone.  The exception is the five-minute tail after a denylist change, where an already-queued event can still be delivered and logged. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WebhooksApi.new
opts = {
  limit: 56, # Integer | Maximum number of logs to return
  skip: 56, # Integer | Number of logs to skip (offset-based pagination)
  status: 'success', # String | Filter by delivery outcome
  event: 'event_example', # String | Filter by event type (e.g. post.published)
  webhook_id: 'webhook_id_example', # String | Filter by webhook configuration ID
  event_id: 'event_id_example' # String | Filter by stable webhook event ID
}

begin
  # List webhook delivery logs
  result = api_instance.get_webhook_logs(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->get_webhook_logs: #{e}"
end
```

#### Using the get_webhook_logs_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWebhookLogs200Response>, Integer, Hash)> get_webhook_logs_with_http_info(opts)

```ruby
begin
  # List webhook delivery logs
  data, status_code, headers = api_instance.get_webhook_logs_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWebhookLogs200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->get_webhook_logs_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** | Maximum number of logs to return | [optional][default to 50] |
| **skip** | **Integer** | Number of logs to skip (offset-based pagination) | [optional][default to 0] |
| **status** | **String** | Filter by delivery outcome | [optional] |
| **event** | **String** | Filter by event type (e.g. post.published) | [optional] |
| **webhook_id** | **String** | Filter by webhook configuration ID | [optional] |
| **event_id** | **String** | Filter by stable webhook event ID | [optional] |

### Return type

[**GetWebhookLogs200Response**](GetWebhookLogs200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_webhook_settings

> <GetWebhookSettings200Response> get_webhook_settings

List webhooks

Retrieve all configured webhooks for the authenticated user. Supports up to 50 webhooks per user. A profile-scoped API key, or a team member limited to specific profiles, gets 403.  The signing `secret` is returned only to the account owner and admins (and their API keys). Other team members get each webhook without it. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WebhooksApi.new

begin
  # List webhooks
  result = api_instance.get_webhook_settings
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->get_webhook_settings: #{e}"
end
```

#### Using the get_webhook_settings_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWebhookSettings200Response>, Integer, Hash)> get_webhook_settings_with_http_info

```ruby
begin
  # List webhooks
  data, status_code, headers = api_instance.get_webhook_settings_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWebhookSettings200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->get_webhook_settings_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**GetWebhookSettings200Response**](GetWebhookSettings200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## redeliver_webhook_event

> <UnpublishPost200Response> redeliver_webhook_event(redeliver_webhook_event_request)

Redeliver a webhook event

Replay a past delivery: the original payload is re-sent, byte for byte, to the subscription's current URL. The original event ID is preserved so your endpoint can dedupe, and the replay is recorded as a fresh attempt, so it shows up in `GET /v1/webhooks/logs` next to the delivery it replays.  Both `webhookId` and `eventId` come from a row of `GET /v1/webhooks/logs`. Because the stored payload is replayed as-is, a redelivery reflects the event as it was emitted, not the current state of the resource.  Only deliveries inside the 30-day log retention window can be replayed; past that the payload is gone and the request fails with a 422. Replays run the same resource-group checks as live delivery, against both the key's groups and the subscription's `disabledResourceGroups`.  Only the account owner and admins (and their API keys) can replay deliveries. Any other team member, a profile-scoped API key, or a team member limited to specific profiles, gets 403. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WebhooksApi.new
redeliver_webhook_event_request = Zernio::RedeliverWebhookEventRequest.new({webhook_id: 'webhook_id_example', event_id: 'event_id_example'}) # RedeliverWebhookEventRequest | 

begin
  # Redeliver a webhook event
  result = api_instance.redeliver_webhook_event(redeliver_webhook_event_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->redeliver_webhook_event: #{e}"
end
```

#### Using the redeliver_webhook_event_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UnpublishPost200Response>, Integer, Hash)> redeliver_webhook_event_with_http_info(redeliver_webhook_event_request)

```ruby
begin
  # Redeliver a webhook event
  data, status_code, headers = api_instance.redeliver_webhook_event_with_http_info(redeliver_webhook_event_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UnpublishPost200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->redeliver_webhook_event_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **redeliver_webhook_event_request** | [**RedeliverWebhookEventRequest**](RedeliverWebhookEventRequest.md) |  |  |

### Return type

[**UnpublishPost200Response**](UnpublishPost200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## test_webhook

> <UnpublishPost200Response> test_webhook(test_webhook_request)

Send test webhook

Send a test webhook to verify your endpoint is configured correctly. The test payload includes event: \"webhook.test\" to distinguish it from real events.  A profile-scoped API key, or a team member limited to specific profiles, gets 403.  ### Sample payload for a specific event  Pass `event` to receive a sample payload of that event instead. This exercises the handler for an event that only fires on a real outage or lifecycle change (e.g. `account.ads.sync_failed`).  - The sample has the exact shape documented for the event under Webhook Events. - It is delivered like a real one, with the same `X-Zernio-Event`, `X-Zernio-Event-Id` and `X-Zernio-Signature` headers. - It carries a top-level `test: true` and placeholder ids, never your data. - The delivery shows up in the webhook logs with `test: true`.  The webhook does not have to be subscribed to the event. But a webhook that lists the event's resource group in its `disabledResourceGroups` answers 403, as does an API key with that group disabled.  ### Resource group checks  `webhook.test` belongs to the `webhooks` resource group. A test fire is rejected with 403 (not a reported delivery failure) when:  - the key has that group disabled; - the subscription lists `webhooks` in its own `disabledResourceGroups`.  Replays of real events (redelivery, dead-letter requeue) run the same checks as live delivery, against both the key's groups and the subscription's. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WebhooksApi.new
test_webhook_request = Zernio::TestWebhookRequest.new({webhook_id: 'webhook_id_example'}) # TestWebhookRequest | 

begin
  # Send test webhook
  result = api_instance.test_webhook(test_webhook_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->test_webhook: #{e}"
end
```

#### Using the test_webhook_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UnpublishPost200Response>, Integer, Hash)> test_webhook_with_http_info(test_webhook_request)

```ruby
begin
  # Send test webhook
  data, status_code, headers = api_instance.test_webhook_with_http_info(test_webhook_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UnpublishPost200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->test_webhook_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **test_webhook_request** | [**TestWebhookRequest**](TestWebhookRequest.md) |  |  |

### Return type

[**UnpublishPost200Response**](UnpublishPost200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_webhook_settings

> <UpdateWebhookSettings200Response> update_webhook_settings(update_webhook_settings_request)

Update webhook

Update an existing webhook configuration. All fields except `webhookId` are optional; only provided fields will be updated.  Only the account owner and admins (and their API keys) can create, update or delete webhooks. Any other team member gets 403 and can still list them.  `webhookId` is the same name the other /v1/webhooks operations use (logs, redeliver, test). The deprecated `_id` is still accepted in its place.  ### Validation  When provided:  - `name` must be 1-50 characters. - `url` must be a valid URL. Whitespace is trimmed from `url` before validation. - `events` must contain at least one event.  ### Auto-disable  Webhooks are auto-disabled only once the endpoint has had no successful delivery for 3 days AND either:  - has reached 20 consecutive terminal failures (each one an event that exhausted the full retry ladder), or - has been failing continuously for 3 days.  The owner is emailed. Re-enable it with `isActive: true`.  ### Restricted keys  A restricted (zrk_) API key can only set `events` to events whose resource group the key holds. An event outside the key's groups is rejected with 403. It also cannot widen an existing subscription past its own groups.  ### `disabledResourceGroups`  `disabledResourceGroups` replaces the subscription's own denylist, which applies to delivery regardless of which key or session created it. Send an empty array to clear it.  A restricted key's own disabled groups are unioned into the stored value on every update. So repointing a legacy unrestricted subscription with a restricted key also narrows it.  ### Denylist timing  The new denylist applies to every event emitted after the update.  Events already queued for delivery when the update landed were filtered against the previous denylist. They can still arrive at your endpoint for up to five minutes after they were enqueued, because the delivery worker trusts a five-minute enqueue-time snapshot before re-checking the subscription.  Retries beyond that window, dead-letter replays, test fires, and redeliveries are all checked against the current denylist.  ### Allowlists  `profileIds` and `accountIds` replace the subscription's allowlists; an empty array clears one. Ids outside your team are rejected with 404 (`profile_not_found`, `account_not_found`). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WebhooksApi.new
update_webhook_settings_request = Zernio::UpdateWebhookSettingsRequest.new # UpdateWebhookSettingsRequest | 

begin
  # Update webhook
  result = api_instance.update_webhook_settings(update_webhook_settings_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->update_webhook_settings: #{e}"
end
```

#### Using the update_webhook_settings_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateWebhookSettings200Response>, Integer, Hash)> update_webhook_settings_with_http_info(update_webhook_settings_request)

```ruby
begin
  # Update webhook
  data, status_code, headers = api_instance.update_webhook_settings_with_http_info(update_webhook_settings_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateWebhookSettings200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WebhooksApi->update_webhook_settings_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **update_webhook_settings_request** | [**UpdateWebhookSettingsRequest**](UpdateWebhookSettingsRequest.md) |  |  |

### Return type

[**UpdateWebhookSettings200Response**](UpdateWebhookSettings200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

