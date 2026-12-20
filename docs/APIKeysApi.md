# Zernio::APIKeysApi

All URIs are relative to *https://zernio.com/api*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_api_key**](APIKeysApi.md#create_api_key) | **POST** /v1/api-keys | Create key |
| [**delete_api_key**](APIKeysApi.md#delete_api_key) | **DELETE** /v1/api-keys/{keyId} | Delete key |
| [**list_api_keys**](APIKeysApi.md#list_api_keys) | **GET** /v1/api-keys | List keys |
| [**verify_credential**](APIKeysApi.md#verify_credential) | **GET** /v1/auth/verify | Verify credential |


## create_api_key

> <CreateApiKey201Response> create_api_key(create_api_key_request)

Create key

Creates a new API key with an optional expiry. The full key value is only returned once in the response.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::APIKeysApi.new
create_api_key_request = Zernio::CreateApiKeyRequest.new({name: 'name_example'}) # CreateApiKeyRequest | 

begin
  # Create key
  result = api_instance.create_api_key(create_api_key_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling APIKeysApi->create_api_key: #{e}"
end
```

#### Using the create_api_key_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateApiKey201Response>, Integer, Hash)> create_api_key_with_http_info(create_api_key_request)

```ruby
begin
  # Create key
  data, status_code, headers = api_instance.create_api_key_with_http_info(create_api_key_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateApiKey201Response>
rescue Zernio::ApiError => e
  puts "Error when calling APIKeysApi->create_api_key_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_api_key_request** | [**CreateApiKeyRequest**](CreateApiKeyRequest.md) |  |  |

### Return type

[**CreateApiKey201Response**](CreateApiKey201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_api_key

> <DeleteApiKey200Response> delete_api_key(key_id, opts)

Delete key

Permanently deletes an API key (active or already revoked). Deleting an active key revokes it immediately before removing it. Pass `revokeOnly=true` to revoke an active key while keeping its revocation record.  The team owner can delete any team member's key; a non-owner member can only delete their own. Keys outside the caller's team return 404. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::APIKeysApi.new
key_id = 'key_id_example' # String | 
opts = {
  revoke_only: true # Boolean | When true, revokes an active key and keeps its revocation record instead of deleting the key permanently.
}

begin
  # Delete key
  result = api_instance.delete_api_key(key_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling APIKeysApi->delete_api_key: #{e}"
end
```

#### Using the delete_api_key_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DeleteApiKey200Response>, Integer, Hash)> delete_api_key_with_http_info(key_id, opts)

```ruby
begin
  # Delete key
  data, status_code, headers = api_instance.delete_api_key_with_http_info(key_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DeleteApiKey200Response>
rescue Zernio::ApiError => e
  puts "Error when calling APIKeysApi->delete_api_key_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key_id** | **String** |  |  |
| **revoke_only** | **Boolean** | When true, revokes an active key and keeps its revocation record instead of deleting the key permanently. | [optional][default to false] |

### Return type

[**DeleteApiKey200Response**](DeleteApiKey200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_api_keys

> <ListApiKeys200Response> list_api_keys(opts)

List keys

Returns API keys with a preview only, not the full key value. By default revoked keys are omitted; pass `includeRevoked=true`, `status=revoked`, or `status=all` to include them.  For a regular team member this is their own keys; for the team owner this is every team member's keys, each carrying a `createdBy` field. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::APIKeysApi.new
opts = {
  status: 'active', # String | Filter keys by status. When omitted, returns all non-revoked keys unless includeRevoked is true. Takes precedence over includeRevoked.
  include_revoked: true # Boolean | When true, includes revoked keys alongside active keys. Ignored when status is set.
}

begin
  # List keys
  result = api_instance.list_api_keys(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling APIKeysApi->list_api_keys: #{e}"
end
```

#### Using the list_api_keys_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListApiKeys200Response>, Integer, Hash)> list_api_keys_with_http_info(opts)

```ruby
begin
  # List keys
  data, status_code, headers = api_instance.list_api_keys_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListApiKeys200Response>
rescue Zernio::ApiError => e
  puts "Error when calling APIKeysApi->list_api_keys_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** | Filter keys by status. When omitted, returns all non-revoked keys unless includeRevoked is true. Takes precedence over includeRevoked. | [optional] |
| **include_revoked** | **Boolean** | When true, includes revoked keys alongside active keys. Ignored when status is set. | [optional][default to false] |

### Return type

[**ListApiKeys200Response**](ListApiKeys200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## verify_credential

> <VerifyCredential200Response> verify_credential

Verify credential

Checks whether the bearer credential on this request is valid, without reading any data. Accepts an API key or an OAuth access token.  Intended for clients that must validate a credential before use (for example an MCP server verifying an incoming token), so they do not have to call a data endpoint to do it. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::APIKeysApi.new

begin
  # Verify credential
  result = api_instance.verify_credential
  p result
rescue Zernio::ApiError => e
  puts "Error when calling APIKeysApi->verify_credential: #{e}"
end
```

#### Using the verify_credential_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<VerifyCredential200Response>, Integer, Hash)> verify_credential_with_http_info

```ruby
begin
  # Verify credential
  data, status_code, headers = api_instance.verify_credential_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <VerifyCredential200Response>
rescue Zernio::ApiError => e
  puts "Error when calling APIKeysApi->verify_credential_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**VerifyCredential200Response**](VerifyCredential200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

