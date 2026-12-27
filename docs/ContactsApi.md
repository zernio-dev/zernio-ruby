# Zernio::ContactsApi

All URIs are relative to *https://zernio.com/api*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**autocomplete_contacts**](ContactsApi.md#autocomplete_contacts) | **GET** /v1/contacts/autocomplete | Search people |
| [**bulk_create_contacts**](ContactsApi.md#bulk_create_contacts) | **POST** /v1/contacts/bulk | Bulk create contacts |
| [**create_contact**](ContactsApi.md#create_contact) | **POST** /v1/contacts | Create contact |
| [**delete_contact**](ContactsApi.md#delete_contact) | **DELETE** /v1/contacts/{contactId} | Delete contact |
| [**get_contact**](ContactsApi.md#get_contact) | **GET** /v1/contacts/{contactId} | Get contact |
| [**get_contact_channels**](ContactsApi.md#get_contact_channels) | **GET** /v1/contacts/{contactId}/channels | List channels for a contact |
| [**list_contact_groups**](ContactsApi.md#list_contact_groups) | **GET** /v1/contacts/groups | List contact groups |
| [**list_contacts**](ContactsApi.md#list_contacts) | **GET** /v1/contacts | List contacts |
| [**update_contact**](ContactsApi.md#update_contact) | **PATCH** /v1/contacts/{contactId} | Update contact |


## autocomplete_contacts

> <AutocompleteContacts200Response> autocomplete_contacts(account_id, q, opts)

Search people

Finds people for an address field, read live from a Google or Microsoft account. Nothing is stored.  With the contacts area it searches the user's address book. With the directory area it also searches coworkers and the people the user mails: Microsoft ranks them by relevance, Google adds its Workspace directory and other contacts.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ContactsApi.new
account_id = 'account_id_example' # String | A Google or Microsoft account connected with the contacts or directory area.
q = 'q_example' # String | What the user typed: a name or the start of an email address.
opts = {
  limit: 56 # Integer | 
}

begin
  # Search people
  result = api_instance.autocomplete_contacts(account_id, q, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ContactsApi->autocomplete_contacts: #{e}"
end
```

#### Using the autocomplete_contacts_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AutocompleteContacts200Response>, Integer, Hash)> autocomplete_contacts_with_http_info(account_id, q, opts)

```ruby
begin
  # Search people
  data, status_code, headers = api_instance.autocomplete_contacts_with_http_info(account_id, q, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AutocompleteContacts200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ContactsApi->autocomplete_contacts_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | A Google or Microsoft account connected with the contacts or directory area. |  |
| **q** | **String** | What the user typed: a name or the start of an email address. |  |
| **limit** | **Integer** |  | [optional][default to 10] |

### Return type

[**AutocompleteContacts200Response**](AutocompleteContacts200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## bulk_create_contacts

> <BulkCreateContacts200Response> bulk_create_contacts(bulk_create_contacts_request)

Bulk create contacts

Import up to 1000 contacts at a time. Skips duplicates, merging any new tags onto the existing contact.  ### Accounts and platform  - accountId is required whenever contacts carry a platformIdentifier (or a row-level accountId). - platform is always derived from the resolved account, never used to decide whether channels are created. A mismatched platform 404s as account not found.  ### Per-contact validation  - When accountId is set, each contact must carry a platformIdentifier. A row missing it is rejected individually (reported in errors[], HTTP 200), not a 400 for the whole import. - On phone platforms (whatsapp, sms) the platformIdentifier is normalized to digits. A value that is not phone-shaped is rejected per contact and reported in errors[], not imported. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ContactsApi.new
bulk_create_contacts_request = Zernio::BulkCreateContactsRequest.new({profile_id: 'profile_id_example', contacts: [Zernio::BulkCreateContactsRequestContactsInner.new({name: 'name_example'})]}) # BulkCreateContactsRequest | 

begin
  # Bulk create contacts
  result = api_instance.bulk_create_contacts(bulk_create_contacts_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ContactsApi->bulk_create_contacts: #{e}"
end
```

#### Using the bulk_create_contacts_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<BulkCreateContacts200Response>, Integer, Hash)> bulk_create_contacts_with_http_info(bulk_create_contacts_request)

```ruby
begin
  # Bulk create contacts
  data, status_code, headers = api_instance.bulk_create_contacts_with_http_info(bulk_create_contacts_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <BulkCreateContacts200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ContactsApi->bulk_create_contacts_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **bulk_create_contacts_request** | [**BulkCreateContactsRequest**](BulkCreateContactsRequest.md) |  |  |

### Return type

[**BulkCreateContacts200Response**](BulkCreateContacts200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_contact

> <CreateContact200Response> create_contact(create_contact_request)

Create contact

Create a new contact. Optionally create a platform channel in the same request by providing accountId, platform, and platformIdentifier.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ContactsApi.new
create_contact_request = Zernio::CreateContactRequest.new({profile_id: 'profile_id_example', name: 'name_example'}) # CreateContactRequest | 

begin
  # Create contact
  result = api_instance.create_contact(create_contact_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ContactsApi->create_contact: #{e}"
end
```

#### Using the create_contact_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateContact200Response>, Integer, Hash)> create_contact_with_http_info(create_contact_request)

```ruby
begin
  # Create contact
  data, status_code, headers = api_instance.create_contact_with_http_info(create_contact_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateContact200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ContactsApi->create_contact_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_contact_request** | [**CreateContactRequest**](CreateContactRequest.md) |  |  |

### Return type

[**CreateContact200Response**](CreateContact200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_contact

> delete_contact(contact_id)

Delete contact

Permanently deletes a contact and all associated channels.  Conversations and messages stay until you delete them separately.  Within seven days, we clear personal details from earlier comment automation logs and runs that match the contact’s platform ID and the original account in this workspace. Later comments create new records.  We include deleted automations that we can still link to the account. Older logs without an account ID and records whose automation has lost that link stay unchanged.  This clears names, usernames, comment and reply text, follower details, collected email and phone numbers, and free text in errors and skip reasons. IDs, counts, billing, delivery records and tracked links remain. Links may contain personal data. Accounts stay connected and rules that prevent duplicate replies still apply.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ContactsApi.new
contact_id = 'contact_id_example' # String | 

begin
  # Delete contact
  api_instance.delete_contact(contact_id)
rescue Zernio::ApiError => e
  puts "Error when calling ContactsApi->delete_contact: #{e}"
end
```

#### Using the delete_contact_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_contact_with_http_info(contact_id)

```ruby
begin
  # Delete contact
  data, status_code, headers = api_instance.delete_contact_with_http_info(contact_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue Zernio::ApiError => e
  puts "Error when calling ContactsApi->delete_contact_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **contact_id** | **String** |  |  |

### Return type

nil (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_contact

> <GetContact200Response> get_contact(contact_id)

Get contact

Returns a contact with all associated messaging channels.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ContactsApi.new
contact_id = 'contact_id_example' # String | 

begin
  # Get contact
  result = api_instance.get_contact(contact_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ContactsApi->get_contact: #{e}"
end
```

#### Using the get_contact_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetContact200Response>, Integer, Hash)> get_contact_with_http_info(contact_id)

```ruby
begin
  # Get contact
  data, status_code, headers = api_instance.get_contact_with_http_info(contact_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetContact200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ContactsApi->get_contact_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **contact_id** | **String** |  |  |

### Return type

[**GetContact200Response**](GetContact200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_contact_channels

> <GetContactChannels200Response> get_contact_channels(contact_id)

List channels for a contact

Returns all messaging channels linked to a contact (e.g. Instagram DM, Telegram, WhatsApp).

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ContactsApi.new
contact_id = 'contact_id_example' # String | 

begin
  # List channels for a contact
  result = api_instance.get_contact_channels(contact_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ContactsApi->get_contact_channels: #{e}"
end
```

#### Using the get_contact_channels_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetContactChannels200Response>, Integer, Hash)> get_contact_channels_with_http_info(contact_id)

```ruby
begin
  # List channels for a contact
  data, status_code, headers = api_instance.get_contact_channels_with_http_info(contact_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetContactChannels200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ContactsApi->get_contact_channels_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **contact_id** | **String** |  |  |

### Return type

[**GetContactChannels200Response**](GetContactChannels200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_contact_groups

> <ListContactGroups200Response> list_contact_groups(account_id)

List contact groups

Lists the groups of a Google or Microsoft account's address book, read live from the provider: Google contact labels, and Outlook contact folders and categories. The account needs the contacts area.  Each group id is what synced contacts carry in their channel's metadata.groups, and what the group filter of GET /v1/contacts takes.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ContactsApi.new
account_id = 'account_id_example' # String | A Google or Microsoft account connected with the contacts area.

begin
  # List contact groups
  result = api_instance.list_contact_groups(account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ContactsApi->list_contact_groups: #{e}"
end
```

#### Using the list_contact_groups_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListContactGroups200Response>, Integer, Hash)> list_contact_groups_with_http_info(account_id)

```ruby
begin
  # List contact groups
  data, status_code, headers = api_instance.list_contact_groups_with_http_info(account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListContactGroups200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ContactsApi->list_contact_groups_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | A Google or Microsoft account connected with the contacts area. |  |

### Return type

[**ListContactGroups200Response**](ListContactGroups200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_contacts

> <ListContacts200Response> list_contacts(opts)

List contacts

List and search contacts for a profile. Supports filtering by tags, platform, subscription status, and text search on name, email and company.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ContactsApi.new
opts = {
  profile_id: 'profile_id_example', # String | Filter by profile. Omit to list across all profiles. Matches the profile recorded on the contact itself, which is set when the contact is created and is independent of the profile its account currently belongs to. Filter by accountId to list a contact through its channel instead.
  account_id: 'account_id_example', # String | Filter by the SocialAccount that owns the contact channel. Contacts are resolved through their channels, so the profileId contact filter is not applied while accountId is set. A profileId sent alongside is still access-checked and still scopes the returned filters.tags list.
  search: 'search_example', # String | Case-insensitive substring match on the contact name, email and company. Phone numbers and other platform identifiers are not matched: they live on the contact channel, not on the contact. To reach a contact from an inbox webhook, use the conversation.contactId it already carries.
  tag: 'tag_example', # String | 
  tags: 'tags_example', # String | Comma-separated tags, matches contacts carrying any of them
  platform: 'instagram', # String | 
  group: 'group_example', # String | A group id from GET /v1/contacts/groups, such as contactGroups/abc, folder:default or category:VIP. Returns the contacts the Google or Outlook contacts sync filed in that group on the account. Requires accountId. Memberships are not stored while content retention is off.
  is_subscribed: 'true', # String | 
  limit: 56, # Integer | 
  skip: 56 # Integer | 
}

begin
  # List contacts
  result = api_instance.list_contacts(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ContactsApi->list_contacts: #{e}"
end
```

#### Using the list_contacts_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListContacts200Response>, Integer, Hash)> list_contacts_with_http_info(opts)

```ruby
begin
  # List contacts
  data, status_code, headers = api_instance.list_contacts_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListContacts200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ContactsApi->list_contacts_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Filter by profile. Omit to list across all profiles. Matches the profile recorded on the contact itself, which is set when the contact is created and is independent of the profile its account currently belongs to. Filter by accountId to list a contact through its channel instead. | [optional] |
| **account_id** | **String** | Filter by the SocialAccount that owns the contact channel. Contacts are resolved through their channels, so the profileId contact filter is not applied while accountId is set. A profileId sent alongside is still access-checked and still scopes the returned filters.tags list. | [optional] |
| **search** | **String** | Case-insensitive substring match on the contact name, email and company. Phone numbers and other platform identifiers are not matched: they live on the contact channel, not on the contact. To reach a contact from an inbox webhook, use the conversation.contactId it already carries. | [optional] |
| **tag** | **String** |  | [optional] |
| **tags** | **String** | Comma-separated tags, matches contacts carrying any of them | [optional] |
| **platform** | **String** |  | [optional] |
| **group** | **String** | A group id from GET /v1/contacts/groups, such as contactGroups/abc, folder:default or category:VIP. Returns the contacts the Google or Outlook contacts sync filed in that group on the account. Requires accountId. Memberships are not stored while content retention is off. | [optional] |
| **is_subscribed** | **String** |  | [optional] |
| **limit** | **Integer** |  | [optional][default to 50] |
| **skip** | **Integer** |  | [optional][default to 0] |

### Return type

[**ListContacts200Response**](ListContacts200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_contact

> <UpdateContact200Response> update_contact(contact_id, opts)

Update contact

Update one or more fields on a contact. Only provided fields are changed.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ContactsApi.new
contact_id = 'contact_id_example' # String | 
opts = {
  update_contact_request: Zernio::UpdateContactRequest.new # UpdateContactRequest | 
}

begin
  # Update contact
  result = api_instance.update_contact(contact_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ContactsApi->update_contact: #{e}"
end
```

#### Using the update_contact_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateContact200Response>, Integer, Hash)> update_contact_with_http_info(contact_id, opts)

```ruby
begin
  # Update contact
  data, status_code, headers = api_instance.update_contact_with_http_info(contact_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateContact200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ContactsApi->update_contact_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **contact_id** | **String** |  |  |
| **update_contact_request** | [**UpdateContactRequest**](UpdateContactRequest.md) |  | [optional] |

### Return type

[**UpdateContact200Response**](UpdateContact200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

