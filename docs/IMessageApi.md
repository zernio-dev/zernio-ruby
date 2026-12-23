# Zernio::IMessageApi

All URIs are relative to *https://zernio.com/api*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**add_imessage_group_participant**](IMessageApi.md#add_imessage_group_participant) | **POST** /v1/imessage/groups/{conversationId}/participants | Add a participant to an iMessage group |
| [**add_imessage_sandbox_contact**](IMessageApi.md#add_imessage_sandbox_contact) | **POST** /v1/imessage/sandbox/contacts | Add an iMessage sandbox contact |
| [**cancel_imessage_sender**](IMessageApi.md#cancel_imessage_sender) | **DELETE** /v1/imessage/senders/{senderId} | Cancel an iMessage sender |
| [**create_imessage_group**](IMessageApi.md#create_imessage_group) | **POST** /v1/imessage/groups | Start an iMessage group chat |
| [**create_imessage_opt_in_link**](IMessageApi.md#create_imessage_opt_in_link) | **POST** /v1/imessage/senders/{senderId}/opt-in-links | Create a tracked iMessage opt-in link |
| [**get_imessage_group**](IMessageApi.md#get_imessage_group) | **GET** /v1/imessage/groups/{conversationId} | Get an iMessage group |
| [**get_imessage_sender**](IMessageApi.md#get_imessage_sender) | **GET** /v1/imessage/senders/{senderId} | Get iMessage sender status |
| [**list_imessage_audience**](IMessageApi.md#list_imessage_audience) | **GET** /v1/imessage/audience | List iMessage audience |
| [**list_imessage_available_numbers**](IMessageApi.md#list_imessage_available_numbers) | **GET** /v1/imessage/senders/available-numbers | List instantly available iMessage numbers |
| [**list_imessage_sandbox_contacts**](IMessageApi.md#list_imessage_sandbox_contacts) | **GET** /v1/imessage/sandbox/contacts | List iMessage sandbox contacts |
| [**list_imessage_sender_orders**](IMessageApi.md#list_imessage_sender_orders) | **GET** /v1/imessage/senders/order | List iMessage sender orders |
| [**list_imessage_senders**](IMessageApi.md#list_imessage_senders) | **GET** /v1/imessage/senders | List iMessage senders |
| [**order_imessage_sender**](IMessageApi.md#order_imessage_sender) | **POST** /v1/imessage/senders/order | Order a new iMessage sender |
| [**register_imessage_sender**](IMessageApi.md#register_imessage_sender) | **POST** /v1/imessage/senders | Register an iMessage sender |
| [**remove_imessage_group_participant**](IMessageApi.md#remove_imessage_group_participant) | **DELETE** /v1/imessage/groups/{conversationId}/participants | Remove a participant from an iMessage group |
| [**remove_imessage_sandbox_contact**](IMessageApi.md#remove_imessage_sandbox_contact) | **DELETE** /v1/imessage/sandbox/contacts/{contactId} | Remove an iMessage sandbox contact |
| [**reserve_imessage_available_number**](IMessageApi.md#reserve_imessage_available_number) | **POST** /v1/imessage/senders/available-numbers/{numberId}/reserve | Reserve an available iMessage number |
| [**set_imessage_subscription**](IMessageApi.md#set_imessage_subscription) | **POST** /v1/imessage/audience/subscription | Subscribe or opt out an iMessage contact |
| [**update_imessage_group**](IMessageApi.md#update_imessage_group) | **PATCH** /v1/imessage/groups/{conversationId} | Rename an iMessage group or change its photo |
| [**update_imessage_sender**](IMessageApi.md#update_imessage_sender) | **PATCH** /v1/imessage/senders/{senderId} | Update an iMessage sender |


## add_imessage_group_participant

> <AddImessageGroupParticipant200Response> add_imessage_group_participant(conversation_id, add_imessage_group_participant_request)

Add a participant to an iMessage group

Applied asynchronously by the provider; the participant list on the next group webhook reflects it.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new
conversation_id = 'conversation_id_example' # String | 
add_imessage_group_participant_request = Zernio::AddImessageGroupParticipantRequest.new({account_id: 'account_id_example', contact: 'contact_example'}) # AddImessageGroupParticipantRequest | 

begin
  # Add a participant to an iMessage group
  result = api_instance.add_imessage_group_participant(conversation_id, add_imessage_group_participant_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->add_imessage_group_participant: #{e}"
end
```

#### Using the add_imessage_group_participant_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AddImessageGroupParticipant200Response>, Integer, Hash)> add_imessage_group_participant_with_http_info(conversation_id, add_imessage_group_participant_request)

```ruby
begin
  # Add a participant to an iMessage group
  data, status_code, headers = api_instance.add_imessage_group_participant_with_http_info(conversation_id, add_imessage_group_participant_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AddImessageGroupParticipant200Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->add_imessage_group_participant_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **conversation_id** | **String** |  |  |
| **add_imessage_group_participant_request** | [**AddImessageGroupParticipantRequest**](AddImessageGroupParticipantRequest.md) |  |  |

### Return type

[**AddImessageGroupParticipant200Response**](AddImessageGroupParticipant200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## add_imessage_sandbox_contact

> <AddImessageSandboxContact201Response> add_imessage_sandbox_contact(add_imessage_sandbox_contact_request)

Add an iMessage sandbox contact

Adds your own phone (E.164) or Apple ID email. The contact starts as pending; it becomes active when its joinText arrives at the sandbox line from that handle (joinLink opens Messages with it prefilled). Adding a handle that is already on your list returns it unchanged.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new
add_imessage_sandbox_contact_request = Zernio::AddImessageSandboxContactRequest.new({handle: 'handle_example'}) # AddImessageSandboxContactRequest | 

begin
  # Add an iMessage sandbox contact
  result = api_instance.add_imessage_sandbox_contact(add_imessage_sandbox_contact_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->add_imessage_sandbox_contact: #{e}"
end
```

#### Using the add_imessage_sandbox_contact_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AddImessageSandboxContact201Response>, Integer, Hash)> add_imessage_sandbox_contact_with_http_info(add_imessage_sandbox_contact_request)

```ruby
begin
  # Add an iMessage sandbox contact
  data, status_code, headers = api_instance.add_imessage_sandbox_contact_with_http_info(add_imessage_sandbox_contact_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AddImessageSandboxContact201Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->add_imessage_sandbox_contact_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **add_imessage_sandbox_contact_request** | [**AddImessageSandboxContactRequest**](AddImessageSandboxContactRequest.md) |  |  |

### Return type

[**AddImessageSandboxContact201Response**](AddImessageSandboxContact201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## cancel_imessage_sender

> <OrderImessageSender202Response> cancel_imessage_sender(sender_id)

Cancel an iMessage sender

Cancels the sender at the provider and deactivates its messaging account. Billing stops with the current month (no proration or refunds, matching phone numbers). A sender still being set up (status ordering or activating) cannot be canceled; contact support to change the order. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new
sender_id = 'sender_id_example' # String | 

begin
  # Cancel an iMessage sender
  result = api_instance.cancel_imessage_sender(sender_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->cancel_imessage_sender: #{e}"
end
```

#### Using the cancel_imessage_sender_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<OrderImessageSender202Response>, Integer, Hash)> cancel_imessage_sender_with_http_info(sender_id)

```ruby
begin
  # Cancel an iMessage sender
  data, status_code, headers = api_instance.cancel_imessage_sender_with_http_info(sender_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <OrderImessageSender202Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->cancel_imessage_sender_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sender_id** | **String** |  |  |

### Return type

[**OrderImessageSender202Response**](OrderImessageSender202Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## create_imessage_group

> <CreateImessageGroup202Response> create_imessage_group(create_imessage_group_request)

Start an iMessage group chat

Creates a group chat from one of your senders and sends its first message.  The provider processes it asynchronously: the response carries the request id, and the thread appears in the inbox (with its group conversation id) on the first webhook.  ### Requirements  - Starting a group counts as messaging new contacts, so the sender needs the provider's init-conversations add-on and the same sending intervals apply. Without it the request fails with 409 `recipient_must_message_first`. - WhatsApp groups need a `name`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new
create_imessage_group_request = Zernio::CreateImessageGroupRequest.new({account_id: 'account_id_example', contacts: ['contacts_example'], text: 'text_example'}) # CreateImessageGroupRequest | 

begin
  # Start an iMessage group chat
  result = api_instance.create_imessage_group(create_imessage_group_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->create_imessage_group: #{e}"
end
```

#### Using the create_imessage_group_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateImessageGroup202Response>, Integer, Hash)> create_imessage_group_with_http_info(create_imessage_group_request)

```ruby
begin
  # Start an iMessage group chat
  data, status_code, headers = api_instance.create_imessage_group_with_http_info(create_imessage_group_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateImessageGroup202Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->create_imessage_group_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_imessage_group_request** | [**CreateImessageGroupRequest**](CreateImessageGroupRequest.md) |  |  |

### Return type

[**CreateImessageGroup202Response**](CreateImessageGroup202Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_imessage_opt_in_link

> <CreateImessageOptInLink200Response> create_imessage_opt_in_link(sender_id, create_imessage_opt_in_link_request)

Create a tracked iMessage opt-in link

Generates a per-campaign link that opens Messages on this sender with `body` prefilled.  ### Why use it  A thread the contact opens skips the pacing and the first-message content rule that apply when the sender writes first.  It is also the only way in for senders without the add-on for new contacts. Their sends to anyone else fail with `recipient_must_message_first`.  ### Attribution  Each link carries a unique code in place of the `[opt-in-code]` placeholder. When the contact sends it, the resulting `message.received` webhook (and the stored inbox message's `metadata`) has `optIn: true` and your `parameters` under `optInParameters`.  That lets you attribute the conversation to the campaign or lead that produced it.  For an untracked link, use the sender's `optInLink` instead. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new
sender_id = 'sender_id_example' # String | 
create_imessage_opt_in_link_request = Zernio::CreateImessageOptInLinkRequest.new({body: 'body_example'}) # CreateImessageOptInLinkRequest | 

begin
  # Create a tracked iMessage opt-in link
  result = api_instance.create_imessage_opt_in_link(sender_id, create_imessage_opt_in_link_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->create_imessage_opt_in_link: #{e}"
end
```

#### Using the create_imessage_opt_in_link_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateImessageOptInLink200Response>, Integer, Hash)> create_imessage_opt_in_link_with_http_info(sender_id, create_imessage_opt_in_link_request)

```ruby
begin
  # Create a tracked iMessage opt-in link
  data, status_code, headers = api_instance.create_imessage_opt_in_link_with_http_info(sender_id, create_imessage_opt_in_link_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateImessageOptInLink200Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->create_imessage_opt_in_link_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sender_id** | **String** |  |  |
| **create_imessage_opt_in_link_request** | [**CreateImessageOptInLinkRequest**](CreateImessageOptInLinkRequest.md) |  |  |

### Return type

[**CreateImessageOptInLink200Response**](CreateImessageOptInLink200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## get_imessage_group

> <GetImessageGroup200Response> get_imessage_group(conversation_id, account_id)

Get an iMessage group

The group's name, participants and channel as the provider currently sees them. The conversation must be a group thread of the given account.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new
conversation_id = 'conversation_id_example' # String | The inbox conversation id (or the provider group id)
account_id = 'account_id_example' # String | 

begin
  # Get an iMessage group
  result = api_instance.get_imessage_group(conversation_id, account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->get_imessage_group: #{e}"
end
```

#### Using the get_imessage_group_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetImessageGroup200Response>, Integer, Hash)> get_imessage_group_with_http_info(conversation_id, account_id)

```ruby
begin
  # Get an iMessage group
  data, status_code, headers = api_instance.get_imessage_group_with_http_info(conversation_id, account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetImessageGroup200Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->get_imessage_group_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **conversation_id** | **String** | The inbox conversation id (or the provider group id) |  |
| **account_id** | **String** |  |  |

### Return type

[**GetImessageGroup200Response**](GetImessageGroup200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_imessage_sender

> <GetImessageSender200Response> get_imessage_sender(sender_id)

Get iMessage sender status

Lifecycle status of an ordered or registered sender (poll while an order activates), plus the provider's live platform health for it.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new
sender_id = 'sender_id_example' # String | 

begin
  # Get iMessage sender status
  result = api_instance.get_imessage_sender(sender_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->get_imessage_sender: #{e}"
end
```

#### Using the get_imessage_sender_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetImessageSender200Response>, Integer, Hash)> get_imessage_sender_with_http_info(sender_id)

```ruby
begin
  # Get iMessage sender status
  data, status_code, headers = api_instance.get_imessage_sender_with_http_info(sender_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetImessageSender200Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->get_imessage_sender_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sender_id** | **String** |  |  |

### Return type

[**GetImessageSender200Response**](GetImessageSender200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_imessage_audience

> <ListImessageAudience200Response> list_imessage_audience(opts)

List iMessage audience

Contacts who have messaged your iMessage senders (1:1 threads), with subscription state and, for threads opened through a tracked opt-in link, the parameters that brought them in. Newest activity first.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new
opts = {
  account_id: 'account_id_example', # String | Limit to one sender account
  status: 'subscribed', # String | 
  search: 'search_example', # String | Matches the contact handle or name
  limit: 56, # Integer | 
  skip: 56 # Integer | 
}

begin
  # List iMessage audience
  result = api_instance.list_imessage_audience(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->list_imessage_audience: #{e}"
end
```

#### Using the list_imessage_audience_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListImessageAudience200Response>, Integer, Hash)> list_imessage_audience_with_http_info(opts)

```ruby
begin
  # List iMessage audience
  data, status_code, headers = api_instance.list_imessage_audience_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListImessageAudience200Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->list_imessage_audience_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | Limit to one sender account | [optional] |
| **status** | **String** |  | [optional] |
| **search** | **String** | Matches the contact handle or name | [optional] |
| **limit** | **Integer** |  | [optional][default to 50] |
| **skip** | **Integer** |  | [optional][default to 0] |

### Return type

[**ListImessageAudience200Response**](ListImessageAudience200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_imessage_available_numbers

> <ListImessageAvailableNumbers200Response> list_imessage_available_numbers(opts)

List instantly available iMessage numbers

Phone numbers the provider has already registered and can assign on the spot.  ### Ordering one  1. Reserve it first with POST /v1/imessage/senders/available-numbers/{numberId}/reserve while the buyer decides. 2. Pass its `id` as `availableNumberId` to POST /v1/imessage/senders/order.  The sender activates immediately instead of after the usual provisioning wait.  The list is a snapshot; a number can be taken between listing and ordering. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new
opts = {
  region: 'US' # String | 
}

begin
  # List instantly available iMessage numbers
  result = api_instance.list_imessage_available_numbers(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->list_imessage_available_numbers: #{e}"
end
```

#### Using the list_imessage_available_numbers_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListImessageAvailableNumbers200Response>, Integer, Hash)> list_imessage_available_numbers_with_http_info(opts)

```ruby
begin
  # List instantly available iMessage numbers
  data, status_code, headers = api_instance.list_imessage_available_numbers_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListImessageAvailableNumbers200Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->list_imessage_available_numbers_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **region** | **String** |  | [optional] |

### Return type

[**ListImessageAvailableNumbers200Response**](ListImessageAvailableNumbers200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_imessage_sandbox_contacts

> <ListImessageSandboxContacts200Response> list_imessage_sandbox_contacts

List iMessage sandbox contacts

Returns the shared sandbox line and your sandbox contacts.  The sandbox lets you test iMessage without ordering a sender:  1. Add your own phone or Apple ID email. 2. Send its join code to the sandbox line from that phone. 3. Your messages reach your inbox and webhooks.  ### Limits  - Replies are allowed for 24 hours after each message from the contact. - Group chats and starting conversations are not supported. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new

begin
  # List iMessage sandbox contacts
  result = api_instance.list_imessage_sandbox_contacts
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->list_imessage_sandbox_contacts: #{e}"
end
```

#### Using the list_imessage_sandbox_contacts_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListImessageSandboxContacts200Response>, Integer, Hash)> list_imessage_sandbox_contacts_with_http_info

```ruby
begin
  # List iMessage sandbox contacts
  data, status_code, headers = api_instance.list_imessage_sandbox_contacts_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListImessageSandboxContacts200Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->list_imessage_sandbox_contacts_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**ListImessageSandboxContacts200Response**](ListImessageSandboxContacts200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_imessage_sender_orders

> <ListImessageSenderOrders200Response> list_imessage_sender_orders(opts)

List iMessage sender orders

Every sender lifecycle doc your team owns (ordered or registered), across statuses. Canceled senders are omitted unless `includeCanceled=true`.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new
opts = {
  include_canceled: true # Boolean | 
}

begin
  # List iMessage sender orders
  result = api_instance.list_imessage_sender_orders(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->list_imessage_sender_orders: #{e}"
end
```

#### Using the list_imessage_sender_orders_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListImessageSenderOrders200Response>, Integer, Hash)> list_imessage_sender_orders_with_http_info(opts)

```ruby
begin
  # List iMessage sender orders
  data, status_code, headers = api_instance.list_imessage_sender_orders_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListImessageSenderOrders200Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->list_imessage_sender_orders_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **include_canceled** | **Boolean** |  | [optional][default to false] |

### Return type

[**ListImessageSenderOrders200Response**](ListImessageSenderOrders200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_imessage_senders

> <ListImessageSenders200Response> list_imessage_senders

List iMessage senders

Lists the iMessage senders registered across your accessible profiles.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new

begin
  # List iMessage senders
  result = api_instance.list_imessage_senders
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->list_imessage_senders: #{e}"
end
```

#### Using the list_imessage_senders_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListImessageSenders200Response>, Integer, Hash)> list_imessage_senders_with_http_info

```ruby
begin
  # List iMessage senders
  data, status_code, headers = api_instance.list_imessage_senders_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListImessageSenders200Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->list_imessage_senders_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**ListImessageSenders200Response**](ListImessageSenders200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## order_imessage_sender

> <OrderImessageSender202Response> order_imessage_sender(order_imessage_sender_request)

Order a new iMessage sender

Orders a NEW dedicated iMessage sender from the delivery provider. Compare with POST /v1/imessage/senders, which registers a sender you already own.  ### Activation  Activation is asynchronous (minutes to a few hours). The response is 202 with the lifecycle object; poll GET /v1/imessage/senders/{senderId} or subscribe to the account.connected webhook.  ### Billing  - Requires usage-based billing and a valid payment method. - Billing starts at activation (monthly per sender, no proration). - When the account spend threshold is below the sender price, the first month is charged before the number is bought. - When the card's answer takes longer than this request, the order is returned as `status: awaiting_payment`. The number is ordered automatically once it is paid (usually under 5 minutes).  ### Retries  Pass purchaseIntentId to make retries idempotent. The provider-side order is never retried automatically.  ### What an ordered sender includes  Ordered phone senders include SMS/RCS fallback with call forwarding, and the ability to message contacts who have not written first (sending intervals still apply). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new
order_imessage_sender_request = Zernio::OrderImessageSenderRequest.new({profile_id: 'profile_id_example', kind: 'phone'}) # OrderImessageSenderRequest | 

begin
  # Order a new iMessage sender
  result = api_instance.order_imessage_sender(order_imessage_sender_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->order_imessage_sender: #{e}"
end
```

#### Using the order_imessage_sender_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<OrderImessageSender202Response>, Integer, Hash)> order_imessage_sender_with_http_info(order_imessage_sender_request)

```ruby
begin
  # Order a new iMessage sender
  data, status_code, headers = api_instance.order_imessage_sender_with_http_info(order_imessage_sender_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <OrderImessageSender202Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->order_imessage_sender_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **order_imessage_sender_request** | [**OrderImessageSenderRequest**](OrderImessageSenderRequest.md) |  |  |

### Return type

[**OrderImessageSender202Response**](OrderImessageSender202Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## register_imessage_sender

> <RegisterImessageSender200Response> register_imessage_sender(register_imessage_sender_request)

Register an iMessage sender

Registers a provider-provisioned iMessage sender (a phone number or an email handle) that YOU already own on a profile. It creates an `imessage` account that sends and receives through the inbox conversation endpoints.  To have Zernio order a new sender for you, use POST /v1/imessage/senders/order instead.  ### Billing  Registration attaches the monthly sender fee (billed while active) and requires a payment method (402 without one).  ### Re-registering  - Re-registering the SAME handle refreshes its account. - A different handle is added as another sender, and a profile can hold several. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new
register_imessage_sender_request = Zernio::RegisterImessageSenderRequest.new({profile_id: 'profile_id_example', sender: 'sender_example'}) # RegisterImessageSenderRequest | 

begin
  # Register an iMessage sender
  result = api_instance.register_imessage_sender(register_imessage_sender_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->register_imessage_sender: #{e}"
end
```

#### Using the register_imessage_sender_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RegisterImessageSender200Response>, Integer, Hash)> register_imessage_sender_with_http_info(register_imessage_sender_request)

```ruby
begin
  # Register an iMessage sender
  data, status_code, headers = api_instance.register_imessage_sender_with_http_info(register_imessage_sender_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RegisterImessageSender200Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->register_imessage_sender_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **register_imessage_sender_request** | [**RegisterImessageSenderRequest**](RegisterImessageSenderRequest.md) |  |  |

### Return type

[**RegisterImessageSender200Response**](RegisterImessageSender200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## remove_imessage_group_participant

> <AddImessageGroupParticipant200Response> remove_imessage_group_participant(conversation_id, account_id, contact)

Remove a participant from an iMessage group

Applied asynchronously by the provider.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new
conversation_id = 'conversation_id_example' # String | 
account_id = 'account_id_example' # String | 
contact = 'contact_example' # String | E.164 phone or iMessage email

begin
  # Remove a participant from an iMessage group
  result = api_instance.remove_imessage_group_participant(conversation_id, account_id, contact)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->remove_imessage_group_participant: #{e}"
end
```

#### Using the remove_imessage_group_participant_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AddImessageGroupParticipant200Response>, Integer, Hash)> remove_imessage_group_participant_with_http_info(conversation_id, account_id, contact)

```ruby
begin
  # Remove a participant from an iMessage group
  data, status_code, headers = api_instance.remove_imessage_group_participant_with_http_info(conversation_id, account_id, contact)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AddImessageGroupParticipant200Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->remove_imessage_group_participant_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **conversation_id** | **String** |  |  |
| **account_id** | **String** |  |  |
| **contact** | **String** | E.164 phone or iMessage email |  |

### Return type

[**AddImessageGroupParticipant200Response**](AddImessageGroupParticipant200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## remove_imessage_sandbox_contact

> <UpdateYoutubeDefaultPlaylist200Response> remove_imessage_sandbox_contact(contact_id)

Remove an iMessage sandbox contact

Removes the contact and its sandbox conversation. Messages from that handle to the sandbox line are no longer delivered to you.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new
contact_id = 'contact_id_example' # String | 

begin
  # Remove an iMessage sandbox contact
  result = api_instance.remove_imessage_sandbox_contact(contact_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->remove_imessage_sandbox_contact: #{e}"
end
```

#### Using the remove_imessage_sandbox_contact_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateYoutubeDefaultPlaylist200Response>, Integer, Hash)> remove_imessage_sandbox_contact_with_http_info(contact_id)

```ruby
begin
  # Remove an iMessage sandbox contact
  data, status_code, headers = api_instance.remove_imessage_sandbox_contact_with_http_info(contact_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateYoutubeDefaultPlaylist200Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->remove_imessage_sandbox_contact_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **contact_id** | **String** |  |  |

### Return type

[**UpdateYoutubeDefaultPlaylist200Response**](UpdateYoutubeDefaultPlaylist200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## reserve_imessage_available_number

> <ReserveImessageAvailableNumber200Response> reserve_imessage_available_number(number_id)

Reserve an available iMessage number

Holds the number for 3 minutes so nobody else can order it while the buyer decides. Place the order (POST /v1/imessage/senders/order with availableNumberId) before the hold expires. No request body.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new
number_id = 'number_id_example' # String | 

begin
  # Reserve an available iMessage number
  result = api_instance.reserve_imessage_available_number(number_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->reserve_imessage_available_number: #{e}"
end
```

#### Using the reserve_imessage_available_number_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ReserveImessageAvailableNumber200Response>, Integer, Hash)> reserve_imessage_available_number_with_http_info(number_id)

```ruby
begin
  # Reserve an available iMessage number
  data, status_code, headers = api_instance.reserve_imessage_available_number_with_http_info(number_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ReserveImessageAvailableNumber200Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->reserve_imessage_available_number_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **number_id** | **String** |  |  |

### Return type

[**ReserveImessageAvailableNumber200Response**](ReserveImessageAvailableNumber200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## set_imessage_subscription

> <SetImessageSubscription200Response> set_imessage_subscription(set_imessage_subscription_request)

Subscribe or opt out an iMessage contact

Opted-out contacts are refused at send time (409 recipient_opted_out) until re-subscribed. Their inbound messages still arrive. Scoped to your account: it does not change the contact's state with other businesses.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new
set_imessage_subscription_request = Zernio::SetImessageSubscriptionRequest.new({account_id: 'account_id_example', conversation_id: 'conversation_id_example', subscribed: false}) # SetImessageSubscriptionRequest | 

begin
  # Subscribe or opt out an iMessage contact
  result = api_instance.set_imessage_subscription(set_imessage_subscription_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->set_imessage_subscription: #{e}"
end
```

#### Using the set_imessage_subscription_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SetImessageSubscription200Response>, Integer, Hash)> set_imessage_subscription_with_http_info(set_imessage_subscription_request)

```ruby
begin
  # Subscribe or opt out an iMessage contact
  data, status_code, headers = api_instance.set_imessage_subscription_with_http_info(set_imessage_subscription_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SetImessageSubscription200Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->set_imessage_subscription_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **set_imessage_subscription_request** | [**SetImessageSubscriptionRequest**](SetImessageSubscriptionRequest.md) |  |  |

### Return type

[**SetImessageSubscription200Response**](SetImessageSubscription200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_imessage_group

> <UpdateImessageGroup200Response> update_imessage_group(conversation_id, update_imessage_group_request)

Rename an iMessage group or change its photo

One change per call: either `name` or `photoUrl` (an empty `photoUrl` removes the photo). Applied asynchronously by the provider; a rename is mirrored on the inbox conversation right away.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new
conversation_id = 'conversation_id_example' # String | 
update_imessage_group_request = Zernio::UpdateImessageGroupRequest.new({account_id: 'account_id_example'}) # UpdateImessageGroupRequest | 

begin
  # Rename an iMessage group or change its photo
  result = api_instance.update_imessage_group(conversation_id, update_imessage_group_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->update_imessage_group: #{e}"
end
```

#### Using the update_imessage_group_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateImessageGroup200Response>, Integer, Hash)> update_imessage_group_with_http_info(conversation_id, update_imessage_group_request)

```ruby
begin
  # Rename an iMessage group or change its photo
  data, status_code, headers = api_instance.update_imessage_group_with_http_info(conversation_id, update_imessage_group_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateImessageGroup200Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->update_imessage_group_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **conversation_id** | **String** |  |  |
| **update_imessage_group_request** | [**UpdateImessageGroupRequest**](UpdateImessageGroupRequest.md) |  |  |

### Return type

[**UpdateImessageGroup200Response**](UpdateImessageGroup200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_imessage_sender

> <OrderImessageSender202Response> update_imessage_sender(sender_id, update_imessage_sender_request)

Update an iMessage sender

Updates what the sender shows and where its calls go:  - Display name, used in the inbox and API responses. - Contact card (vCard) recipients see when they save the sender. It is also what a contactCard send shares. - Call forwarding number. Available on phone senders ordered through Zernio (`callForwardingAvailable: true`); it must be in the same country as the sender. - What contacts see as soon as their message arrives (`autoPresence`): nothing, \"Read\" or a typing indicator. Your own inbox still shows the message as unread. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::IMessageApi.new
sender_id = 'sender_id_example' # String | 
update_imessage_sender_request = Zernio::UpdateImessageSenderRequest.new # UpdateImessageSenderRequest | 

begin
  # Update an iMessage sender
  result = api_instance.update_imessage_sender(sender_id, update_imessage_sender_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->update_imessage_sender: #{e}"
end
```

#### Using the update_imessage_sender_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<OrderImessageSender202Response>, Integer, Hash)> update_imessage_sender_with_http_info(sender_id, update_imessage_sender_request)

```ruby
begin
  # Update an iMessage sender
  data, status_code, headers = api_instance.update_imessage_sender_with_http_info(sender_id, update_imessage_sender_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <OrderImessageSender202Response>
rescue Zernio::ApiError => e
  puts "Error when calling IMessageApi->update_imessage_sender_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sender_id** | **String** |  |  |
| **update_imessage_sender_request** | [**UpdateImessageSenderRequest**](UpdateImessageSenderRequest.md) |  |  |

### Return type

[**OrderImessageSender202Response**](OrderImessageSender202Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

