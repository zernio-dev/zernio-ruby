# Zernio::ProfilesApi

All URIs are relative to *https://zernio.com/api*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_profile**](ProfilesApi.md#create_profile) | **POST** /v1/profiles | Create profile |
| [**delete_profile**](ProfilesApi.md#delete_profile) | **DELETE** /v1/profiles/{profileId} | Delete profile |
| [**get_profile**](ProfilesApi.md#get_profile) | **GET** /v1/profiles/{profileId} | Get profile |
| [**get_profile_limits**](ProfilesApi.md#get_profile_limits) | **GET** /v1/profiles/{profileId}/limits | Get profile call limits |
| [**list_profiles**](ProfilesApi.md#list_profiles) | **GET** /v1/profiles | List profiles |
| [**update_profile**](ProfilesApi.md#update_profile) | **PUT** /v1/profiles/{profileId} | Update profile |


## create_profile

> <ProfileCreateResponse> create_profile(create_profile_request, opts)

Create profile

Creates a new profile with a name, optional description, and color.  A key limited to selected profiles needs write access and the Accounts permission group. During the [transition](https://docs.zernio.com/changelog/profile-creation-permission), a request can succeed with `canCreateProfiles: false`. A successful create returns 201, sets `canCreateProfiles` to `true` and grants access to the new profile.  After the transition, a key limited to selected profiles must have `canCreateProfiles: true` or the API returns 403 `insufficient_permissions`, even if the workspace owner issued the key. See [Profile creation permissions](https://docs.zernio.com/guides/profiles#create-a-profile).  ### Uniqueness  - Names are unique per team: a duplicate returns a 409 whose details.existingProfileId carries the id of the existing profile. - Set externalId to your own tenant or client id to find the profile later without storing its Zernio id. A duplicate externalId returns the same kind of 409, with code profile_external_id_conflict.  ### Idempotency  Send an Idempotency-Key header to make retries safe. A retried create with the same key and body replays the original 201 (same _id) instead of conflicting.  While the first request is still running, a retry gets 409 with code idempotency_conflict and a Retry-After header, with no existingProfileId. Wait and retry. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ProfilesApi.new
create_profile_request = Zernio::CreateProfileRequest.new({name: 'name_example'}) # CreateProfileRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | Optional client-generated unique key (e.g. a UUID) that makes retries safe.  - Same key + same body: replays the original response. - Same key + different body: 422. - Key still processing: 409.  A request cut off mid-handler (e.g. by a function timeout) can leave its key in progress, answering 409 until the key expires after 24 hours.  On the Ads create, boost and duplicate endpoints, a same-body retry runs again once the cut-off request started more than 15 minutes ago. 
}

begin
  # Create profile
  result = api_instance.create_profile(create_profile_request, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ProfilesApi->create_profile: #{e}"
end
```

#### Using the create_profile_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ProfileCreateResponse>, Integer, Hash)> create_profile_with_http_info(create_profile_request, opts)

```ruby
begin
  # Create profile
  data, status_code, headers = api_instance.create_profile_with_http_info(create_profile_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ProfileCreateResponse>
rescue Zernio::ApiError => e
  puts "Error when calling ProfilesApi->create_profile_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_profile_request** | [**CreateProfileRequest**](CreateProfileRequest.md) |  |  |
| **idempotency_key** | **String** | Optional client-generated unique key (e.g. a UUID) that makes retries safe.  - Same key + same body: replays the original response. - Same key + different body: 422. - Key still processing: 409.  A request cut off mid-handler (e.g. by a function timeout) can leave its key in progress, answering 409 until the key expires after 24 hours.  On the Ads create, boost and duplicate endpoints, a same-body retry runs again once the cut-off request started more than 15 minutes ago.  | [optional] |

### Return type

[**ProfileCreateResponse**](ProfileCreateResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_profile

> <ProfileDeleteResponse> delete_profile(profile_id)

Delete profile

Permanently deletes a profile. Active connected accounts block deletion (returns 400) - disconnect them first. Any remaining disconnected accounts and provisioned WhatsApp numbers are moved to another of your profiles (a new one is created only if needed), never deleted.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ProfilesApi.new
profile_id = 'profile_id_example' # String | 

begin
  # Delete profile
  result = api_instance.delete_profile(profile_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ProfilesApi->delete_profile: #{e}"
end
```

#### Using the delete_profile_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ProfileDeleteResponse>, Integer, Hash)> delete_profile_with_http_info(profile_id)

```ruby
begin
  # Delete profile
  data, status_code, headers = api_instance.delete_profile_with_http_info(profile_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ProfileDeleteResponse>
rescue Zernio::ApiError => e
  puts "Error when calling ProfilesApi->delete_profile_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** |  |  |

### Return type

[**ProfileDeleteResponse**](ProfileDeleteResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_profile

> <ProfileGetResponse> get_profile(profile_id)

Get profile

Returns a single profile by ID, including its name, color, and default status.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ProfilesApi.new
profile_id = 'profile_id_example' # String | 

begin
  # Get profile
  result = api_instance.get_profile(profile_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ProfilesApi->get_profile: #{e}"
end
```

#### Using the get_profile_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ProfileGetResponse>, Integer, Hash)> get_profile_with_http_info(profile_id)

```ruby
begin
  # Get profile
  data, status_code, headers = api_instance.get_profile_with_http_info(profile_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ProfileGetResponse>
rescue Zernio::ApiError => e
  puts "Error when calling ProfilesApi->get_profile_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** |  |  |

### Return type

[**ProfileGetResponse**](ProfileGetResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_profile_limits

> <ProfileCallLimitsResponse> get_profile_limits(profile_id)

Get profile call limits

Returns every voice call limit that applies to calls on this profile's numbers: the profile's own limits (set with `maxOutboundCallsPerHour`, `maxDailyCallSpendUsd` and `maxForwardedMinutesPerDay` on the profile) and the team limits they sit inside.  Each entry has the limit, what is used in its window and what remains. Spend entries are in billed USD, the unit `maxDailyCallSpendUsd` uses.  A null `limit` (and `remaining`) means the profile sets no limit there; only the team limits apply. Past any limit an outbound call or a transfer to a phone returns 429 `call_limit_reached`, and a forward to a phone goes to voicemail. A profile-scoped API key can read its own profile. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ProfilesApi.new
profile_id = 'profile_id_example' # String | 

begin
  # Get profile call limits
  result = api_instance.get_profile_limits(profile_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ProfilesApi->get_profile_limits: #{e}"
end
```

#### Using the get_profile_limits_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ProfileCallLimitsResponse>, Integer, Hash)> get_profile_limits_with_http_info(profile_id)

```ruby
begin
  # Get profile call limits
  data, status_code, headers = api_instance.get_profile_limits_with_http_info(profile_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ProfileCallLimitsResponse>
rescue Zernio::ApiError => e
  puts "Error when calling ProfilesApi->get_profile_limits_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** |  |  |

### Return type

[**ProfileCallLimitsResponse**](ProfileCallLimitsResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_profiles

> <ProfilesListResponse> list_profiles(opts)

List profiles

Returns profiles sorted default-first, then by creation date. Filter with name or externalId (exact match) and paginate with limit/skip; without those params the full list is returned unchanged. Use includeOverLimit=true to include profiles that exceed the plan limit.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ProfilesApi.new
opts = {
  include_over_limit: true, # Boolean | When true, includes over-limit profiles (marked with isOverLimit: true).
  name: 'name_example', # String | Exact-match filter on the profile name. Useful to recover a profile id after an ambiguous create (timeout followed by a 409 on retry).
  external_id: 'external_id_example', # String | Exact-match filter on the externalId you set on the profile, to find the profile of one of your tenants without storing its Zernio id. Team members can each own a profile with the same externalId, so the result is a list.
  limit: 56, # Integer | Page size. When limit or skip is present, the response includes total and skip (and echoes limit).
  skip: 56 # Integer | Number of profiles to skip, applied after sorting and filtering.
}

begin
  # List profiles
  result = api_instance.list_profiles(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ProfilesApi->list_profiles: #{e}"
end
```

#### Using the list_profiles_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ProfilesListResponse>, Integer, Hash)> list_profiles_with_http_info(opts)

```ruby
begin
  # List profiles
  data, status_code, headers = api_instance.list_profiles_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ProfilesListResponse>
rescue Zernio::ApiError => e
  puts "Error when calling ProfilesApi->list_profiles_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **include_over_limit** | **Boolean** | When true, includes over-limit profiles (marked with isOverLimit: true). | [optional][default to false] |
| **name** | **String** | Exact-match filter on the profile name. Useful to recover a profile id after an ambiguous create (timeout followed by a 409 on retry). | [optional] |
| **external_id** | **String** | Exact-match filter on the externalId you set on the profile, to find the profile of one of your tenants without storing its Zernio id. Team members can each own a profile with the same externalId, so the result is a list. | [optional] |
| **limit** | **Integer** | Page size. When limit or skip is present, the response includes total and skip (and echoes limit). | [optional] |
| **skip** | **Integer** | Number of profiles to skip, applied after sorting and filtering. | [optional] |

### Return type

[**ProfilesListResponse**](ProfilesListResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_profile

> <ProfileUpdateResponse> update_profile(profile_id, update_profile_request)

Update profile

Updates a profile's name, description, color, default timezone, externalId, default status, zero content retention, or call limits.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ProfilesApi.new
profile_id = 'profile_id_example' # String | 
update_profile_request = Zernio::UpdateProfileRequest.new # UpdateProfileRequest | 

begin
  # Update profile
  result = api_instance.update_profile(profile_id, update_profile_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ProfilesApi->update_profile: #{e}"
end
```

#### Using the update_profile_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ProfileUpdateResponse>, Integer, Hash)> update_profile_with_http_info(profile_id, update_profile_request)

```ruby
begin
  # Update profile
  data, status_code, headers = api_instance.update_profile_with_http_info(profile_id, update_profile_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ProfileUpdateResponse>
rescue Zernio::ApiError => e
  puts "Error when calling ProfilesApi->update_profile_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** |  |  |
| **update_profile_request** | [**UpdateProfileRequest**](UpdateProfileRequest.md) |  |  |

### Return type

[**ProfileUpdateResponse**](ProfileUpdateResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

