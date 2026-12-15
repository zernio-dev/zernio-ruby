# Zernio::WhatsAppFlowsApi

All URIs are relative to *https://zernio.com/api*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_whats_app_flow**](WhatsAppFlowsApi.md#create_whats_app_flow) | **POST** /v1/whatsapp/flows | Create flow |
| [**delete_whats_app_flow**](WhatsAppFlowsApi.md#delete_whats_app_flow) | **DELETE** /v1/whatsapp/flows/{flowId} | Delete flow |
| [**deprecate_whats_app_flow**](WhatsAppFlowsApi.md#deprecate_whats_app_flow) | **POST** /v1/whatsapp/flows/{flowId}/deprecate | Deprecate flow |
| [**get_whats_app_flow**](WhatsAppFlowsApi.md#get_whats_app_flow) | **GET** /v1/whatsapp/flows/{flowId} | Get flow |
| [**get_whats_app_flow_json**](WhatsAppFlowsApi.md#get_whats_app_flow_json) | **GET** /v1/whatsapp/flows/{flowId}/json | Get flow JSON asset |
| [**get_whats_app_flow_preview**](WhatsAppFlowsApi.md#get_whats_app_flow_preview) | **GET** /v1/whatsapp/flows/{flowId}/preview | Get flow preview URL |
| [**get_whats_app_flows_encryption_key**](WhatsAppFlowsApi.md#get_whats_app_flows_encryption_key) | **GET** /v1/whatsapp/flows/encryption-key | Get Flows encryption key status |
| [**list_whats_app_flow_responses**](WhatsAppFlowsApi.md#list_whats_app_flow_responses) | **GET** /v1/whatsapp/flow-responses | List flow responses |
| [**list_whats_app_flow_versions**](WhatsAppFlowsApi.md#list_whats_app_flow_versions) | **GET** /v1/whatsapp/flows/{flowId}/versions | List flow versions |
| [**list_whats_app_flows**](WhatsAppFlowsApi.md#list_whats_app_flows) | **GET** /v1/whatsapp/flows | List flows |
| [**publish_whats_app_flow**](WhatsAppFlowsApi.md#publish_whats_app_flow) | **POST** /v1/whatsapp/flows/{flowId}/publish | Publish flow |
| [**send_whats_app_flow_message**](WhatsAppFlowsApi.md#send_whats_app_flow_message) | **POST** /v1/whatsapp/flows/send | Send flow message |
| [**set_whats_app_flows_encryption_key**](WhatsAppFlowsApi.md#set_whats_app_flows_encryption_key) | **POST** /v1/whatsapp/flows/encryption-key | Register a Flows encryption key |
| [**update_whats_app_flow**](WhatsAppFlowsApi.md#update_whats_app_flow) | **PATCH** /v1/whatsapp/flows/{flowId} | Update flow |
| [**upload_whats_app_flow_json**](WhatsAppFlowsApi.md#upload_whats_app_flow_json) | **PUT** /v1/whatsapp/flows/{flowId}/json | Upload flow JSON |


## create_whats_app_flow

> <CreateWhatsAppFlow200Response> create_whats_app_flow(create_whats_app_flow_request)

Create flow

Create a new WhatsApp Flow in DRAFT status. Optionally clone an existing flow. After creating, upload a Flow JSON definition, then publish to make it sendable. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppFlowsApi.new
create_whats_app_flow_request = Zernio::CreateWhatsAppFlowRequest.new({account_id: 'account_id_example', name: 'name_example', categories: ['SIGN_UP']}) # CreateWhatsAppFlowRequest | 

begin
  # Create flow
  result = api_instance.create_whats_app_flow(create_whats_app_flow_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->create_whats_app_flow: #{e}"
end
```

#### Using the create_whats_app_flow_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateWhatsAppFlow200Response>, Integer, Hash)> create_whats_app_flow_with_http_info(create_whats_app_flow_request)

```ruby
begin
  # Create flow
  data, status_code, headers = api_instance.create_whats_app_flow_with_http_info(create_whats_app_flow_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateWhatsAppFlow200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->create_whats_app_flow_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_whats_app_flow_request** | [**CreateWhatsAppFlowRequest**](CreateWhatsAppFlowRequest.md) |  |  |

### Return type

[**CreateWhatsAppFlow200Response**](CreateWhatsAppFlow200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_whats_app_flow

> <UpdateYoutubeDefaultPlaylist200Response> delete_whats_app_flow(flow_id, account_id)

Delete flow

Delete a DRAFT flow. This is irreversible. Only flows in DRAFT status can be deleted. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppFlowsApi.new
flow_id = 'flow_id_example' # String | Flow ID
account_id = 'account_id_example' # String | WhatsApp account ID

begin
  # Delete flow
  result = api_instance.delete_whats_app_flow(flow_id, account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->delete_whats_app_flow: #{e}"
end
```

#### Using the delete_whats_app_flow_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateYoutubeDefaultPlaylist200Response>, Integer, Hash)> delete_whats_app_flow_with_http_info(flow_id, account_id)

```ruby
begin
  # Delete flow
  data, status_code, headers = api_instance.delete_whats_app_flow_with_http_info(flow_id, account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateYoutubeDefaultPlaylist200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->delete_whats_app_flow_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **flow_id** | **String** | Flow ID |  |
| **account_id** | **String** | WhatsApp account ID |  |

### Return type

[**UpdateYoutubeDefaultPlaylist200Response**](UpdateYoutubeDefaultPlaylist200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## deprecate_whats_app_flow

> <UpdateYoutubeDefaultPlaylist200Response> deprecate_whats_app_flow(flow_id, delete_whatsapp_business_username_request)

Deprecate flow

Deprecate a PUBLISHED flow. This is irreversible. Deprecated flows cannot be sent or opened, but existing active sessions may continue until they complete. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppFlowsApi.new
flow_id = 'flow_id_example' # String | Flow ID
delete_whatsapp_business_username_request = Zernio::DeleteWhatsappBusinessUsernameRequest.new({account_id: 'account_id_example'}) # DeleteWhatsappBusinessUsernameRequest | 

begin
  # Deprecate flow
  result = api_instance.deprecate_whats_app_flow(flow_id, delete_whatsapp_business_username_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->deprecate_whats_app_flow: #{e}"
end
```

#### Using the deprecate_whats_app_flow_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateYoutubeDefaultPlaylist200Response>, Integer, Hash)> deprecate_whats_app_flow_with_http_info(flow_id, delete_whatsapp_business_username_request)

```ruby
begin
  # Deprecate flow
  data, status_code, headers = api_instance.deprecate_whats_app_flow_with_http_info(flow_id, delete_whatsapp_business_username_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateYoutubeDefaultPlaylist200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->deprecate_whats_app_flow_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **flow_id** | **String** | Flow ID |  |
| **delete_whatsapp_business_username_request** | [**DeleteWhatsappBusinessUsernameRequest**](DeleteWhatsappBusinessUsernameRequest.md) |  |  |

### Return type

[**UpdateYoutubeDefaultPlaylist200Response**](UpdateYoutubeDefaultPlaylist200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## get_whats_app_flow

> <GetWhatsAppFlow200Response> get_whats_app_flow(flow_id, account_id, opts)

Get flow

Get details for a specific flow, including status, categories, validation errors, and preview URL. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppFlowsApi.new
flow_id = 'flow_id_example' # String | Flow ID
account_id = 'account_id_example' # String | WhatsApp account ID
opts = {
  fields: 'fields_example' # String | Comma-separated fields of the flow to return (default: id,name,status,categories,validation_errors,json_version,preview,data_api_version,endpoint_uri). Subfields can be one level deep, such as preview{preview_url}; deeper nesting answers 400.
}

begin
  # Get flow
  result = api_instance.get_whats_app_flow(flow_id, account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->get_whats_app_flow: #{e}"
end
```

#### Using the get_whats_app_flow_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsAppFlow200Response>, Integer, Hash)> get_whats_app_flow_with_http_info(flow_id, account_id, opts)

```ruby
begin
  # Get flow
  data, status_code, headers = api_instance.get_whats_app_flow_with_http_info(flow_id, account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsAppFlow200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->get_whats_app_flow_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **flow_id** | **String** | Flow ID |  |
| **account_id** | **String** | WhatsApp account ID |  |
| **fields** | **String** | Comma-separated fields of the flow to return (default: id,name,status,categories,validation_errors,json_version,preview,data_api_version,endpoint_uri). Subfields can be one level deep, such as preview{preview_url}; deeper nesting answers 400. | [optional] |

### Return type

[**GetWhatsAppFlow200Response**](GetWhatsAppFlow200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_whats_app_flow_json

> <GetWhatsAppFlowJson200Response> get_whats_app_flow_json(flow_id, account_id)

Get flow JSON asset

Get the flow JSON asset metadata, including a temporary download URL for the Flow JSON file. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppFlowsApi.new
flow_id = 'flow_id_example' # String | Flow ID
account_id = 'account_id_example' # String | WhatsApp account ID

begin
  # Get flow JSON asset
  result = api_instance.get_whats_app_flow_json(flow_id, account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->get_whats_app_flow_json: #{e}"
end
```

#### Using the get_whats_app_flow_json_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsAppFlowJson200Response>, Integer, Hash)> get_whats_app_flow_json_with_http_info(flow_id, account_id)

```ruby
begin
  # Get flow JSON asset
  data, status_code, headers = api_instance.get_whats_app_flow_json_with_http_info(flow_id, account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsAppFlowJson200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->get_whats_app_flow_json_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **flow_id** | **String** | Flow ID |  |
| **account_id** | **String** | WhatsApp account ID |  |

### Return type

[**GetWhatsAppFlowJson200Response**](GetWhatsAppFlowJson200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_whats_app_flow_preview

> <GetWhatsAppFlowPreview200Response> get_whats_app_flow_preview(flow_id, account_id, opts)

Get flow preview URL

Get Meta's public web-preview URL for a flow (drafts included), embeddable as an interactive iframe. The link is reused across calls (valid ~30 days); pass invalidate=true to mint a fresh one (the previous link stops working). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppFlowsApi.new
flow_id = 'flow_id_example' # String | Flow ID
account_id = 'account_id_example' # String | WhatsApp account ID
opts = {
  invalidate: true # Boolean | Mint a fresh preview link (default false)
}

begin
  # Get flow preview URL
  result = api_instance.get_whats_app_flow_preview(flow_id, account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->get_whats_app_flow_preview: #{e}"
end
```

#### Using the get_whats_app_flow_preview_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsAppFlowPreview200Response>, Integer, Hash)> get_whats_app_flow_preview_with_http_info(flow_id, account_id, opts)

```ruby
begin
  # Get flow preview URL
  data, status_code, headers = api_instance.get_whats_app_flow_preview_with_http_info(flow_id, account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsAppFlowPreview200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->get_whats_app_flow_preview_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **flow_id** | **String** | Flow ID |  |
| **account_id** | **String** | WhatsApp account ID |  |
| **invalidate** | **Boolean** | Mint a fresh preview link (default false) | [optional] |

### Return type

[**GetWhatsAppFlowPreview200Response**](GetWhatsAppFlowPreview200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_whats_app_flows_encryption_key

> <GetWhatsAppFlowsEncryptionKey200Response> get_whats_app_flows_encryption_key(account_id)

Get Flows encryption key status

Read the RSA business public key registered on the phone number for WhatsApp Flows endpoint encryption. Only one key is active per phone number at a time.  ### Why the key matters  - Flows that use flow_action: data_exchange (an endpoint-backed flow) stop working at runtime until the endpoint serves the matching private key. - Meta rejects publish with error code 139002 (\"Missing Flows Signed Public Key\") when no key is registered.  ### Reading the status  `registered` reflects whether a key is present, never `signatureStatus` alone. Meta reports an unregistered key as MISMATCH rather than a null/absent value. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppFlowsApi.new
account_id = 'account_id_example' # String | WhatsApp account ID

begin
  # Get Flows encryption key status
  result = api_instance.get_whats_app_flows_encryption_key(account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->get_whats_app_flows_encryption_key: #{e}"
end
```

#### Using the get_whats_app_flows_encryption_key_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsAppFlowsEncryptionKey200Response>, Integer, Hash)> get_whats_app_flows_encryption_key_with_http_info(account_id)

```ruby
begin
  # Get Flows encryption key status
  data, status_code, headers = api_instance.get_whats_app_flows_encryption_key_with_http_info(account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsAppFlowsEncryptionKey200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->get_whats_app_flows_encryption_key_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |

### Return type

[**GetWhatsAppFlowsEncryptionKey200Response**](GetWhatsAppFlowsEncryptionKey200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_whats_app_flow_responses

> <ListWhatsAppFlowResponses200Response> list_whats_app_flow_responses(account_id, opts)

List flow responses

List the responses customers submitted when completing a flow (parsed from the nfm_reply messages received via webhook), newest first.  Scope to a single flow with `flowId`. It matches responses whose flow_token carries the `<flowId>:` prefix that Zernio stamps on auto-generated tokens at send time.  A custom integrator-supplied flow_token is attributed only when it starts with the same `<flowId>:` prefix. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppFlowsApi.new
account_id = 'account_id_example' # String | WhatsApp account ID
opts = {
  flow_id: 'flow_id_example', # String | Scope to responses for this flow
  limit: 56 # Integer | Max responses to return
}

begin
  # List flow responses
  result = api_instance.list_whats_app_flow_responses(account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->list_whats_app_flow_responses: #{e}"
end
```

#### Using the list_whats_app_flow_responses_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListWhatsAppFlowResponses200Response>, Integer, Hash)> list_whats_app_flow_responses_with_http_info(account_id, opts)

```ruby
begin
  # List flow responses
  data, status_code, headers = api_instance.list_whats_app_flow_responses_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListWhatsAppFlowResponses200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->list_whats_app_flow_responses_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |
| **flow_id** | **String** | Scope to responses for this flow | [optional] |
| **limit** | **Integer** | Max responses to return | [optional][default to 50] |

### Return type

[**ListWhatsAppFlowResponses200Response**](ListWhatsAppFlowResponses200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_whats_app_flow_versions

> <ListWhatsAppFlowVersions200Response> list_whats_app_flow_versions(flow_id, account_id)

List flow versions

List the flow's version history (the clone lineage Zernio tracks, since Meta has no native versioning), newest version first. Each entry is enriched with the version's live name and status from Meta. A flow with no lineage returns only itself as version 1. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppFlowsApi.new
flow_id = 'flow_id_example' # String | Flow ID
account_id = 'account_id_example' # String | WhatsApp account ID

begin
  # List flow versions
  result = api_instance.list_whats_app_flow_versions(flow_id, account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->list_whats_app_flow_versions: #{e}"
end
```

#### Using the list_whats_app_flow_versions_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListWhatsAppFlowVersions200Response>, Integer, Hash)> list_whats_app_flow_versions_with_http_info(flow_id, account_id)

```ruby
begin
  # List flow versions
  data, status_code, headers = api_instance.list_whats_app_flow_versions_with_http_info(flow_id, account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListWhatsAppFlowVersions200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->list_whats_app_flow_versions_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **flow_id** | **String** | Flow ID |  |
| **account_id** | **String** | WhatsApp account ID |  |

### Return type

[**ListWhatsAppFlowVersions200Response**](ListWhatsAppFlowVersions200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_whats_app_flows

> <ListWhatsAppFlows200Response> list_whats_app_flows(account_id)

List flows

List all WhatsApp Flows for the Business Account (WABA) associated with the given account. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppFlowsApi.new
account_id = 'account_id_example' # String | WhatsApp account ID

begin
  # List flows
  result = api_instance.list_whats_app_flows(account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->list_whats_app_flows: #{e}"
end
```

#### Using the list_whats_app_flows_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListWhatsAppFlows200Response>, Integer, Hash)> list_whats_app_flows_with_http_info(account_id)

```ruby
begin
  # List flows
  data, status_code, headers = api_instance.list_whats_app_flows_with_http_info(account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListWhatsAppFlows200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->list_whats_app_flows_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |

### Return type

[**ListWhatsAppFlows200Response**](ListWhatsAppFlows200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## publish_whats_app_flow

> <UpdateYoutubeDefaultPlaylist200Response> publish_whats_app_flow(flow_id, delete_whatsapp_business_username_request)

Publish flow

Publish a DRAFT flow. This is irreversible. Once published, the flow and its JSON become immutable and the flow can be sent to users. To update a published flow, create a new flow (optionally cloning this one via cloneFlowId). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppFlowsApi.new
flow_id = 'flow_id_example' # String | Flow ID
delete_whatsapp_business_username_request = Zernio::DeleteWhatsappBusinessUsernameRequest.new({account_id: 'account_id_example'}) # DeleteWhatsappBusinessUsernameRequest | 

begin
  # Publish flow
  result = api_instance.publish_whats_app_flow(flow_id, delete_whatsapp_business_username_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->publish_whats_app_flow: #{e}"
end
```

#### Using the publish_whats_app_flow_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateYoutubeDefaultPlaylist200Response>, Integer, Hash)> publish_whats_app_flow_with_http_info(flow_id, delete_whatsapp_business_username_request)

```ruby
begin
  # Publish flow
  data, status_code, headers = api_instance.publish_whats_app_flow_with_http_info(flow_id, delete_whatsapp_business_username_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateYoutubeDefaultPlaylist200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->publish_whats_app_flow_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **flow_id** | **String** | Flow ID |  |
| **delete_whatsapp_business_username_request** | [**DeleteWhatsappBusinessUsernameRequest**](DeleteWhatsappBusinessUsernameRequest.md) |  |  |

### Return type

[**UpdateYoutubeDefaultPlaylist200Response**](UpdateYoutubeDefaultPlaylist200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## send_whats_app_flow_message

> <SendWhatsAppFlowMessage200Response> send_whats_app_flow_message(send_whats_app_flow_message_request)

Send flow message

Send a published flow as an interactive message with a CTA button. When the recipient taps the button, the flow opens natively in WhatsApp. Flow responses are received via webhooks. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppFlowsApi.new
send_whats_app_flow_message_request = Zernio::SendWhatsAppFlowMessageRequest.new({account_id: 'account_id_example', to: 'to_example', flow_id: 'flow_id_example', flow_cta: 'flow_cta_example', body: 'body_example'}) # SendWhatsAppFlowMessageRequest | 

begin
  # Send flow message
  result = api_instance.send_whats_app_flow_message(send_whats_app_flow_message_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->send_whats_app_flow_message: #{e}"
end
```

#### Using the send_whats_app_flow_message_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SendWhatsAppFlowMessage200Response>, Integer, Hash)> send_whats_app_flow_message_with_http_info(send_whats_app_flow_message_request)

```ruby
begin
  # Send flow message
  data, status_code, headers = api_instance.send_whats_app_flow_message_with_http_info(send_whats_app_flow_message_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SendWhatsAppFlowMessage200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->send_whats_app_flow_message_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **send_whats_app_flow_message_request** | [**SendWhatsAppFlowMessageRequest**](SendWhatsAppFlowMessageRequest.md) |  |  |

### Return type

[**SendWhatsAppFlowMessage200Response**](SendWhatsAppFlowMessage200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## set_whats_app_flows_encryption_key

> <UpdateYoutubeDefaultPlaylist200Response> set_whats_app_flows_encryption_key(set_whats_app_flows_encryption_key_request)

Register a Flows encryption key

Register (or replace) the RSA business public key for WhatsApp Flows endpoint encryption on the phone number.  - Uploading a new key replaces the previous one: only one key is active per phone number. - The corresponding private key must be served by the flow's endpoint. Otherwise endpoint-backed flows (flow_action: data_exchange) will fail at runtime even though the key is registered. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppFlowsApi.new
set_whats_app_flows_encryption_key_request = Zernio::SetWhatsAppFlowsEncryptionKeyRequest.new({account_id: 'account_id_example', business_public_key: 'business_public_key_example'}) # SetWhatsAppFlowsEncryptionKeyRequest | 

begin
  # Register a Flows encryption key
  result = api_instance.set_whats_app_flows_encryption_key(set_whats_app_flows_encryption_key_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->set_whats_app_flows_encryption_key: #{e}"
end
```

#### Using the set_whats_app_flows_encryption_key_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateYoutubeDefaultPlaylist200Response>, Integer, Hash)> set_whats_app_flows_encryption_key_with_http_info(set_whats_app_flows_encryption_key_request)

```ruby
begin
  # Register a Flows encryption key
  data, status_code, headers = api_instance.set_whats_app_flows_encryption_key_with_http_info(set_whats_app_flows_encryption_key_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateYoutubeDefaultPlaylist200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->set_whats_app_flows_encryption_key_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **set_whats_app_flows_encryption_key_request** | [**SetWhatsAppFlowsEncryptionKeyRequest**](SetWhatsAppFlowsEncryptionKeyRequest.md) |  |  |

### Return type

[**UpdateYoutubeDefaultPlaylist200Response**](UpdateYoutubeDefaultPlaylist200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_whats_app_flow

> <UpdateYoutubeDefaultPlaylist200Response> update_whats_app_flow(flow_id, update_whats_app_flow_request)

Update flow

Update metadata (name, categories, endpointUri) of a DRAFT flow. Published flows are immutable. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppFlowsApi.new
flow_id = 'flow_id_example' # String | Flow ID
update_whats_app_flow_request = Zernio::UpdateWhatsAppFlowRequest.new({account_id: 'account_id_example'}) # UpdateWhatsAppFlowRequest | 

begin
  # Update flow
  result = api_instance.update_whats_app_flow(flow_id, update_whats_app_flow_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->update_whats_app_flow: #{e}"
end
```

#### Using the update_whats_app_flow_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateYoutubeDefaultPlaylist200Response>, Integer, Hash)> update_whats_app_flow_with_http_info(flow_id, update_whats_app_flow_request)

```ruby
begin
  # Update flow
  data, status_code, headers = api_instance.update_whats_app_flow_with_http_info(flow_id, update_whats_app_flow_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateYoutubeDefaultPlaylist200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->update_whats_app_flow_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **flow_id** | **String** | Flow ID |  |
| **update_whats_app_flow_request** | [**UpdateWhatsAppFlowRequest**](UpdateWhatsAppFlowRequest.md) |  |  |

### Return type

[**UpdateYoutubeDefaultPlaylist200Response**](UpdateYoutubeDefaultPlaylist200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## upload_whats_app_flow_json

> <UploadWhatsAppFlowJson200Response> upload_whats_app_flow_json(flow_id, upload_whats_app_flow_json_request)

Upload flow JSON

Upload or update the Flow JSON for a DRAFT flow. The Flow JSON defines all screens, components (text inputs, dropdowns, date pickers, etc.), and navigation.  Meta validates the JSON on upload and returns any validation errors. See: https://developers.facebook.com/docs/whatsapp/flows/reference/flowjson 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppFlowsApi.new
flow_id = 'flow_id_example' # String | Flow ID
upload_whats_app_flow_json_request = Zernio::UploadWhatsAppFlowJsonRequest.new({account_id: 'account_id_example', flow_json: nil}) # UploadWhatsAppFlowJsonRequest | 

begin
  # Upload flow JSON
  result = api_instance.upload_whats_app_flow_json(flow_id, upload_whats_app_flow_json_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->upload_whats_app_flow_json: #{e}"
end
```

#### Using the upload_whats_app_flow_json_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UploadWhatsAppFlowJson200Response>, Integer, Hash)> upload_whats_app_flow_json_with_http_info(flow_id, upload_whats_app_flow_json_request)

```ruby
begin
  # Upload flow JSON
  data, status_code, headers = api_instance.upload_whats_app_flow_json_with_http_info(flow_id, upload_whats_app_flow_json_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UploadWhatsAppFlowJson200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppFlowsApi->upload_whats_app_flow_json_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **flow_id** | **String** | Flow ID |  |
| **upload_whats_app_flow_json_request** | [**UploadWhatsAppFlowJsonRequest**](UploadWhatsAppFlowJsonRequest.md) |  |  |

### Return type

[**UploadWhatsAppFlowJson200Response**](UploadWhatsAppFlowJson200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

