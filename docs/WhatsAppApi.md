# Zernio::WhatsAppApi

All URIs are relative to *https://zernio.com/api*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**add_whats_app_group_participants**](WhatsAppApi.md#add_whats_app_group_participants) | **POST** /v1/whatsapp/wa-groups/{groupId}/participants | Add participants |
| [**approve_whats_app_group_join_requests**](WhatsAppApi.md#approve_whats_app_group_join_requests) | **POST** /v1/whatsapp/wa-groups/{groupId}/join-requests | Approve join requests |
| [**block_whats_app_users**](WhatsAppApi.md#block_whats_app_users) | **POST** /v1/whatsapp/block-users | Block users |
| [**create_whats_app_dataset**](WhatsAppApi.md#create_whats_app_dataset) | **POST** /v1/whatsapp/dataset | Provision CTWA dataset |
| [**create_whats_app_group_chat**](WhatsAppApi.md#create_whats_app_group_chat) | **POST** /v1/whatsapp/wa-groups | Create group |
| [**create_whats_app_group_invite_link**](WhatsAppApi.md#create_whats_app_group_invite_link) | **POST** /v1/whatsapp/wa-groups/{groupId}/invite-link | Create invite link |
| [**create_whats_app_template**](WhatsAppApi.md#create_whats_app_template) | **POST** /v1/whatsapp/templates | Create template |
| [**delete_whats_app_conversational_automation**](WhatsAppApi.md#delete_whats_app_conversational_automation) | **DELETE** /v1/whatsapp/conversational-automation | Clear ice breakers and commands |
| [**delete_whats_app_group_chat**](WhatsAppApi.md#delete_whats_app_group_chat) | **DELETE** /v1/whatsapp/wa-groups/{groupId} | Delete group |
| [**delete_whats_app_template**](WhatsAppApi.md#delete_whats_app_template) | **DELETE** /v1/whatsapp/templates/{templateName} | Delete template |
| [**delete_whats_app_template_by_id**](WhatsAppApi.md#delete_whats_app_template_by_id) | **DELETE** /v1/whatsapp/templates/id/{templateId} | Delete template by id |
| [**delete_whatsapp_business_username**](WhatsAppApi.md#delete_whatsapp_business_username) | **DELETE** /v1/whatsapp/business-profile/username | Delete business username |
| [**get_whats_app_block_status**](WhatsAppApi.md#get_whats_app_block_status) | **GET** /v1/whatsapp/block-users/status | Check if a user is blocked |
| [**get_whats_app_blocked_users**](WhatsAppApi.md#get_whats_app_blocked_users) | **GET** /v1/whatsapp/block-users | List blocked users |
| [**get_whats_app_business_profile**](WhatsAppApi.md#get_whats_app_business_profile) | **GET** /v1/whatsapp/business-profile | Get business profile |
| [**get_whats_app_commerce_settings**](WhatsAppApi.md#get_whats_app_commerce_settings) | **GET** /v1/whatsapp/commerce-settings | Get a number&#39;s commerce settings |
| [**get_whats_app_conversational_automation**](WhatsAppApi.md#get_whats_app_conversational_automation) | **GET** /v1/whatsapp/conversational-automation | Get ice breakers and commands |
| [**get_whats_app_dataset**](WhatsAppApi.md#get_whats_app_dataset) | **GET** /v1/whatsapp/dataset | Get CTWA conversions dataset |
| [**get_whats_app_display_name**](WhatsAppApi.md#get_whats_app_display_name) | **GET** /v1/whatsapp/business-profile/display-name | Get display name status |
| [**get_whats_app_group_chat**](WhatsAppApi.md#get_whats_app_group_chat) | **GET** /v1/whatsapp/wa-groups/{groupId} | Get group info |
| [**get_whats_app_media**](WhatsAppApi.md#get_whats_app_media) | **GET** /v1/whatsapp/media/{mediaId} | Download WhatsApp media |
| [**get_whats_app_template**](WhatsAppApi.md#get_whats_app_template) | **GET** /v1/whatsapp/templates/{templateName} | Get template |
| [**get_whats_app_template_by_id**](WhatsAppApi.md#get_whats_app_template_by_id) | **GET** /v1/whatsapp/templates/id/{templateId} | Get template by id |
| [**get_whats_app_templates**](WhatsAppApi.md#get_whats_app_templates) | **GET** /v1/whatsapp/templates | List templates |
| [**get_whatsapp_business_username**](WhatsAppApi.md#get_whatsapp_business_username) | **GET** /v1/whatsapp/business-profile/username | Get business username |
| [**get_whatsapp_business_username_suggestions**](WhatsAppApi.md#get_whatsapp_business_username_suggestions) | **GET** /v1/whatsapp/business-profile/username/suggestions | Get username suggestions |
| [**link_whats_app_catalog**](WhatsAppApi.md#link_whats_app_catalog) | **POST** /v1/whatsapp/catalogs | Link a catalog to a WhatsApp number |
| [**list_whats_app_account_events**](WhatsAppApi.md#list_whats_app_account_events) | **GET** /v1/whatsapp/account-events | List account notifications |
| [**list_whats_app_catalogs**](WhatsAppApi.md#list_whats_app_catalogs) | **GET** /v1/whatsapp/catalogs | List the catalogs linked to a WhatsApp number |
| [**list_whats_app_conversions**](WhatsAppApi.md#list_whats_app_conversions) | **GET** /v1/whatsapp/conversions | List conversion events |
| [**list_whats_app_group_chats**](WhatsAppApi.md#list_whats_app_group_chats) | **GET** /v1/whatsapp/wa-groups | List active groups |
| [**list_whats_app_group_join_requests**](WhatsAppApi.md#list_whats_app_group_join_requests) | **GET** /v1/whatsapp/wa-groups/{groupId}/join-requests | List join requests |
| [**register_whats_app_number**](WhatsAppApi.md#register_whats_app_number) | **POST** /v1/accounts/{accountId}/whatsapp/register | Register a connected WhatsApp number on the Cloud API |
| [**reject_whats_app_group_join_requests**](WhatsAppApi.md#reject_whats_app_group_join_requests) | **DELETE** /v1/whatsapp/wa-groups/{groupId}/join-requests | Reject join requests |
| [**remove_whats_app_group_participants**](WhatsAppApi.md#remove_whats_app_group_participants) | **DELETE** /v1/whatsapp/wa-groups/{groupId}/participants | Remove participants |
| [**request_whats_app_verification_code**](WhatsAppApi.md#request_whats_app_verification_code) | **POST** /v1/accounts/{accountId}/whatsapp/request-code | Request a Meta re-verification code for a BYO WhatsApp number |
| [**send_whats_app_conversion**](WhatsAppApi.md#send_whats_app_conversion) | **POST** /v1/whatsapp/conversions | Send WhatsApp conversion event |
| [**set_whats_app_conversational_automation**](WhatsAppApi.md#set_whats_app_conversational_automation) | **POST** /v1/whatsapp/conversational-automation | Set ice breakers and commands |
| [**set_whatsapp_business_username**](WhatsAppApi.md#set_whatsapp_business_username) | **POST** /v1/whatsapp/business-profile/username | Set business username |
| [**unblock_whats_app_users**](WhatsAppApi.md#unblock_whats_app_users) | **DELETE** /v1/whatsapp/block-users | Unblock users |
| [**unlink_whats_app_catalog**](WhatsAppApi.md#unlink_whats_app_catalog) | **DELETE** /v1/whatsapp/catalogs | Unlink a catalog from a WhatsApp number |
| [**update_whats_app_business_profile**](WhatsAppApi.md#update_whats_app_business_profile) | **POST** /v1/whatsapp/business-profile | Update business profile |
| [**update_whats_app_commerce_settings**](WhatsAppApi.md#update_whats_app_commerce_settings) | **PUT** /v1/whatsapp/commerce-settings | Update a number&#39;s commerce settings |
| [**update_whats_app_display_name**](WhatsAppApi.md#update_whats_app_display_name) | **POST** /v1/whatsapp/business-profile/display-name | Request display name change |
| [**update_whats_app_group_chat**](WhatsAppApi.md#update_whats_app_group_chat) | **POST** /v1/whatsapp/wa-groups/{groupId} | Update group settings |
| [**update_whats_app_template**](WhatsAppApi.md#update_whats_app_template) | **PATCH** /v1/whatsapp/templates/{templateName} | Update template |
| [**update_whats_app_template_by_id**](WhatsAppApi.md#update_whats_app_template_by_id) | **PATCH** /v1/whatsapp/templates/id/{templateId} | Update template by id |
| [**upload_whats_app_profile_photo**](WhatsAppApi.md#upload_whats_app_profile_photo) | **POST** /v1/whatsapp/business-profile/photo | Upload profile picture |
| [**verify_whats_app_number**](WhatsAppApi.md#verify_whats_app_number) | **POST** /v1/accounts/{accountId}/whatsapp/verify-code | Verify the Meta re-verification code for a BYO WhatsApp number |


## add_whats_app_group_participants

> <UnpublishPost200Response> add_whats_app_group_participants(group_id, account_id, add_whats_app_group_participants_request)

Add participants

Add participants to a WhatsApp group. Maximum 8 participants per request. A group holds at most 8 participants in total (a Meta limit), so later requests cannot grow a group past 8. Meta documents groups as invite-only, so people normally join through the group's invite link.  Not available on [Coexistence](/platforms/whatsapp/connect#whatsapp-business-app-coexistence) numbers. Requires a Cloud API-only number. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
group_id = 'group_id_example' # String | Group ID
account_id = 'account_id_example' # String | WhatsApp account ID
add_whats_app_group_participants_request = Zernio::AddWhatsAppGroupParticipantsRequest.new({phone_numbers: ['phone_numbers_example']}) # AddWhatsAppGroupParticipantsRequest | 

begin
  # Add participants
  result = api_instance.add_whats_app_group_participants(group_id, account_id, add_whats_app_group_participants_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->add_whats_app_group_participants: #{e}"
end
```

#### Using the add_whats_app_group_participants_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UnpublishPost200Response>, Integer, Hash)> add_whats_app_group_participants_with_http_info(group_id, account_id, add_whats_app_group_participants_request)

```ruby
begin
  # Add participants
  data, status_code, headers = api_instance.add_whats_app_group_participants_with_http_info(group_id, account_id, add_whats_app_group_participants_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UnpublishPost200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->add_whats_app_group_participants_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **group_id** | **String** | Group ID |  |
| **account_id** | **String** | WhatsApp account ID |  |
| **add_whats_app_group_participants_request** | [**AddWhatsAppGroupParticipantsRequest**](AddWhatsAppGroupParticipantsRequest.md) |  |  |

### Return type

[**UnpublishPost200Response**](UnpublishPost200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## approve_whats_app_group_join_requests

> <UnpublishPost200Response> approve_whats_app_group_join_requests(group_id, account_id, approve_whats_app_group_join_requests_request)

Approve join requests

Approve pending join requests for a WhatsApp group.  Not available on [Coexistence](/platforms/whatsapp/connect#whatsapp-business-app-coexistence) numbers. Requires a Cloud API-only number. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
group_id = 'group_id_example' # String | Group ID
account_id = 'account_id_example' # String | WhatsApp account ID
approve_whats_app_group_join_requests_request = Zernio::ApproveWhatsAppGroupJoinRequestsRequest.new({phone_numbers: ['phone_numbers_example']}) # ApproveWhatsAppGroupJoinRequestsRequest | 

begin
  # Approve join requests
  result = api_instance.approve_whats_app_group_join_requests(group_id, account_id, approve_whats_app_group_join_requests_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->approve_whats_app_group_join_requests: #{e}"
end
```

#### Using the approve_whats_app_group_join_requests_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UnpublishPost200Response>, Integer, Hash)> approve_whats_app_group_join_requests_with_http_info(group_id, account_id, approve_whats_app_group_join_requests_request)

```ruby
begin
  # Approve join requests
  data, status_code, headers = api_instance.approve_whats_app_group_join_requests_with_http_info(group_id, account_id, approve_whats_app_group_join_requests_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UnpublishPost200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->approve_whats_app_group_join_requests_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **group_id** | **String** | Group ID |  |
| **account_id** | **String** | WhatsApp account ID |  |
| **approve_whats_app_group_join_requests_request** | [**ApproveWhatsAppGroupJoinRequestsRequest**](ApproveWhatsAppGroupJoinRequestsRequest.md) |  |  |

### Return type

[**UnpublishPost200Response**](UnpublishPost200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## block_whats_app_users

> <BlockWhatsAppUsers200Response> block_whats_app_users(block_whats_app_users_request)

Block users

Block one or more WhatsApp users on this number. Blocked users cannot message your number or see that you are online, and your sends to them return an error.  ### Meta constraints  These are surfaced per-user in `failed`; the request itself still succeeds for the rest of the batch.  - Only users who messaged your business within the last 24 hours can be blocked (failures outside the window report \"Re-engagement required\"). - Up to 1,000 users per request; the blocklist caps at 64,000. - Other WhatsApp Business accounts cannot be blocked. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
block_whats_app_users_request = Zernio::BlockWhatsAppUsersRequest.new({account_id: 'account_id_example', users: ['users_example']}) # BlockWhatsAppUsersRequest | 

begin
  # Block users
  result = api_instance.block_whats_app_users(block_whats_app_users_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->block_whats_app_users: #{e}"
end
```

#### Using the block_whats_app_users_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<BlockWhatsAppUsers200Response>, Integer, Hash)> block_whats_app_users_with_http_info(block_whats_app_users_request)

```ruby
begin
  # Block users
  data, status_code, headers = api_instance.block_whats_app_users_with_http_info(block_whats_app_users_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <BlockWhatsAppUsers200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->block_whats_app_users_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **block_whats_app_users_request** | [**BlockWhatsAppUsersRequest**](BlockWhatsAppUsersRequest.md) |  |  |

### Return type

[**BlockWhatsAppUsers200Response**](BlockWhatsAppUsers200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_whats_app_dataset

> <CreateWhatsAppDataset200Response> create_whats_app_dataset(delete_whatsapp_business_username_request)

Provision CTWA dataset

Creates (or fetches, if one already exists) the Meta dataset that Click-to-WhatsApp ad events are reported against via the Conversions API, and persists its ID on the account as `metadata.metaCapiDatasetId`.  The call is GET-first idempotent: a WABA can only own one CTWA dataset, so a second call after a successful provision is a safe no-op that returns the same ID with `created: false`.  Requires the connected WhatsApp account's token to carry the `whatsapp_business_manage_events` permission. If the permission is missing the endpoint returns 422 with a message asking the user to reconnect the account. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
delete_whatsapp_business_username_request = Zernio::DeleteWhatsappBusinessUsernameRequest.new({account_id: 'account_id_example'}) # DeleteWhatsappBusinessUsernameRequest | 

begin
  # Provision CTWA dataset
  result = api_instance.create_whats_app_dataset(delete_whatsapp_business_username_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->create_whats_app_dataset: #{e}"
end
```

#### Using the create_whats_app_dataset_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateWhatsAppDataset200Response>, Integer, Hash)> create_whats_app_dataset_with_http_info(delete_whatsapp_business_username_request)

```ruby
begin
  # Provision CTWA dataset
  data, status_code, headers = api_instance.create_whats_app_dataset_with_http_info(delete_whatsapp_business_username_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateWhatsAppDataset200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->create_whats_app_dataset_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **delete_whatsapp_business_username_request** | [**DeleteWhatsappBusinessUsernameRequest**](DeleteWhatsappBusinessUsernameRequest.md) |  |  |

### Return type

[**CreateWhatsAppDataset200Response**](CreateWhatsAppDataset200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_whats_app_group_chat

> <CreateWhatsAppGroupChat201Response> create_whats_app_group_chat(create_whats_app_group_chat_request)

Create group

Create a new WhatsApp group chat. Returns the group ID and optionally an invite link.  Not available on [Coexistence](/platforms/whatsapp/connect#whatsapp-business-app-coexistence) numbers. Requires a Cloud API-only number. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
create_whats_app_group_chat_request = Zernio::CreateWhatsAppGroupChatRequest.new({account_id: 'account_id_example', subject: 'subject_example'}) # CreateWhatsAppGroupChatRequest | 

begin
  # Create group
  result = api_instance.create_whats_app_group_chat(create_whats_app_group_chat_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->create_whats_app_group_chat: #{e}"
end
```

#### Using the create_whats_app_group_chat_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateWhatsAppGroupChat201Response>, Integer, Hash)> create_whats_app_group_chat_with_http_info(create_whats_app_group_chat_request)

```ruby
begin
  # Create group
  data, status_code, headers = api_instance.create_whats_app_group_chat_with_http_info(create_whats_app_group_chat_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateWhatsAppGroupChat201Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->create_whats_app_group_chat_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_whats_app_group_chat_request** | [**CreateWhatsAppGroupChatRequest**](CreateWhatsAppGroupChatRequest.md) |  |  |

### Return type

[**CreateWhatsAppGroupChat201Response**](CreateWhatsAppGroupChat201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_whats_app_group_invite_link

> <CreateWhatsAppGroupInviteLink200Response> create_whats_app_group_invite_link(group_id, account_id)

Create invite link

Create a new invite link for a WhatsApp group. The previous link is revoked.  Not available on [Coexistence](/platforms/whatsapp/connect#whatsapp-business-app-coexistence) numbers. Requires a Cloud API-only number. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
group_id = 'group_id_example' # String | Group ID
account_id = 'account_id_example' # String | WhatsApp account ID

begin
  # Create invite link
  result = api_instance.create_whats_app_group_invite_link(group_id, account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->create_whats_app_group_invite_link: #{e}"
end
```

#### Using the create_whats_app_group_invite_link_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateWhatsAppGroupInviteLink200Response>, Integer, Hash)> create_whats_app_group_invite_link_with_http_info(group_id, account_id)

```ruby
begin
  # Create invite link
  data, status_code, headers = api_instance.create_whats_app_group_invite_link_with_http_info(group_id, account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateWhatsAppGroupInviteLink200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->create_whats_app_group_invite_link_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **group_id** | **String** | Group ID |  |
| **account_id** | **String** | WhatsApp account ID |  |

### Return type

[**CreateWhatsAppGroupInviteLink200Response**](CreateWhatsAppGroupInviteLink200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## create_whats_app_template

> <CreateWhatsAppTemplate200Response> create_whats_app_template(create_whats_app_template_request)

Create template

Create a new message template. Supports two modes:  Custom template: Provide components with your own content. Submitted to Meta for review (can take up to 24h). Meta refuses a text that starts or ends with a variable such as {{1}}, or that has too many variables for its length.  Library template: Provide library_template_name instead of components to use a pre-built template from Meta's template library. Library templates are pre-approved (no review wait). You can optionally customize parameters and buttons via library_template_body_inputs and library_template_button_inputs.  Browse available library templates at: https://business.facebook.com/wa/manage/message-templates/ 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
create_whats_app_template_request = Zernio::CreateWhatsAppTemplateRequest.new({account_id: 'account_id_example', name: 'name_example', category: 'AUTHENTICATION', language: 'language_example'}) # CreateWhatsAppTemplateRequest | 

begin
  # Create template
  result = api_instance.create_whats_app_template(create_whats_app_template_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->create_whats_app_template: #{e}"
end
```

#### Using the create_whats_app_template_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateWhatsAppTemplate200Response>, Integer, Hash)> create_whats_app_template_with_http_info(create_whats_app_template_request)

```ruby
begin
  # Create template
  data, status_code, headers = api_instance.create_whats_app_template_with_http_info(create_whats_app_template_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateWhatsAppTemplate200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->create_whats_app_template_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_whats_app_template_request** | [**CreateWhatsAppTemplateRequest**](CreateWhatsAppTemplateRequest.md) |  |  |

### Return type

[**CreateWhatsAppTemplate200Response**](CreateWhatsAppTemplate200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_whats_app_conversational_automation

> <UpdateYoutubeDefaultPlaylist200Response> delete_whats_app_conversational_automation(account_id)

Clear ice breakers and commands

Remove every prompt and command and turn the welcome message off.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | WhatsApp account ID

begin
  # Clear ice breakers and commands
  result = api_instance.delete_whats_app_conversational_automation(account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->delete_whats_app_conversational_automation: #{e}"
end
```

#### Using the delete_whats_app_conversational_automation_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateYoutubeDefaultPlaylist200Response>, Integer, Hash)> delete_whats_app_conversational_automation_with_http_info(account_id)

```ruby
begin
  # Clear ice breakers and commands
  data, status_code, headers = api_instance.delete_whats_app_conversational_automation_with_http_info(account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateYoutubeDefaultPlaylist200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->delete_whats_app_conversational_automation_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |

### Return type

[**UpdateYoutubeDefaultPlaylist200Response**](UpdateYoutubeDefaultPlaylist200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_whats_app_group_chat

> <UnpublishPost200Response> delete_whats_app_group_chat(group_id, account_id)

Delete group

Delete a WhatsApp group and remove all participants.  Not available on [Coexistence](/platforms/whatsapp/connect#whatsapp-business-app-coexistence) numbers. Requires a Cloud API-only number. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
group_id = 'group_id_example' # String | Group ID
account_id = 'account_id_example' # String | WhatsApp account ID

begin
  # Delete group
  result = api_instance.delete_whats_app_group_chat(group_id, account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->delete_whats_app_group_chat: #{e}"
end
```

#### Using the delete_whats_app_group_chat_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UnpublishPost200Response>, Integer, Hash)> delete_whats_app_group_chat_with_http_info(group_id, account_id)

```ruby
begin
  # Delete group
  data, status_code, headers = api_instance.delete_whats_app_group_chat_with_http_info(group_id, account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UnpublishPost200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->delete_whats_app_group_chat_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **group_id** | **String** | Group ID |  |
| **account_id** | **String** | WhatsApp account ID |  |

### Return type

[**UnpublishPost200Response**](UnpublishPost200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_whats_app_template

> <DeleteWhatsAppTemplate200Response> delete_whats_app_template(template_name, account_id, opts)

Delete template

Permanently delete a message template.  **Without `language` this deletes every language variant of the name** (Meta's own contract for deletion by name). Pass `language` to delete one variant only; the response `scope` says which happened. Meta keeps a deleted approved template in `PENDING_DELETION` for a while and the name cannot be reused for 30 days. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
template_name = 'template_name_example' # String | Template name (the family).
account_id = 'account_id_example' # String | WhatsApp account ID
opts = {
  language: 'language_example' # String | Delete only this language variant (e.g. es). Omit to delete the whole family.
}

begin
  # Delete template
  result = api_instance.delete_whats_app_template(template_name, account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->delete_whats_app_template: #{e}"
end
```

#### Using the delete_whats_app_template_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DeleteWhatsAppTemplate200Response>, Integer, Hash)> delete_whats_app_template_with_http_info(template_name, account_id, opts)

```ruby
begin
  # Delete template
  data, status_code, headers = api_instance.delete_whats_app_template_with_http_info(template_name, account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DeleteWhatsAppTemplate200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->delete_whats_app_template_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **template_name** | **String** | Template name (the family). |  |
| **account_id** | **String** | WhatsApp account ID |  |
| **language** | **String** | Delete only this language variant (e.g. es). Omit to delete the whole family. | [optional] |

### Return type

[**DeleteWhatsAppTemplate200Response**](DeleteWhatsAppTemplate200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_whats_app_template_by_id

> <DeleteWhatsAppTemplateById200Response> delete_whats_app_template_by_id(template_id, account_id)

Delete template by id

Delete one language variant by its Meta id. Other languages of the same name are untouched. The name cannot be reused for 30 days once its last variant is deleted. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
template_id = 'template_id_example' # String | Meta template id (numeric).
account_id = 'account_id_example' # String | WhatsApp account ID

begin
  # Delete template by id
  result = api_instance.delete_whats_app_template_by_id(template_id, account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->delete_whats_app_template_by_id: #{e}"
end
```

#### Using the delete_whats_app_template_by_id_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DeleteWhatsAppTemplateById200Response>, Integer, Hash)> delete_whats_app_template_by_id_with_http_info(template_id, account_id)

```ruby
begin
  # Delete template by id
  data, status_code, headers = api_instance.delete_whats_app_template_by_id_with_http_info(template_id, account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DeleteWhatsAppTemplateById200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->delete_whats_app_template_by_id_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **template_id** | **String** | Meta template id (numeric). |  |
| **account_id** | **String** | WhatsApp account ID |  |

### Return type

[**DeleteWhatsAppTemplateById200Response**](DeleteWhatsAppTemplateById200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_whatsapp_business_username

> <UpdateYoutubeDefaultPlaylist200Response> delete_whatsapp_business_username(delete_whatsapp_business_username_request)

Delete business username

Release the currently claimed WhatsApp Business username from the account. After deletion the username becomes available for other accounts to claim. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
delete_whatsapp_business_username_request = Zernio::DeleteWhatsappBusinessUsernameRequest.new({account_id: 'account_id_example'}) # DeleteWhatsappBusinessUsernameRequest | 

begin
  # Delete business username
  result = api_instance.delete_whatsapp_business_username(delete_whatsapp_business_username_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->delete_whatsapp_business_username: #{e}"
end
```

#### Using the delete_whatsapp_business_username_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateYoutubeDefaultPlaylist200Response>, Integer, Hash)> delete_whatsapp_business_username_with_http_info(delete_whatsapp_business_username_request)

```ruby
begin
  # Delete business username
  data, status_code, headers = api_instance.delete_whatsapp_business_username_with_http_info(delete_whatsapp_business_username_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateYoutubeDefaultPlaylist200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->delete_whatsapp_business_username_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **delete_whatsapp_business_username_request** | [**DeleteWhatsappBusinessUsernameRequest**](DeleteWhatsappBusinessUsernameRequest.md) |  |  |

### Return type

[**UpdateYoutubeDefaultPlaylist200Response**](UpdateYoutubeDefaultPlaylist200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## get_whats_app_block_status

> <GetWhatsAppBlockStatus200Response> get_whats_app_block_status(account_id, user)

Check if a user is blocked

Definitive blocked-state lookup for a single contact. Meta exposes no membership endpoint, so this reads Zernio's blocklist mirror (kept in sync by the block/unblock endpoints; the first call per account backfills the mirror from Meta's full list). Constant-time regardless of blocklist size.  While the mirror is still being copied from Meta, the call answers 503 with Retry-After instead of a non-definitive answer. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | 
user = 'user_example' # String | Consumer wa_id or E.164 phone (leading + optional)

begin
  # Check if a user is blocked
  result = api_instance.get_whats_app_block_status(account_id, user)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_block_status: #{e}"
end
```

#### Using the get_whats_app_block_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsAppBlockStatus200Response>, Integer, Hash)> get_whats_app_block_status_with_http_info(account_id, user)

```ruby
begin
  # Check if a user is blocked
  data, status_code, headers = api_instance.get_whats_app_block_status_with_http_info(account_id, user)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsAppBlockStatus200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_block_status_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |
| **user** | **String** | Consumer wa_id or E.164 phone (leading + optional) |  |

### Return type

[**GetWhatsAppBlockStatus200Response**](GetWhatsAppBlockStatus200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_whats_app_blocked_users

> <GetWhatsAppBlockedUsers200Response> get_whats_app_blocked_users(account_id, opts)

List blocked users

List the WhatsApp users blocked on this number. Cursor-paginated; pass `nextCursor` back as `after` to fetch the next page. The blocklist holds up to 64,000 users. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | WhatsApp account ID
opts = {
  limit: 56, # Integer | Page size.
  after: 'after_example' # String | Cursor from a previous response's `nextCursor`.
}

begin
  # List blocked users
  result = api_instance.get_whats_app_blocked_users(account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_blocked_users: #{e}"
end
```

#### Using the get_whats_app_blocked_users_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsAppBlockedUsers200Response>, Integer, Hash)> get_whats_app_blocked_users_with_http_info(account_id, opts)

```ruby
begin
  # List blocked users
  data, status_code, headers = api_instance.get_whats_app_blocked_users_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsAppBlockedUsers200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_blocked_users_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |
| **limit** | **Integer** | Page size. | [optional] |
| **after** | **String** | Cursor from a previous response&#39;s &#x60;nextCursor&#x60;. | [optional] |

### Return type

[**GetWhatsAppBlockedUsers200Response**](GetWhatsAppBlockedUsers200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_whats_app_business_profile

> <GetWhatsAppBusinessProfile200Response> get_whats_app_business_profile(account_id)

Get business profile

Retrieve the WhatsApp Business profile for the account (about, address, description, email, websites, etc.). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | WhatsApp account ID

begin
  # Get business profile
  result = api_instance.get_whats_app_business_profile(account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_business_profile: #{e}"
end
```

#### Using the get_whats_app_business_profile_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsAppBusinessProfile200Response>, Integer, Hash)> get_whats_app_business_profile_with_http_info(account_id)

```ruby
begin
  # Get business profile
  data, status_code, headers = api_instance.get_whats_app_business_profile_with_http_info(account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsAppBusinessProfile200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_business_profile_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |

### Return type

[**GetWhatsAppBusinessProfile200Response**](GetWhatsAppBusinessProfile200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_whats_app_commerce_settings

> <GetWhatsAppCommerceSettings200Response> get_whats_app_commerce_settings(account_id, opts)

Get a number's commerce settings

Whether the linked catalog is shown on the business profile (`isCatalogVisible`) and whether customers can build a cart (`isCartEnabled`).

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | WhatsApp account ID
opts = {
  catalog_account_id: 'catalog_account_id_example' # String | A facebook, instagram or metaads account whose Meta login carries catalog_management; its token performs the call instead of the account's own. Add the permission once per login with Connect catalogs, in the Catalogs tab of the dashboard
}

begin
  # Get a number's commerce settings
  result = api_instance.get_whats_app_commerce_settings(account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_commerce_settings: #{e}"
end
```

#### Using the get_whats_app_commerce_settings_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsAppCommerceSettings200Response>, Integer, Hash)> get_whats_app_commerce_settings_with_http_info(account_id, opts)

```ruby
begin
  # Get a number's commerce settings
  data, status_code, headers = api_instance.get_whats_app_commerce_settings_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsAppCommerceSettings200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_commerce_settings_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |
| **catalog_account_id** | **String** | A facebook, instagram or metaads account whose Meta login carries catalog_management; its token performs the call instead of the account&#39;s own. Add the permission once per login with Connect catalogs, in the Catalogs tab of the dashboard | [optional] |

### Return type

[**GetWhatsAppCommerceSettings200Response**](GetWhatsAppCommerceSettings200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_whats_app_conversational_automation

> <GetWhatsAppConversationalAutomation200Response> get_whats_app_conversational_automation(account_id)

Get ice breakers and commands

Read the number's conversational automation (Meta's `conversational_automation`): ice breaker prompts, slash commands and the welcome-message flag. A number with none set returns the empty configuration.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | WhatsApp account ID

begin
  # Get ice breakers and commands
  result = api_instance.get_whats_app_conversational_automation(account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_conversational_automation: #{e}"
end
```

#### Using the get_whats_app_conversational_automation_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsAppConversationalAutomation200Response>, Integer, Hash)> get_whats_app_conversational_automation_with_http_info(account_id)

```ruby
begin
  # Get ice breakers and commands
  data, status_code, headers = api_instance.get_whats_app_conversational_automation_with_http_info(account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsAppConversationalAutomation200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_conversational_automation_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |

### Return type

[**GetWhatsAppConversationalAutomation200Response**](GetWhatsAppConversationalAutomation200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_whats_app_dataset

> <GetWhatsAppDataset200Response> get_whats_app_dataset(account_id)

Get CTWA conversions dataset

Returns the Meta Click-to-WhatsApp conversions dataset currently linked to the WhatsApp account, if one has been provisioned. Reads only from the stored `metadata.metaCapiDatasetId`, never hits Meta, never creates a dataset. Use this to detect whether `POST /v1/whatsapp/conversions` is configured for an account. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | WhatsApp account ID

begin
  # Get CTWA conversions dataset
  result = api_instance.get_whats_app_dataset(account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_dataset: #{e}"
end
```

#### Using the get_whats_app_dataset_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsAppDataset200Response>, Integer, Hash)> get_whats_app_dataset_with_http_info(account_id)

```ruby
begin
  # Get CTWA conversions dataset
  data, status_code, headers = api_instance.get_whats_app_dataset_with_http_info(account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsAppDataset200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_dataset_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |

### Return type

[**GetWhatsAppDataset200Response**](GetWhatsAppDataset200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_whats_app_display_name

> <GetWhatsAppDisplayName200Response> get_whats_app_display_name(account_id)

Get display name status

Fetch the current display name and its Meta review status for a WhatsApp Business account. Display name changes require Meta approval and can take 1-3 business days. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | WhatsApp account ID

begin
  # Get display name status
  result = api_instance.get_whats_app_display_name(account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_display_name: #{e}"
end
```

#### Using the get_whats_app_display_name_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsAppDisplayName200Response>, Integer, Hash)> get_whats_app_display_name_with_http_info(account_id)

```ruby
begin
  # Get display name status
  data, status_code, headers = api_instance.get_whats_app_display_name_with_http_info(account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsAppDisplayName200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_display_name_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |

### Return type

[**GetWhatsAppDisplayName200Response**](GetWhatsAppDisplayName200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_whats_app_group_chat

> <GetWhatsAppGroupChat200Response> get_whats_app_group_chat(group_id, account_id)

Get group info

Retrieve metadata about a WhatsApp group including subject, description, participants, and settings.  Not available on [Coexistence](/platforms/whatsapp/connect#whatsapp-business-app-coexistence) numbers. Requires a Cloud API-only number. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
group_id = 'group_id_example' # String | Group ID
account_id = 'account_id_example' # String | WhatsApp account ID

begin
  # Get group info
  result = api_instance.get_whats_app_group_chat(group_id, account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_group_chat: #{e}"
end
```

#### Using the get_whats_app_group_chat_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsAppGroupChat200Response>, Integer, Hash)> get_whats_app_group_chat_with_http_info(group_id, account_id)

```ruby
begin
  # Get group info
  data, status_code, headers = api_instance.get_whats_app_group_chat_with_http_info(group_id, account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsAppGroupChat200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_group_chat_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **group_id** | **String** | Group ID |  |
| **account_id** | **String** | WhatsApp account ID |  |

### Return type

[**GetWhatsAppGroupChat200Response**](GetWhatsAppGroupChat200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_whats_app_media

> File get_whats_app_media(media_id, account_id)

Download WhatsApp media

Streams the binary for a WhatsApp attachment. This is the endpoint the `url` on a WhatsApp `attachments[]` entry points at, in both the `message.received` webhook and the List messages response.  ### This is an authenticated endpoint, not a public link  Send `Authorization: Bearer <your API key>` exactly as you would for any other call. Passing the URL straight to a browser, an LLM vision API, or a no-code \"download file\" step without the header returns `401`.  This is the most common integration mistake on this endpoint. It differs from Instagram, Facebook and Telegram, whose `attachments[].url` is a direct CDN link that needs no header.  ### Fetch on receipt, not lazily  WhatsApp media lives in Meta's media store, not ours, and it is removed after a limited retention window (currently 7 days, and Meta has been dropping some inbound media sooner).  Once Meta drops it the media is unrecoverable and this endpoint answers `400` permanently, so retrying will never succeed. Download and store the bytes when the webhook arrives. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
media_id = 'media_id_example' # String | The media id from `attachments[].payload.id`.
account_id = 'account_id_example' # String | The WhatsApp account that received the media.

begin
  # Download WhatsApp media
  result = api_instance.get_whats_app_media(media_id, account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_media: #{e}"
end
```

#### Using the get_whats_app_media_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(File, Integer, Hash)> get_whats_app_media_with_http_info(media_id, account_id)

```ruby
begin
  # Download WhatsApp media
  data, status_code, headers = api_instance.get_whats_app_media_with_http_info(media_id, account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => File
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_media_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **media_id** | **String** | The media id from &#x60;attachments[].payload.id&#x60;. |  |
| **account_id** | **String** | The WhatsApp account that received the media. |  |

### Return type

**File**

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/octet-stream, application/json


## get_whats_app_template

> <GetWhatsAppTemplate200Response> get_whats_app_template(template_name, account_id, opts)

Get template

Retrieve one message template variant by name.  Meta stores one template per **name + language**, so a name identifies a family of variants, each with its own Meta id. Pass `language` to address one variant.  ### How the variant is resolved  - Without `language`, a name with a single variant resolves to that variant. - Without `language`, a name with several returns `409 ambiguous_template` with `details.languages`. - A bare language (`es`) matches a single regional variant (`es_ES`). If the family has several regional variants for it, that is also a 409. - A full code (`es_ES`) must match exactly.  Variants in `PENDING_DELETION` are not part of the family. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
template_name = 'template_name_example' # String | Template name (the family).
account_id = 'account_id_example' # String | WhatsApp account ID
opts = {
  language: 'language_example' # String | Language code of the variant (e.g. en_US, es, pt_BR). Required when the family has several languages.
}

begin
  # Get template
  result = api_instance.get_whats_app_template(template_name, account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_template: #{e}"
end
```

#### Using the get_whats_app_template_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsAppTemplate200Response>, Integer, Hash)> get_whats_app_template_with_http_info(template_name, account_id, opts)

```ruby
begin
  # Get template
  data, status_code, headers = api_instance.get_whats_app_template_with_http_info(template_name, account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsAppTemplate200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_template_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **template_name** | **String** | Template name (the family). |  |
| **account_id** | **String** | WhatsApp account ID |  |
| **language** | **String** | Language code of the variant (e.g. en_US, es, pt_BR). Required when the family has several languages. | [optional] |

### Return type

[**GetWhatsAppTemplate200Response**](GetWhatsAppTemplate200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_whats_app_template_by_id

> <GetWhatsAppTemplate200Response> get_whats_app_template_by_id(template_id, account_id)

Get template by id

Retrieve one template variant by its Meta id, the id every variant of a family has on its own and the one the `whatsapp.template.status_updated` webhook carries. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
template_id = 'template_id_example' # String | Meta template id (numeric).
account_id = 'account_id_example' # String | WhatsApp account ID

begin
  # Get template by id
  result = api_instance.get_whats_app_template_by_id(template_id, account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_template_by_id: #{e}"
end
```

#### Using the get_whats_app_template_by_id_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsAppTemplate200Response>, Integer, Hash)> get_whats_app_template_by_id_with_http_info(template_id, account_id)

```ruby
begin
  # Get template by id
  data, status_code, headers = api_instance.get_whats_app_template_by_id_with_http_info(template_id, account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsAppTemplate200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_template_by_id_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **template_id** | **String** | Meta template id (numeric). |  |
| **account_id** | **String** | WhatsApp account ID |  |

### Return type

[**GetWhatsAppTemplate200Response**](GetWhatsAppTemplate200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_whats_app_templates

> <GetWhatsAppTemplates200Response> get_whats_app_templates(account_id, opts)

List templates

List message templates for the WhatsApp Business Account (WABA) associated with the given account. Templates are fetched directly from the WhatsApp Cloud API. One entry per **name + language**: a multi-language template appears once per language, each with its own Meta `id`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | WhatsApp account ID
opts = {
  name: 'name_example', # String | Exact template name; returns every language variant of that family.
  language: 'language_example', # String | Exact language code (e.g. en_US).
  status: 'APPROVED' # String | 
}

begin
  # List templates
  result = api_instance.get_whats_app_templates(account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_templates: #{e}"
end
```

#### Using the get_whats_app_templates_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsAppTemplates200Response>, Integer, Hash)> get_whats_app_templates_with_http_info(account_id, opts)

```ruby
begin
  # List templates
  data, status_code, headers = api_instance.get_whats_app_templates_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsAppTemplates200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whats_app_templates_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |
| **name** | **String** | Exact template name; returns every language variant of that family. | [optional] |
| **language** | **String** | Exact language code (e.g. en_US). | [optional] |
| **status** | **String** |  | [optional] |

### Return type

[**GetWhatsAppTemplates200Response**](GetWhatsAppTemplates200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_whatsapp_business_username

> <GetWhatsappBusinessUsername200Response> get_whatsapp_business_username(account_id)

Get business username

Fetch the current WhatsApp Business username and its approval status. Username status can be `approved` (active), `reserved` (pending activation), or `none` (no username set). If Meta has not granted username management for the WhatsApp Business Account, the API returns the standard error envelope with code `insufficient_permissions`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | WhatsApp account ID

begin
  # Get business username
  result = api_instance.get_whatsapp_business_username(account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whatsapp_business_username: #{e}"
end
```

#### Using the get_whatsapp_business_username_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsappBusinessUsername200Response>, Integer, Hash)> get_whatsapp_business_username_with_http_info(account_id)

```ruby
begin
  # Get business username
  data, status_code, headers = api_instance.get_whatsapp_business_username_with_http_info(account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsappBusinessUsername200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whatsapp_business_username_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |

### Return type

[**GetWhatsappBusinessUsername200Response**](GetWhatsappBusinessUsername200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_whatsapp_business_username_suggestions

> <GetWhatsappBusinessUsernameSuggestions200Response> get_whatsapp_business_username_suggestions(account_id)

Get username suggestions

Retrieve a list of available WhatsApp Business username suggestions based on the account's business profile name. Use these to help users discover valid, unclaimed usernames. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | WhatsApp account ID

begin
  # Get username suggestions
  result = api_instance.get_whatsapp_business_username_suggestions(account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whatsapp_business_username_suggestions: #{e}"
end
```

#### Using the get_whatsapp_business_username_suggestions_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsappBusinessUsernameSuggestions200Response>, Integer, Hash)> get_whatsapp_business_username_suggestions_with_http_info(account_id)

```ruby
begin
  # Get username suggestions
  data, status_code, headers = api_instance.get_whatsapp_business_username_suggestions_with_http_info(account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsappBusinessUsernameSuggestions200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->get_whatsapp_business_username_suggestions_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |

### Return type

[**GetWhatsappBusinessUsernameSuggestions200Response**](GetWhatsappBusinessUsernameSuggestions200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## link_whats_app_catalog

> <ListWhatsAppCatalogs200Response> link_whats_app_catalog(link_whats_app_catalog_request)

Link a catalog to a WhatsApp number

Connects a Meta Commerce catalog (owned by the same business portfolio as the WhatsApp Business Account) to the number's WABA. The WhatsApp connection's own token cannot do this, so it needs `catalogAccountId` naming a facebook, instagram or metaads account whose Meta login carries catalog_management.  Add that permission once per login with Connect catalogs, in the Catalogs tab of the dashboard.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
link_whats_app_catalog_request = Zernio::LinkWhatsAppCatalogRequest.new({account_id: 'account_id_example', catalog_id: 'catalog_id_example'}) # LinkWhatsAppCatalogRequest | 

begin
  # Link a catalog to a WhatsApp number
  result = api_instance.link_whats_app_catalog(link_whats_app_catalog_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->link_whats_app_catalog: #{e}"
end
```

#### Using the link_whats_app_catalog_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListWhatsAppCatalogs200Response>, Integer, Hash)> link_whats_app_catalog_with_http_info(link_whats_app_catalog_request)

```ruby
begin
  # Link a catalog to a WhatsApp number
  data, status_code, headers = api_instance.link_whats_app_catalog_with_http_info(link_whats_app_catalog_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListWhatsAppCatalogs200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->link_whats_app_catalog_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **link_whats_app_catalog_request** | [**LinkWhatsAppCatalogRequest**](LinkWhatsAppCatalogRequest.md) |  |  |

### Return type

[**ListWhatsAppCatalogs200Response**](ListWhatsAppCatalogs200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## list_whats_app_account_events

> <ListWhatsAppAccountEvents200Response> list_whats_app_account_events(account_id, opts)

List account notifications

Returns Meta-originated events recorded for a WhatsApp account, newest first:  - template review outcomes (approved, rejected, paused, category changes) - WABA status changes (restricted, disabled, reinstated, disconnected)  Events are captured from Meta webhooks as they happen. The feed starts at the account's first recorded event and is not backfilled.  Complements the push events `whatsapp.template.status_updated` and `account.disconnected` with a pollable history. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | WhatsApp account ID
opts = {
  limit: 56 # Integer | Maximum events to return
}

begin
  # List account notifications
  result = api_instance.list_whats_app_account_events(account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->list_whats_app_account_events: #{e}"
end
```

#### Using the list_whats_app_account_events_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListWhatsAppAccountEvents200Response>, Integer, Hash)> list_whats_app_account_events_with_http_info(account_id, opts)

```ruby
begin
  # List account notifications
  data, status_code, headers = api_instance.list_whats_app_account_events_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListWhatsAppAccountEvents200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->list_whats_app_account_events_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |
| **limit** | **Integer** | Maximum events to return | [optional][default to 50] |

### Return type

[**ListWhatsAppAccountEvents200Response**](ListWhatsAppAccountEvents200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_whats_app_catalogs

> <ListWhatsAppCatalogs200Response> list_whats_app_catalogs(account_id, opts)

List the catalogs linked to a WhatsApp number

Lists the Meta Commerce catalogs connected to the number's WhatsApp Business Account.  Pass `catalogAccountId`. The WhatsApp connection's own (embedded signup) token answers an empty list even when a catalog is linked; only a Meta login with catalog_management sees the link. Add the permission once per login with Connect catalogs, in the Catalogs tab of the dashboard.  A linked catalog is what product, product_list and catalog_message interactive messages sell from (see POST /v1/inbox/conversations/{conversationId}/messages). It is also what customers browse in the WhatsApp app.  Create and fill catalogs with the /v1/ads/catalogs endpoints. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | WhatsApp account ID
opts = {
  catalog_account_id: 'catalog_account_id_example' # String | A facebook, instagram or metaads account whose Meta login carries catalog_management; its token performs the call instead of the account's own. Add the permission once per login with Connect catalogs, in the Catalogs tab of the dashboard
}

begin
  # List the catalogs linked to a WhatsApp number
  result = api_instance.list_whats_app_catalogs(account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->list_whats_app_catalogs: #{e}"
end
```

#### Using the list_whats_app_catalogs_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListWhatsAppCatalogs200Response>, Integer, Hash)> list_whats_app_catalogs_with_http_info(account_id, opts)

```ruby
begin
  # List the catalogs linked to a WhatsApp number
  data, status_code, headers = api_instance.list_whats_app_catalogs_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListWhatsAppCatalogs200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->list_whats_app_catalogs_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |
| **catalog_account_id** | **String** | A facebook, instagram or metaads account whose Meta login carries catalog_management; its token performs the call instead of the account&#39;s own. Add the permission once per login with Connect catalogs, in the Catalogs tab of the dashboard | [optional] |

### Return type

[**ListWhatsAppCatalogs200Response**](ListWhatsAppCatalogs200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_whats_app_conversions

> <ListWhatsAppConversions200Response> list_whats_app_conversions(account_id, opts)

List conversion events

Returns the most recent conversion events sent through `POST /v1/whatsapp/conversions` for the given WhatsApp account.  It is sourced from delivery logs (Axiom `late` dataset), so the visible window is bounded by log retention (about 30 days). Useful for rendering a \"recent activity\" panel on the conversions setup tab without standing up a parallel persistence layer.  ### Per-event payload  It mirrors the structured log we write on every successful send:  - `eventName` - `eventId` - `hasClickId` - `conversationId` - `eventsReceived` - `eventsFailed` - `traceId` - `durationMs` - the wall-clock `timestamp` 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | WhatsApp account ID
opts = {
  limit: 56 # Integer | Max events to return (1-200, default 50).
}

begin
  # List conversion events
  result = api_instance.list_whats_app_conversions(account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->list_whats_app_conversions: #{e}"
end
```

#### Using the list_whats_app_conversions_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListWhatsAppConversions200Response>, Integer, Hash)> list_whats_app_conversions_with_http_info(account_id, opts)

```ruby
begin
  # List conversion events
  data, status_code, headers = api_instance.list_whats_app_conversions_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListWhatsAppConversions200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->list_whats_app_conversions_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |
| **limit** | **Integer** | Max events to return (1-200, default 50). | [optional][default to 50] |

### Return type

[**ListWhatsAppConversions200Response**](ListWhatsAppConversions200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_whats_app_group_chats

> <ListWhatsAppGroupChats200Response> list_whats_app_group_chats(account_id, opts)

List active groups

List active WhatsApp group chats for a business phone number. These are actual WhatsApp group conversations on the platform.  Not available on [Coexistence](/platforms/whatsapp/connect#whatsapp-business-app-coexistence) numbers. Requires a Cloud API-only number. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | WhatsApp account ID
opts = {
  limit: 56, # Integer | Max groups to return
  after: 'after_example' # String | Pagination cursor
}

begin
  # List active groups
  result = api_instance.list_whats_app_group_chats(account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->list_whats_app_group_chats: #{e}"
end
```

#### Using the list_whats_app_group_chats_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListWhatsAppGroupChats200Response>, Integer, Hash)> list_whats_app_group_chats_with_http_info(account_id, opts)

```ruby
begin
  # List active groups
  data, status_code, headers = api_instance.list_whats_app_group_chats_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListWhatsAppGroupChats200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->list_whats_app_group_chats_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |
| **limit** | **Integer** | Max groups to return | [optional][default to 25] |
| **after** | **String** | Pagination cursor | [optional] |

### Return type

[**ListWhatsAppGroupChats200Response**](ListWhatsAppGroupChats200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_whats_app_group_join_requests

> <ListWhatsAppGroupJoinRequests200Response> list_whats_app_group_join_requests(group_id, account_id)

List join requests

List pending join requests for a WhatsApp group (only for groups with approval_required mode).  Not available on [Coexistence](/platforms/whatsapp/connect#whatsapp-business-app-coexistence) numbers. Requires a Cloud API-only number. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
group_id = 'group_id_example' # String | Group ID
account_id = 'account_id_example' # String | WhatsApp account ID

begin
  # List join requests
  result = api_instance.list_whats_app_group_join_requests(group_id, account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->list_whats_app_group_join_requests: #{e}"
end
```

#### Using the list_whats_app_group_join_requests_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListWhatsAppGroupJoinRequests200Response>, Integer, Hash)> list_whats_app_group_join_requests_with_http_info(group_id, account_id)

```ruby
begin
  # List join requests
  data, status_code, headers = api_instance.list_whats_app_group_join_requests_with_http_info(group_id, account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListWhatsAppGroupJoinRequests200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->list_whats_app_group_join_requests_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **group_id** | **String** | Group ID |  |
| **account_id** | **String** | WhatsApp account ID |  |

### Return type

[**ListWhatsAppGroupJoinRequests200Response**](ListWhatsAppGroupJoinRequests200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## register_whats_app_number

> <RegisterWhatsAppNumber200Response> register_whats_app_number(account_id, opts)

Register a connected WhatsApp number on the Cloud API

Re-runs Meta's Cloud API registration for a WhatsApp account that is already connected.  Use it when the number has its own two-step verification PIN. The connect flows register with a default PIN, and Meta rejects that with error 133005.  The number then fails every send with the misleading '(#200) You do not have the necessary permission to send messages' while the account still shows as connected.  The PIN is used for this call only and is not stored. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | The WhatsApp account ID
opts = {
  register_whats_app_number_request: Zernio::RegisterWhatsAppNumberRequest.new # RegisterWhatsAppNumberRequest | 
}

begin
  # Register a connected WhatsApp number on the Cloud API
  result = api_instance.register_whats_app_number(account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->register_whats_app_number: #{e}"
end
```

#### Using the register_whats_app_number_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RegisterWhatsAppNumber200Response>, Integer, Hash)> register_whats_app_number_with_http_info(account_id, opts)

```ruby
begin
  # Register a connected WhatsApp number on the Cloud API
  data, status_code, headers = api_instance.register_whats_app_number_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RegisterWhatsAppNumber200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->register_whats_app_number_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | The WhatsApp account ID |  |
| **register_whats_app_number_request** | [**RegisterWhatsAppNumberRequest**](RegisterWhatsAppNumberRequest.md) |  | [optional] |

### Return type

[**RegisterWhatsAppNumber200Response**](RegisterWhatsAppNumber200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## reject_whats_app_group_join_requests

> <UnpublishPost200Response> reject_whats_app_group_join_requests(group_id, account_id, reject_whats_app_group_join_requests_request)

Reject join requests

Reject pending join requests for a WhatsApp group.  Not available on [Coexistence](/platforms/whatsapp/connect#whatsapp-business-app-coexistence) numbers. Requires a Cloud API-only number. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
group_id = 'group_id_example' # String | Group ID
account_id = 'account_id_example' # String | WhatsApp account ID
reject_whats_app_group_join_requests_request = Zernio::RejectWhatsAppGroupJoinRequestsRequest.new({phone_numbers: ['phone_numbers_example']}) # RejectWhatsAppGroupJoinRequestsRequest | 

begin
  # Reject join requests
  result = api_instance.reject_whats_app_group_join_requests(group_id, account_id, reject_whats_app_group_join_requests_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->reject_whats_app_group_join_requests: #{e}"
end
```

#### Using the reject_whats_app_group_join_requests_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UnpublishPost200Response>, Integer, Hash)> reject_whats_app_group_join_requests_with_http_info(group_id, account_id, reject_whats_app_group_join_requests_request)

```ruby
begin
  # Reject join requests
  data, status_code, headers = api_instance.reject_whats_app_group_join_requests_with_http_info(group_id, account_id, reject_whats_app_group_join_requests_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UnpublishPost200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->reject_whats_app_group_join_requests_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **group_id** | **String** | Group ID |  |
| **account_id** | **String** | WhatsApp account ID |  |
| **reject_whats_app_group_join_requests_request** | [**RejectWhatsAppGroupJoinRequestsRequest**](RejectWhatsAppGroupJoinRequestsRequest.md) |  |  |

### Return type

[**UnpublishPost200Response**](UnpublishPost200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## remove_whats_app_group_participants

> <UnpublishPost200Response> remove_whats_app_group_participants(group_id, account_id, remove_whats_app_group_participants_request)

Remove participants

Remove participants from a WhatsApp group.  Not available on [Coexistence](/platforms/whatsapp/connect#whatsapp-business-app-coexistence) numbers. Requires a Cloud API-only number. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
group_id = 'group_id_example' # String | Group ID
account_id = 'account_id_example' # String | WhatsApp account ID
remove_whats_app_group_participants_request = Zernio::RemoveWhatsAppGroupParticipantsRequest.new({phone_numbers: ['phone_numbers_example']}) # RemoveWhatsAppGroupParticipantsRequest | 

begin
  # Remove participants
  result = api_instance.remove_whats_app_group_participants(group_id, account_id, remove_whats_app_group_participants_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->remove_whats_app_group_participants: #{e}"
end
```

#### Using the remove_whats_app_group_participants_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UnpublishPost200Response>, Integer, Hash)> remove_whats_app_group_participants_with_http_info(group_id, account_id, remove_whats_app_group_participants_request)

```ruby
begin
  # Remove participants
  data, status_code, headers = api_instance.remove_whats_app_group_participants_with_http_info(group_id, account_id, remove_whats_app_group_participants_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UnpublishPost200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->remove_whats_app_group_participants_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **group_id** | **String** | Group ID |  |
| **account_id** | **String** | WhatsApp account ID |  |
| **remove_whats_app_group_participants_request** | [**RemoveWhatsAppGroupParticipantsRequest**](RemoveWhatsAppGroupParticipantsRequest.md) |  |  |

### Return type

[**UnpublishPost200Response**](UnpublishPost200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## request_whats_app_verification_code

> <RequestWhatsAppVerificationCode200Response> request_whats_app_verification_code(account_id, opts)

Request a Meta re-verification code for a BYO WhatsApp number

Requests a new OTP from Meta for a bring-your-own WhatsApp number (its own WABA, migrated off another BSP) that Meta demoted to re-verification.  The code lands on the customer's own handset, so verifying it is necessarily self-service. Call POST /v1/accounts/{accountId}/whatsapp/verify-code with the code once it arrives.  Rate-limited to one request per 10 minutes per account, and Meta enforces its own cooldown on top of that. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | The WhatsApp account ID
opts = {
  request_whats_app_verification_code_request: Zernio::RequestWhatsAppVerificationCodeRequest.new # RequestWhatsAppVerificationCodeRequest | 
}

begin
  # Request a Meta re-verification code for a BYO WhatsApp number
  result = api_instance.request_whats_app_verification_code(account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->request_whats_app_verification_code: #{e}"
end
```

#### Using the request_whats_app_verification_code_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RequestWhatsAppVerificationCode200Response>, Integer, Hash)> request_whats_app_verification_code_with_http_info(account_id, opts)

```ruby
begin
  # Request a Meta re-verification code for a BYO WhatsApp number
  data, status_code, headers = api_instance.request_whats_app_verification_code_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RequestWhatsAppVerificationCode200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->request_whats_app_verification_code_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | The WhatsApp account ID |  |
| **request_whats_app_verification_code_request** | [**RequestWhatsAppVerificationCodeRequest**](RequestWhatsAppVerificationCodeRequest.md) |  | [optional] |

### Return type

[**RequestWhatsAppVerificationCode200Response**](RequestWhatsAppVerificationCode200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## send_whats_app_conversion

> <SendWhatsAppConversion200Response> send_whats_app_conversion(send_whats_app_conversion_request, opts)

Send WhatsApp conversion event

Forward a WhatsApp Business Messaging conversion event to Meta's Conversions API with `action_source = business_messaging` and `messaging_channel = whatsapp`.  Supported events:  - `LeadSubmitted` - `QualifiedLead` - `Purchase` - `AddToCart` - `InitiateCheckout` - `ViewContent` - `OrderCreated` - `OrderCanceled` - `OrderReturned`  The endpoint looks up the originating CTWA click ID (`ctwa_clid`) captured on the first inbound message of the conversation. It replays it on every event so Meta can attribute the conversion back to the Click-to-WhatsApp ad that drove the chat.  ### Configuration prerequisite  On the WhatsApp account metadata:  - `metaCapiDatasetId`: the Meta dataset ID linked to the WABA. Provision one with `POST /v1/whatsapp/dataset`.  The WABA ID (already set automatically at connect time) is forwarded as `user_data.whatsapp_business_account_id`, the per-channel attribution identifier Meta requires for WhatsApp events. When the conversation has no `ctwa_clid`, send `pageId` (the Facebook Page linked to the WABA); it is forwarded as `user_data.page_id`.  ### Identifying the conversation  Identify the conversation by either `conversationId` (preferred) or `phoneE164` (digits only, no `+`). At least one is required.  If the conversation has no captured `ctwa_clid` and no `pageId` is sent, the request returns 422.  With `pageId` the event is sent without a click id. Meta then matches on the hashed phone and may still not attribute it. With `phoneE164`, a missing CTWA conversation is also accepted when `pageId` is sent.  ### Token and dataset coupling  The WhatsApp account's accessToken must have access to the configured `metaCapiDatasetId`. By default a WABA's system-user token is scoped to the WABA's own Business Manager and cannot post to a pixel owned by a different Business; Meta returns code 100 in that case.  To fix it, either:  - share the dataset with the WhatsApp app's Business in BM, or - use a dataset already in the same Business as the WABA. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
send_whats_app_conversion_request = Zernio::SendWhatsAppConversionRequest.new({account_id: 'account_id_example', event_name: 'LeadSubmitted', event_id: 'event_id_example'}) # SendWhatsAppConversionRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | Optional client-generated unique key (e.g. a UUID) that makes retries safe.  - Same key + same body: replays the original response. - Same key + different body: 422. - Key still processing: 409.  A request cut off mid-handler (e.g. by a function timeout) can leave its key in progress, answering 409 until the key expires after 24 hours.  On the Ads create, boost and duplicate endpoints, a same-body retry runs again once the cut-off request started more than 15 minutes ago. 
}

begin
  # Send WhatsApp conversion event
  result = api_instance.send_whats_app_conversion(send_whats_app_conversion_request, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->send_whats_app_conversion: #{e}"
end
```

#### Using the send_whats_app_conversion_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SendWhatsAppConversion200Response>, Integer, Hash)> send_whats_app_conversion_with_http_info(send_whats_app_conversion_request, opts)

```ruby
begin
  # Send WhatsApp conversion event
  data, status_code, headers = api_instance.send_whats_app_conversion_with_http_info(send_whats_app_conversion_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SendWhatsAppConversion200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->send_whats_app_conversion_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **send_whats_app_conversion_request** | [**SendWhatsAppConversionRequest**](SendWhatsAppConversionRequest.md) |  |  |
| **idempotency_key** | **String** | Optional client-generated unique key (e.g. a UUID) that makes retries safe.  - Same key + same body: replays the original response. - Same key + different body: 422. - Key still processing: 409.  A request cut off mid-handler (e.g. by a function timeout) can leave its key in progress, answering 409 until the key expires after 24 hours.  On the Ads create, boost and duplicate endpoints, a same-body retry runs again once the cut-off request started more than 15 minutes ago.  | [optional] |

### Return type

[**SendWhatsAppConversion200Response**](SendWhatsAppConversion200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## set_whats_app_conversational_automation

> <UpdateYoutubeDefaultPlaylist200Response> set_whats_app_conversational_automation(set_whats_app_conversational_automation_request)

Set ice breakers and commands

Set ice breaker prompts (up to 3, 80 characters each), slash commands (up to 30) and the welcome-message flag on the number. Only the fields you send are changed. A tapped prompt arrives as a normal `message.received` carrying its text.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
set_whats_app_conversational_automation_request = Zernio::SetWhatsAppConversationalAutomationRequest.new({account_id: 'account_id_example'}) # SetWhatsAppConversationalAutomationRequest | 

begin
  # Set ice breakers and commands
  result = api_instance.set_whats_app_conversational_automation(set_whats_app_conversational_automation_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->set_whats_app_conversational_automation: #{e}"
end
```

#### Using the set_whats_app_conversational_automation_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateYoutubeDefaultPlaylist200Response>, Integer, Hash)> set_whats_app_conversational_automation_with_http_info(set_whats_app_conversational_automation_request)

```ruby
begin
  # Set ice breakers and commands
  data, status_code, headers = api_instance.set_whats_app_conversational_automation_with_http_info(set_whats_app_conversational_automation_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateYoutubeDefaultPlaylist200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->set_whats_app_conversational_automation_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **set_whats_app_conversational_automation_request** | [**SetWhatsAppConversationalAutomationRequest**](SetWhatsAppConversationalAutomationRequest.md) |  |  |

### Return type

[**UpdateYoutubeDefaultPlaylist200Response**](UpdateYoutubeDefaultPlaylist200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## set_whatsapp_business_username

> <SetWhatsappBusinessUsername200Response> set_whatsapp_business_username(set_whatsapp_business_username_request)

Set business username

Claim or transfer a WhatsApp Business username for the account.  ### Username rules  - 3-35 characters - letters/digits/period/underscore only - must contain at least one letter - no leading or trailing periods - no consecutive periods - no `www` prefix - no domain TLD suffix (e.g. `.com`)  ### Transfers  If the desired username is currently held by another account, pass `transferAction: \"force_transfer\"` to request a transfer.  ### Errors  On failure the API returns a standard error envelope with one of these codes:  - `whatsapp_username_unavailable`: already taken and transfer not requested - `whatsapp_username_ineligible`: account not eligible to claim a username - `whatsapp_username_transfer_required`: username is held elsewhere; retry with `force_transfer` - `insufficient_permissions`: Meta has not granted username management for this WhatsApp Business Account 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
set_whatsapp_business_username_request = Zernio::SetWhatsappBusinessUsernameRequest.new({account_id: 'account_id_example', username: 'username_example'}) # SetWhatsappBusinessUsernameRequest | 

begin
  # Set business username
  result = api_instance.set_whatsapp_business_username(set_whatsapp_business_username_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->set_whatsapp_business_username: #{e}"
end
```

#### Using the set_whatsapp_business_username_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SetWhatsappBusinessUsername200Response>, Integer, Hash)> set_whatsapp_business_username_with_http_info(set_whatsapp_business_username_request)

```ruby
begin
  # Set business username
  data, status_code, headers = api_instance.set_whatsapp_business_username_with_http_info(set_whatsapp_business_username_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SetWhatsappBusinessUsername200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->set_whatsapp_business_username_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **set_whatsapp_business_username_request** | [**SetWhatsappBusinessUsernameRequest**](SetWhatsappBusinessUsernameRequest.md) |  |  |

### Return type

[**SetWhatsappBusinessUsername200Response**](SetWhatsappBusinessUsername200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## unblock_whats_app_users

> <UnblockWhatsAppUsers200Response> unblock_whats_app_users(unblock_whats_app_users_request)

Unblock users

Unblock one or more previously blocked WhatsApp users on this number. Up to 1,000 users per request; per-user failures are reported in `failed` without failing the rest of the batch. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
unblock_whats_app_users_request = Zernio::UnblockWhatsAppUsersRequest.new({account_id: 'account_id_example', users: ['users_example']}) # UnblockWhatsAppUsersRequest | 

begin
  # Unblock users
  result = api_instance.unblock_whats_app_users(unblock_whats_app_users_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->unblock_whats_app_users: #{e}"
end
```

#### Using the unblock_whats_app_users_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UnblockWhatsAppUsers200Response>, Integer, Hash)> unblock_whats_app_users_with_http_info(unblock_whats_app_users_request)

```ruby
begin
  # Unblock users
  data, status_code, headers = api_instance.unblock_whats_app_users_with_http_info(unblock_whats_app_users_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UnblockWhatsAppUsers200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->unblock_whats_app_users_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **unblock_whats_app_users_request** | [**UnblockWhatsAppUsersRequest**](UnblockWhatsAppUsersRequest.md) |  |  |

### Return type

[**UnblockWhatsAppUsers200Response**](UnblockWhatsAppUsers200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## unlink_whats_app_catalog

> <UnlinkWhatsAppCatalog200Response> unlink_whats_app_catalog(account_id, catalog_id, opts)

Unlink a catalog from a WhatsApp number

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | WhatsApp account ID
catalog_id = 'catalog_id_example' # String | Meta catalog ID
opts = {
  catalog_account_id: 'catalog_account_id_example' # String | A facebook, instagram or metaads account whose Meta login carries catalog_management; its token performs the call instead of the account's own. Add the permission once per login with Connect catalogs, in the Catalogs tab of the dashboard
}

begin
  # Unlink a catalog from a WhatsApp number
  result = api_instance.unlink_whats_app_catalog(account_id, catalog_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->unlink_whats_app_catalog: #{e}"
end
```

#### Using the unlink_whats_app_catalog_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UnlinkWhatsAppCatalog200Response>, Integer, Hash)> unlink_whats_app_catalog_with_http_info(account_id, catalog_id, opts)

```ruby
begin
  # Unlink a catalog from a WhatsApp number
  data, status_code, headers = api_instance.unlink_whats_app_catalog_with_http_info(account_id, catalog_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UnlinkWhatsAppCatalog200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->unlink_whats_app_catalog_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |
| **catalog_id** | **String** | Meta catalog ID |  |
| **catalog_account_id** | **String** | A facebook, instagram or metaads account whose Meta login carries catalog_management; its token performs the call instead of the account&#39;s own. Add the permission once per login with Connect catalogs, in the Catalogs tab of the dashboard | [optional] |

### Return type

[**UnlinkWhatsAppCatalog200Response**](UnlinkWhatsAppCatalog200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_whats_app_business_profile

> <UnpublishPost200Response> update_whats_app_business_profile(update_whats_app_business_profile_request)

Update business profile

Update the WhatsApp Business profile. All fields are optional; only provided fields will be updated. Constraints: about max 139 chars, description max 512 chars, max 2 websites. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
update_whats_app_business_profile_request = Zernio::UpdateWhatsAppBusinessProfileRequest.new({account_id: 'account_id_example'}) # UpdateWhatsAppBusinessProfileRequest | 

begin
  # Update business profile
  result = api_instance.update_whats_app_business_profile(update_whats_app_business_profile_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->update_whats_app_business_profile: #{e}"
end
```

#### Using the update_whats_app_business_profile_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UnpublishPost200Response>, Integer, Hash)> update_whats_app_business_profile_with_http_info(update_whats_app_business_profile_request)

```ruby
begin
  # Update business profile
  data, status_code, headers = api_instance.update_whats_app_business_profile_with_http_info(update_whats_app_business_profile_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UnpublishPost200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->update_whats_app_business_profile_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **update_whats_app_business_profile_request** | [**UpdateWhatsAppBusinessProfileRequest**](UpdateWhatsAppBusinessProfileRequest.md) |  |  |

### Return type

[**UnpublishPost200Response**](UnpublishPost200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_whats_app_commerce_settings

> <GetWhatsAppCommerceSettings200Response> update_whats_app_commerce_settings(update_whats_app_commerce_settings_request)

Update a number's commerce settings

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
update_whats_app_commerce_settings_request = Zernio::UpdateWhatsAppCommerceSettingsRequest.new({account_id: 'account_id_example'}) # UpdateWhatsAppCommerceSettingsRequest | 

begin
  # Update a number's commerce settings
  result = api_instance.update_whats_app_commerce_settings(update_whats_app_commerce_settings_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->update_whats_app_commerce_settings: #{e}"
end
```

#### Using the update_whats_app_commerce_settings_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsAppCommerceSettings200Response>, Integer, Hash)> update_whats_app_commerce_settings_with_http_info(update_whats_app_commerce_settings_request)

```ruby
begin
  # Update a number's commerce settings
  data, status_code, headers = api_instance.update_whats_app_commerce_settings_with_http_info(update_whats_app_commerce_settings_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsAppCommerceSettings200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->update_whats_app_commerce_settings_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **update_whats_app_commerce_settings_request** | [**UpdateWhatsAppCommerceSettingsRequest**](UpdateWhatsAppCommerceSettingsRequest.md) |  |  |

### Return type

[**GetWhatsAppCommerceSettings200Response**](GetWhatsAppCommerceSettings200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_whats_app_display_name

> <UpdateWhatsAppDisplayName200Response> update_whats_app_display_name(update_whats_app_display_name_request)

Request display name change

Submit a display name change request for the WhatsApp Business account. The new name must follow WhatsApp naming guidelines (3-512 characters, must represent your business). Changes require Meta review and approval, which typically takes 1-3 business days. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
update_whats_app_display_name_request = Zernio::UpdateWhatsAppDisplayNameRequest.new({account_id: 'account_id_example', display_name: 'display_name_example'}) # UpdateWhatsAppDisplayNameRequest | 

begin
  # Request display name change
  result = api_instance.update_whats_app_display_name(update_whats_app_display_name_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->update_whats_app_display_name: #{e}"
end
```

#### Using the update_whats_app_display_name_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateWhatsAppDisplayName200Response>, Integer, Hash)> update_whats_app_display_name_with_http_info(update_whats_app_display_name_request)

```ruby
begin
  # Request display name change
  data, status_code, headers = api_instance.update_whats_app_display_name_with_http_info(update_whats_app_display_name_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateWhatsAppDisplayName200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->update_whats_app_display_name_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **update_whats_app_display_name_request** | [**UpdateWhatsAppDisplayNameRequest**](UpdateWhatsAppDisplayNameRequest.md) |  |  |

### Return type

[**UpdateWhatsAppDisplayName200Response**](UpdateWhatsAppDisplayName200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_whats_app_group_chat

> <UnpublishPost200Response> update_whats_app_group_chat(group_id, account_id, update_whats_app_group_chat_request)

Update group settings

Update the subject, description, or join approval mode of a WhatsApp group.  Not available on [Coexistence](/platforms/whatsapp/connect#whatsapp-business-app-coexistence) numbers. Requires a Cloud API-only number. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
group_id = 'group_id_example' # String | Group ID
account_id = 'account_id_example' # String | WhatsApp account ID
update_whats_app_group_chat_request = Zernio::UpdateWhatsAppGroupChatRequest.new # UpdateWhatsAppGroupChatRequest | 

begin
  # Update group settings
  result = api_instance.update_whats_app_group_chat(group_id, account_id, update_whats_app_group_chat_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->update_whats_app_group_chat: #{e}"
end
```

#### Using the update_whats_app_group_chat_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UnpublishPost200Response>, Integer, Hash)> update_whats_app_group_chat_with_http_info(group_id, account_id, update_whats_app_group_chat_request)

```ruby
begin
  # Update group settings
  data, status_code, headers = api_instance.update_whats_app_group_chat_with_http_info(group_id, account_id, update_whats_app_group_chat_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UnpublishPost200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->update_whats_app_group_chat_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **group_id** | **String** | Group ID |  |
| **account_id** | **String** | WhatsApp account ID |  |
| **update_whats_app_group_chat_request** | [**UpdateWhatsAppGroupChatRequest**](UpdateWhatsAppGroupChatRequest.md) |  |  |

### Return type

[**UnpublishPost200Response**](UnpublishPost200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_whats_app_template

> <UpdateWhatsAppTemplate200Response> update_whats_app_template(template_name, update_whats_app_template_request)

Update template

Update one variant's components and/or its message_send_ttl_seconds. Name, language and category cannot change after creation.  ### Choosing the variant  Meta stores one template per **name + language**, so a name identifies a family of variants, each with its own Meta id. Pass `language` to address one variant.  - Without `language`, a name with a single variant resolves to that variant. A name with several returns `409 ambiguous_template` with `details.languages`. - A bare language (`es`) matches a single regional variant (`es_ES`). If the family has several regional variants for it, that is also a 409. - A full code (`es_ES`) must match exactly. - Variants in `PENDING_DELETION` are not part of the family.  ### Editing rules  Meta only allows editing templates in `APPROVED`, `REJECTED` or `PAUSED` state. An approved template can be edited once per 24 hours and up to 10 times per 30 days.  - A component update sends the variant back to Meta for review, so the `status` returned here is normally `PENDING`. - A TTL-only update keeps an APPROVED variant approved. - A variant already in `PENDING` cannot be edited again until Meta finishes reviewing it.  The final outcome arrives on the `whatsapp.template.status_updated` webhook (which carries the variant's `templateId` and `language`). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
template_name = 'template_name_example' # String | Template name (the family).
update_whats_app_template_request = Zernio::UpdateWhatsAppTemplateRequest.new({account_id: 'account_id_example'}) # UpdateWhatsAppTemplateRequest | 

begin
  # Update template
  result = api_instance.update_whats_app_template(template_name, update_whats_app_template_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->update_whats_app_template: #{e}"
end
```

#### Using the update_whats_app_template_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateWhatsAppTemplate200Response>, Integer, Hash)> update_whats_app_template_with_http_info(template_name, update_whats_app_template_request)

```ruby
begin
  # Update template
  data, status_code, headers = api_instance.update_whats_app_template_with_http_info(template_name, update_whats_app_template_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateWhatsAppTemplate200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->update_whats_app_template_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **template_name** | **String** | Template name (the family). |  |
| **update_whats_app_template_request** | [**UpdateWhatsAppTemplateRequest**](UpdateWhatsAppTemplateRequest.md) |  |  |

### Return type

[**UpdateWhatsAppTemplate200Response**](UpdateWhatsAppTemplate200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_whats_app_template_by_id

> <UpdateWhatsAppTemplateById200Response> update_whats_app_template_by_id(template_id, update_whats_app_template_by_id_request)

Update template by id

Update one variant's components and/or its message_send_ttl_seconds by its Meta id. Name, language and category cannot change.  ### Editing limits  - Meta only allows editing templates in `APPROVED`, `REJECTED` or `PAUSED` state. - An approved template can be edited once per 24 hours and up to 10 times per 30 days. - A variant already in `PENDING` cannot be edited again until Meta finishes reviewing it.  ### Review  A component update sends the variant back to Meta for review, so the `status` returned here is normally `PENDING`. A TTL-only update keeps an APPROVED variant approved.  The final outcome arrives on the `whatsapp.template.status_updated` webhook (which carries the variant's `templateId` and `language`). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
template_id = 'template_id_example' # String | Meta template id (numeric).
update_whats_app_template_by_id_request = Zernio::UpdateWhatsAppTemplateByIdRequest.new({account_id: 'account_id_example'}) # UpdateWhatsAppTemplateByIdRequest | 

begin
  # Update template by id
  result = api_instance.update_whats_app_template_by_id(template_id, update_whats_app_template_by_id_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->update_whats_app_template_by_id: #{e}"
end
```

#### Using the update_whats_app_template_by_id_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateWhatsAppTemplateById200Response>, Integer, Hash)> update_whats_app_template_by_id_with_http_info(template_id, update_whats_app_template_by_id_request)

```ruby
begin
  # Update template by id
  data, status_code, headers = api_instance.update_whats_app_template_by_id_with_http_info(template_id, update_whats_app_template_by_id_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateWhatsAppTemplateById200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->update_whats_app_template_by_id_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **template_id** | **String** | Meta template id (numeric). |  |
| **update_whats_app_template_by_id_request** | [**UpdateWhatsAppTemplateByIdRequest**](UpdateWhatsAppTemplateByIdRequest.md) |  |  |

### Return type

[**UpdateWhatsAppTemplateById200Response**](UpdateWhatsAppTemplateById200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## upload_whats_app_profile_photo

> <UnpublishPost200Response> upload_whats_app_profile_photo(account_id, file)

Upload profile picture

Upload a new profile picture for the WhatsApp Business Profile. Uses Meta's resumable upload API under the hood: creates an upload session, uploads the image bytes, then updates the business profile with the resulting handle.  Provide the image either as a binary upload (`multipart/form-data` with `file`) or as a download URL (`application/json` with `url`). With a URL we fetch the image server-side and upload the bytes for you. Meta's profile-photo API is bytes-only, so there is no direct URL passthrough. JPEG/PNG, max 5MB either way. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | WhatsApp account ID
file = File.new('/path/to/some/file') # File | Image file (JPEG or PNG, max 5MB, recommended 640x640)

begin
  # Upload profile picture
  result = api_instance.upload_whats_app_profile_photo(account_id, file)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->upload_whats_app_profile_photo: #{e}"
end
```

#### Using the upload_whats_app_profile_photo_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UnpublishPost200Response>, Integer, Hash)> upload_whats_app_profile_photo_with_http_info(account_id, file)

```ruby
begin
  # Upload profile picture
  data, status_code, headers = api_instance.upload_whats_app_profile_photo_with_http_info(account_id, file)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UnpublishPost200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->upload_whats_app_profile_photo_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |
| **file** | **File** | Image file (JPEG or PNG, max 5MB, recommended 640x640) |  |

### Return type

[**UnpublishPost200Response**](UnpublishPost200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: multipart/form-data, application/json
- **Accept**: application/json


## verify_whats_app_number

> <VerifyWhatsAppNumber200Response> verify_whats_app_number(account_id, verify_whats_app_number_request)

Verify the Meta re-verification code for a BYO WhatsApp number

Submits the OTP Meta sent in response to POST /v1/accounts/{accountId}/whatsapp/request-code. This only verifies the number with Meta; it does not register it on the Cloud API. Call POST /v1/accounts/{accountId}/whatsapp/register afterward to complete activation. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::WhatsAppApi.new
account_id = 'account_id_example' # String | The WhatsApp account ID
verify_whats_app_number_request = Zernio::VerifyWhatsAppNumberRequest.new({code: 'code_example'}) # VerifyWhatsAppNumberRequest | 

begin
  # Verify the Meta re-verification code for a BYO WhatsApp number
  result = api_instance.verify_whats_app_number(account_id, verify_whats_app_number_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->verify_whats_app_number: #{e}"
end
```

#### Using the verify_whats_app_number_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<VerifyWhatsAppNumber200Response>, Integer, Hash)> verify_whats_app_number_with_http_info(account_id, verify_whats_app_number_request)

```ruby
begin
  # Verify the Meta re-verification code for a BYO WhatsApp number
  data, status_code, headers = api_instance.verify_whats_app_number_with_http_info(account_id, verify_whats_app_number_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <VerifyWhatsAppNumber200Response>
rescue Zernio::ApiError => e
  puts "Error when calling WhatsAppApi->verify_whats_app_number_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | The WhatsApp account ID |  |
| **verify_whats_app_number_request** | [**VerifyWhatsAppNumberRequest**](VerifyWhatsAppNumberRequest.md) |  |  |

### Return type

[**VerifyWhatsAppNumber200Response**](VerifyWhatsAppNumber200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

