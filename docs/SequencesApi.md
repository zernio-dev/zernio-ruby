# Zernio::SequencesApi

All URIs are relative to *https://zernio.com/api*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**activate_sequence**](SequencesApi.md#activate_sequence) | **POST** /v1/sequences/{sequenceId}/activate | Activate sequence |
| [**create_sequence**](SequencesApi.md#create_sequence) | **POST** /v1/sequences | Create sequence |
| [**delete_sequence**](SequencesApi.md#delete_sequence) | **DELETE** /v1/sequences/{sequenceId} | Delete sequence |
| [**enroll_contacts**](SequencesApi.md#enroll_contacts) | **POST** /v1/sequences/{sequenceId}/enroll | Enroll contacts in a sequence |
| [**get_sequence**](SequencesApi.md#get_sequence) | **GET** /v1/sequences/{sequenceId} | Get sequence with steps |
| [**list_sequence_enrollments**](SequencesApi.md#list_sequence_enrollments) | **GET** /v1/sequences/{sequenceId}/enrollments | List enrollments for a sequence |
| [**list_sequences**](SequencesApi.md#list_sequences) | **GET** /v1/sequences | List sequences |
| [**pause_sequence**](SequencesApi.md#pause_sequence) | **POST** /v1/sequences/{sequenceId}/pause | Pause sequence |
| [**unenroll_contact**](SequencesApi.md#unenroll_contact) | **DELETE** /v1/sequences/{sequenceId}/enroll/{contactId} | Unenroll contact |
| [**update_sequence**](SequencesApi.md#update_sequence) | **PATCH** /v1/sequences/{sequenceId} | Update sequence |


## activate_sequence

> <ActivateSequence200Response> activate_sequence(sequence_id)

Activate sequence

Start a draft or paused sequence. The sequence must have at least one step.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SequencesApi.new
sequence_id = 'sequence_id_example' # String | 

begin
  # Activate sequence
  result = api_instance.activate_sequence(sequence_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->activate_sequence: #{e}"
end
```

#### Using the activate_sequence_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ActivateSequence200Response>, Integer, Hash)> activate_sequence_with_http_info(sequence_id)

```ruby
begin
  # Activate sequence
  data, status_code, headers = api_instance.activate_sequence_with_http_info(sequence_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ActivateSequence200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->activate_sequence_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sequence_id** | **String** |  |  |

### Return type

[**ActivateSequence200Response**](ActivateSequence200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## create_sequence

> <CreateSequence200Response> create_sequence(create_sequence_request)

Create sequence

Create a multi-step messaging sequence. Each step has a delay and a message or WhatsApp template.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SequencesApi.new
create_sequence_request = Zernio::CreateSequenceRequest.new({profile_id: 'profile_id_example', account_id: 'account_id_example', platform: 'instagram', name: 'name_example'}) # CreateSequenceRequest | 

begin
  # Create sequence
  result = api_instance.create_sequence(create_sequence_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->create_sequence: #{e}"
end
```

#### Using the create_sequence_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateSequence200Response>, Integer, Hash)> create_sequence_with_http_info(create_sequence_request)

```ruby
begin
  # Create sequence
  data, status_code, headers = api_instance.create_sequence_with_http_info(create_sequence_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateSequence200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->create_sequence_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_sequence_request** | [**CreateSequenceRequest**](CreateSequenceRequest.md) |  |  |

### Return type

[**CreateSequence200Response**](CreateSequence200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_sequence

> <UpdateYoutubeDefaultPlaylist200Response> delete_sequence(sequence_id)

Delete sequence

Permanently delete a sequence. Active enrollments are stopped.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SequencesApi.new
sequence_id = 'sequence_id_example' # String | 

begin
  # Delete sequence
  result = api_instance.delete_sequence(sequence_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->delete_sequence: #{e}"
end
```

#### Using the delete_sequence_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateYoutubeDefaultPlaylist200Response>, Integer, Hash)> delete_sequence_with_http_info(sequence_id)

```ruby
begin
  # Delete sequence
  data, status_code, headers = api_instance.delete_sequence_with_http_info(sequence_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateYoutubeDefaultPlaylist200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->delete_sequence_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sequence_id** | **String** |  |  |

### Return type

[**UpdateYoutubeDefaultPlaylist200Response**](UpdateYoutubeDefaultPlaylist200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## enroll_contacts

> <EnrollContacts200Response> enroll_contacts(sequence_id, enroll_contacts_request)

Enroll contacts in a sequence

Enroll one or more contacts into a sequence. Contacts already enrolled are skipped.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SequencesApi.new
sequence_id = 'sequence_id_example' # String | 
enroll_contacts_request = Zernio::EnrollContactsRequest.new({contact_ids: ['contact_ids_example']}) # EnrollContactsRequest | 

begin
  # Enroll contacts in a sequence
  result = api_instance.enroll_contacts(sequence_id, enroll_contacts_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->enroll_contacts: #{e}"
end
```

#### Using the enroll_contacts_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EnrollContacts200Response>, Integer, Hash)> enroll_contacts_with_http_info(sequence_id, enroll_contacts_request)

```ruby
begin
  # Enroll contacts in a sequence
  data, status_code, headers = api_instance.enroll_contacts_with_http_info(sequence_id, enroll_contacts_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EnrollContacts200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->enroll_contacts_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sequence_id** | **String** |  |  |
| **enroll_contacts_request** | [**EnrollContactsRequest**](EnrollContactsRequest.md) |  |  |

### Return type

[**EnrollContacts200Response**](EnrollContacts200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## get_sequence

> <GetSequence200Response> get_sequence(sequence_id)

Get sequence with steps

Returns a sequence with all its steps and enrollment stats.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SequencesApi.new
sequence_id = 'sequence_id_example' # String | 

begin
  # Get sequence with steps
  result = api_instance.get_sequence(sequence_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->get_sequence: #{e}"
end
```

#### Using the get_sequence_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetSequence200Response>, Integer, Hash)> get_sequence_with_http_info(sequence_id)

```ruby
begin
  # Get sequence with steps
  data, status_code, headers = api_instance.get_sequence_with_http_info(sequence_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetSequence200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->get_sequence_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sequence_id** | **String** |  |  |

### Return type

[**GetSequence200Response**](GetSequence200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_sequence_enrollments

> <ListSequenceEnrollments200Response> list_sequence_enrollments(sequence_id, opts)

List enrollments for a sequence

Returns enrolled contacts with their progress, status, and next scheduled step.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SequencesApi.new
sequence_id = 'sequence_id_example' # String | 
opts = {
  status: 'active', # String | 
  limit: 56, # Integer | 
  skip: 56 # Integer | 
}

begin
  # List enrollments for a sequence
  result = api_instance.list_sequence_enrollments(sequence_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->list_sequence_enrollments: #{e}"
end
```

#### Using the list_sequence_enrollments_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListSequenceEnrollments200Response>, Integer, Hash)> list_sequence_enrollments_with_http_info(sequence_id, opts)

```ruby
begin
  # List enrollments for a sequence
  data, status_code, headers = api_instance.list_sequence_enrollments_with_http_info(sequence_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListSequenceEnrollments200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->list_sequence_enrollments_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sequence_id** | **String** |  |  |
| **status** | **String** |  | [optional] |
| **limit** | **Integer** |  | [optional][default to 50] |
| **skip** | **Integer** |  | [optional][default to 0] |

### Return type

[**ListSequenceEnrollments200Response**](ListSequenceEnrollments200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_sequences

> <ListSequences200Response> list_sequences(opts)

List sequences

Returns sequences with enrollment stats. Filter by status, platform, or profile.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SequencesApi.new
opts = {
  profile_id: 'profile_id_example', # String | Filter by profile. Omit to list across all profiles
  status: 'draft', # String | 
  limit: 56, # Integer | 
  skip: 56 # Integer | 
}

begin
  # List sequences
  result = api_instance.list_sequences(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->list_sequences: #{e}"
end
```

#### Using the list_sequences_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListSequences200Response>, Integer, Hash)> list_sequences_with_http_info(opts)

```ruby
begin
  # List sequences
  data, status_code, headers = api_instance.list_sequences_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListSequences200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->list_sequences_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Filter by profile. Omit to list across all profiles | [optional] |
| **status** | **String** |  | [optional] |
| **limit** | **Integer** |  | [optional][default to 50] |
| **skip** | **Integer** |  | [optional][default to 0] |

### Return type

[**ListSequences200Response**](ListSequences200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## pause_sequence

> <ActivateSequence200Response> pause_sequence(sequence_id)

Pause sequence

Pause an active sequence. Enrolled contacts stop receiving messages until the sequence is reactivated.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SequencesApi.new
sequence_id = 'sequence_id_example' # String | 

begin
  # Pause sequence
  result = api_instance.pause_sequence(sequence_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->pause_sequence: #{e}"
end
```

#### Using the pause_sequence_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ActivateSequence200Response>, Integer, Hash)> pause_sequence_with_http_info(sequence_id)

```ruby
begin
  # Pause sequence
  data, status_code, headers = api_instance.pause_sequence_with_http_info(sequence_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ActivateSequence200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->pause_sequence_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sequence_id** | **String** |  |  |

### Return type

[**ActivateSequence200Response**](ActivateSequence200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## unenroll_contact

> <UpdateYoutubeDefaultPlaylist200Response> unenroll_contact(sequence_id, contact_id)

Unenroll contact

Remove a contact from a sequence. No further messages will be sent to this contact.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SequencesApi.new
sequence_id = 'sequence_id_example' # String | 
contact_id = 'contact_id_example' # String | 

begin
  # Unenroll contact
  result = api_instance.unenroll_contact(sequence_id, contact_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->unenroll_contact: #{e}"
end
```

#### Using the unenroll_contact_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateYoutubeDefaultPlaylist200Response>, Integer, Hash)> unenroll_contact_with_http_info(sequence_id, contact_id)

```ruby
begin
  # Unenroll contact
  data, status_code, headers = api_instance.unenroll_contact_with_http_info(sequence_id, contact_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateYoutubeDefaultPlaylist200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->unenroll_contact_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sequence_id** | **String** |  |  |
| **contact_id** | **String** |  |  |

### Return type

[**UpdateYoutubeDefaultPlaylist200Response**](UpdateYoutubeDefaultPlaylist200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_sequence

> <UpdateSequence200Response> update_sequence(sequence_id, opts)

Update sequence

Update a sequence's name, steps, or exit conditions. Steps can only be modified while the sequence is draft or paused.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SequencesApi.new
sequence_id = 'sequence_id_example' # String | 
opts = {
  update_sequence_request: Zernio::UpdateSequenceRequest.new # UpdateSequenceRequest | 
}

begin
  # Update sequence
  result = api_instance.update_sequence(sequence_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->update_sequence: #{e}"
end
```

#### Using the update_sequence_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateSequence200Response>, Integer, Hash)> update_sequence_with_http_info(sequence_id, opts)

```ruby
begin
  # Update sequence
  data, status_code, headers = api_instance.update_sequence_with_http_info(sequence_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateSequence200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SequencesApi->update_sequence_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sequence_id** | **String** |  |  |
| **update_sequence_request** | [**UpdateSequenceRequest**](UpdateSequenceRequest.md) |  | [optional] |

### Return type

[**UpdateSequence200Response**](UpdateSequence200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

