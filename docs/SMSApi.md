# Zernio::SMSApi

All URIs are relative to *https://zernio.com/api*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**appeal_sms_registration**](SMSApi.md#appeal_sms_registration) | **POST** /v1/sms/registrations/{id}/appeal | Appeal a rejected campaign |
| [**create_sms_opt_out**](SMSApi.md#create_sms_opt_out) | **POST** /v1/sms/opt-outs | Record an SMS opt-out |
| [**create_sms_sender_id**](SMSApi.md#create_sms_sender_id) | **POST** /v1/sms/sender-ids | Create an alphanumeric sender ID |
| [**deactivate_sms_registration**](SMSApi.md#deactivate_sms_registration) | **DELETE** /v1/sms/registrations/{id} | Deactivate a brand/campaign registration |
| [**delete_sms_opt_out**](SMSApi.md#delete_sms_opt_out) | **DELETE** /v1/sms/opt-outs | Remove an SMS opt-out |
| [**delete_sms_sender_id**](SMSApi.md#delete_sms_sender_id) | **DELETE** /v1/sms/sender-ids/{id} | Delete an alphanumeric sender ID |
| [**disable_sms_on_number**](SMSApi.md#disable_sms_on_number) | **DELETE** /v1/phone-numbers/{id}/sms | Disable SMS on a number |
| [**enable_sms_on_number**](SMSApi.md#enable_sms_on_number) | **POST** /v1/phone-numbers/{id}/sms | Enable SMS on a number |
| [**get_sms_registration**](SMSApi.md#get_sms_registration) | **GET** /v1/sms/registrations/{id} | Get a carrier registration |
| [**list_sms_opt_outs**](SMSApi.md#list_sms_opt_outs) | **GET** /v1/sms/opt-outs | List SMS opt-outs |
| [**list_sms_registrations**](SMSApi.md#list_sms_registrations) | **GET** /v1/sms/registrations | List carrier registrations |
| [**list_sms_sender_ids**](SMSApi.md#list_sms_sender_ids) | **GET** /v1/sms/sender-ids | List alphanumeric sender IDs |
| [**lookup_sms_number**](SMSApi.md#lookup_sms_number) | **GET** /v1/sms/lookup | Look up carrier + line type |
| [**preflight_sms_registration**](SMSApi.md#preflight_sms_registration) | **POST** /v1/sms/registrations/preflight | Pre-check a carrier registration |
| [**request_sms_sender_id_limit_increase**](SMSApi.md#request_sms_sender_id_limit_increase) | **POST** /v1/sms/sender-ids/limit-request | Request a higher sender ID daily limit |
| [**resend_sms_registration_otp**](SMSApi.md#resend_sms_registration_otp) | **POST** /v1/sms/registrations/{id}/resend-otp | Re-send the sole-prop OTP |
| [**respond_to_sms_registration_review**](SMSApi.md#respond_to_sms_registration_review) | **POST** /v1/sms/registrations/{id}/respond | Reply to a change request |
| [**reuse_sms_registration_for_number**](SMSApi.md#reuse_sms_registration_for_number) | **POST** /v1/phone-numbers/{id}/sms/reuse-registration | Add number to SMS registration |
| [**send_sms**](SMSApi.md#send_sms) | **POST** /v1/sms/messages | Send an SMS/MMS |
| [**share_sms_registration**](SMSApi.md#share_sms_registration) | **POST** /v1/sms/registrations/share | Create a registration share link |
| [**start_sms_registration**](SMSApi.md#start_sms_registration) | **POST** /v1/sms/registrations | Start a carrier registration |
| [**upload_sms_opt_in_proof**](SMSApi.md#upload_sms_opt_in_proof) | **POST** /v1/sms/registrations/{id}/opt-in-proof | Upload opt-in form proof for an appeal |
| [**upload_sms_opt_in_proof_file**](SMSApi.md#upload_sms_opt_in_proof_file) | **POST** /v1/sms/opt-in-proof | Upload opt-in form proof |
| [**verify_sms_registration_otp**](SMSApi.md#verify_sms_registration_otp) | **POST** /v1/sms/registrations/{id}/verify-otp | Submit the sole-prop OTP |


## appeal_sms_registration

> <AppealSmsRegistration200Response> appeal_sms_registration(id, appeal_sms_registration_request)

Appeal a rejected campaign

Appeals a rejected 10DLC campaign with the carrier registry. On success the registration returns to `pending`.  Only a rejected registration that reached campaign creation can be appealed. A brand-level rejection should be fixed and re-verified instead.  ### Fixing content in the same call  Content rejections (e.g. an opt-in flow without a verifiable form link, or unrealistic samples) should be FIXED in the same call.  Pass the corrected `messageFlow` / `sample1` / `sample2` and the campaign is updated before the appeal is filed, so the reviewer sees the new content.  The current content is on `GET /v1/sms/registrations/{id}` (`campaignContent`). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
id = 'id_example' # String | 
appeal_sms_registration_request = Zernio::AppealSmsRegistrationRequest.new({appeal_reason: 'appeal_reason_example'}) # AppealSmsRegistrationRequest | 

begin
  # Appeal a rejected campaign
  result = api_instance.appeal_sms_registration(id, appeal_sms_registration_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->appeal_sms_registration: #{e}"
end
```

#### Using the appeal_sms_registration_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AppealSmsRegistration200Response>, Integer, Hash)> appeal_sms_registration_with_http_info(id, appeal_sms_registration_request)

```ruby
begin
  # Appeal a rejected campaign
  data, status_code, headers = api_instance.appeal_sms_registration_with_http_info(id, appeal_sms_registration_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AppealSmsRegistration200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->appeal_sms_registration_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **appeal_sms_registration_request** | [**AppealSmsRegistrationRequest**](AppealSmsRegistrationRequest.md) |  |  |

### Return type

[**AppealSmsRegistration200Response**](AppealSmsRegistration200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_sms_opt_out

> <CreateSmsOptOut200Response> create_sms_opt_out(sms_opt_out_request)

Record an SMS opt-out

Marks a recipient as opted out on one of your SMS numbers. Use it for opt-outs you collect yourself (for example keywords like UNSUB or REVOKE, which the carrier does not recognize). Sends from that number to the recipient are then refused with `409 recipient_opted_out`.  Idempotent. If the recipient is already opted out, the call succeeds and `source` keeps the original value (`inbound_stop` when they texted STOP). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
sms_opt_out_request = Zernio::SmsOptOutRequest.new({account_id: 'account_id_example', phone: 'phone_example'}) # SmsOptOutRequest | 

begin
  # Record an SMS opt-out
  result = api_instance.create_sms_opt_out(sms_opt_out_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->create_sms_opt_out: #{e}"
end
```

#### Using the create_sms_opt_out_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateSmsOptOut200Response>, Integer, Hash)> create_sms_opt_out_with_http_info(sms_opt_out_request)

```ruby
begin
  # Record an SMS opt-out
  data, status_code, headers = api_instance.create_sms_opt_out_with_http_info(sms_opt_out_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateSmsOptOut200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->create_sms_opt_out_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sms_opt_out_request** | [**SmsOptOutRequest**](SmsOptOutRequest.md) |  |  |

### Return type

[**CreateSmsOptOut200Response**](CreateSmsOptOut200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_sms_sender_id

> <CreateSmsSenderId200Response> create_sms_sender_id(create_sms_sender_id_request)

Create an alphanumeric sender ID

Registers an alphanumeric sender ID (e.g. `ZERNIO`), a branded `from` for one-way international SMS.  No phone number purchase or carrier registration is needed. Once created, pass it as `from` on `POST /v1/sms/messages`.  ### Constraints  - 3-11 characters (letters, digits, spaces; at least one letter). - Sends cannot reach the US, Canada, or Puerto Rico. - Sends are text-only, and recipients cannot reply. - Sender IDs that impersonate well-known brands or institutions are rejected.  ### Uniqueness  Names are not exclusive: the same sender ID can be registered by any number of teams. Creating the same sender ID again is a no-op (re-activates it after a delete). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
create_sms_sender_id_request = Zernio::CreateSmsSenderIdRequest.new({sender_id: 'sender_id_example'}) # CreateSmsSenderIdRequest | 

begin
  # Create an alphanumeric sender ID
  result = api_instance.create_sms_sender_id(create_sms_sender_id_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->create_sms_sender_id: #{e}"
end
```

#### Using the create_sms_sender_id_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateSmsSenderId200Response>, Integer, Hash)> create_sms_sender_id_with_http_info(create_sms_sender_id_request)

```ruby
begin
  # Create an alphanumeric sender ID
  data, status_code, headers = api_instance.create_sms_sender_id_with_http_info(create_sms_sender_id_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateSmsSenderId200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->create_sms_sender_id_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_sms_sender_id_request** | [**CreateSmsSenderIdRequest**](CreateSmsSenderIdRequest.md) |  |  |

### Return type

[**CreateSmsSenderId200Response**](CreateSmsSenderId200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## deactivate_sms_registration

> <DeactivateSmsRegistration200Response> deactivate_sms_registration(id)

Deactivate a brand/campaign registration

Terminates the campaign with the carrier registry so the recurring monthly campaign fee stops (carriers bill the first 3 months of a campaign regardless). Idempotent.  - Numbers covered by it can no longer SEND texts (receiving is unaffected) until they're registered under a new brand. - Irreversible: a deactivated campaign cannot be restored. Texting again later requires a new registration (new one-time and review fees). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
id = 'id_example' # String | 

begin
  # Deactivate a brand/campaign registration
  result = api_instance.deactivate_sms_registration(id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->deactivate_sms_registration: #{e}"
end
```

#### Using the deactivate_sms_registration_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DeactivateSmsRegistration200Response>, Integer, Hash)> deactivate_sms_registration_with_http_info(id)

```ruby
begin
  # Deactivate a brand/campaign registration
  data, status_code, headers = api_instance.deactivate_sms_registration_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DeactivateSmsRegistration200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->deactivate_sms_registration_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |

### Return type

[**DeactivateSmsRegistration200Response**](DeactivateSmsRegistration200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_sms_opt_out

> <DeleteSmsOptOut200Response> delete_sms_opt_out(sms_opt_out_request)

Remove an SMS opt-out

Re-subscribes a recipient you opted out with `POST /v1/sms/opt-outs`. Succeeds as a no-op when the recipient is not opted out.  An opt-out the recipient made themselves (texting STOP) cannot be removed here: the carrier keeps blocking the number until they text START, so this returns `409 recipient_opted_out`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
sms_opt_out_request = Zernio::SmsOptOutRequest.new({account_id: 'account_id_example', phone: 'phone_example'}) # SmsOptOutRequest | 

begin
  # Remove an SMS opt-out
  result = api_instance.delete_sms_opt_out(sms_opt_out_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->delete_sms_opt_out: #{e}"
end
```

#### Using the delete_sms_opt_out_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DeleteSmsOptOut200Response>, Integer, Hash)> delete_sms_opt_out_with_http_info(sms_opt_out_request)

```ruby
begin
  # Remove an SMS opt-out
  data, status_code, headers = api_instance.delete_sms_opt_out_with_http_info(sms_opt_out_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DeleteSmsOptOut200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->delete_sms_opt_out_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sms_opt_out_request** | [**SmsOptOutRequest**](SmsOptOutRequest.md) |  |  |

### Return type

[**DeleteSmsOptOut200Response**](DeleteSmsOptOut200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_sms_sender_id

> <DeleteSmsSenderId200Response> delete_sms_sender_id(id)

Delete an alphanumeric sender ID

Deactivates the sender ID so it can no longer send. Re-creating the same sender ID via `POST /v1/sms/sender-ids` re-activates it. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
id = 'id_example' # String | Sender ID resource id.

begin
  # Delete an alphanumeric sender ID
  result = api_instance.delete_sms_sender_id(id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->delete_sms_sender_id: #{e}"
end
```

#### Using the delete_sms_sender_id_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DeleteSmsSenderId200Response>, Integer, Hash)> delete_sms_sender_id_with_http_info(id)

```ruby
begin
  # Delete an alphanumeric sender ID
  data, status_code, headers = api_instance.delete_sms_sender_id_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DeleteSmsSenderId200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->delete_sms_sender_id_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Sender ID resource id. |  |

### Return type

[**DeleteSmsSenderId200Response**](DeleteSmsSenderId200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## disable_sms_on_number

> <DisableSmsOnNumber200Response> disable_sms_on_number(id)

Disable SMS on a number

Turns off SMS for the number (deactivates its SMS account). The carrier registration is untouched, so re-enabling later reactivates it, with no re-registration. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
id = 'id_example' # String | 

begin
  # Disable SMS on a number
  result = api_instance.disable_sms_on_number(id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->disable_sms_on_number: #{e}"
end
```

#### Using the disable_sms_on_number_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DisableSmsOnNumber200Response>, Integer, Hash)> disable_sms_on_number_with_http_info(id)

```ruby
begin
  # Disable SMS on a number
  data, status_code, headers = api_instance.disable_sms_on_number_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DisableSmsOnNumber200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->disable_sms_on_number_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |

### Return type

[**DisableSmsOnNumber200Response**](DisableSmsOnNumber200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## enable_sms_on_number

> <EnableSmsOnNumber200Response> enable_sms_on_number(id)

Enable SMS on a number

Turns on SMS for one of your numbers. Idempotent: re-running re-attempts any carrier-side setup that failed.  ### Carrier capability check  The number's real carrier capability is checked first:  - `smsCapable: false`: the number type can't do SMS at all. - `notReady: true`: the number is still provisioning at the carrier; try again once provisioning finishes. - `pending: true`: the carrier refused to enable messaging on the number for now. SMS stays off, and we keep retrying and turn it on automatically once the carrier allows it.  ### US registration  US numbers additionally need a carrier registration before messages deliver. The response tells you which path applies:  - `alreadyRegistered: true`: a prior registration still covers this number; SMS was reactivated. - `reusable` set: you have an approved registration this number can join in one click via `POST /v1/phone-numbers/{id}/sms/reuse-registration` (no new brand/campaign, no extra carrier fee). - `needsRegistration: true` and no `reusable`: start one via `POST /v1/sms/registrations`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
id = 'id_example' # String | Phone number record ID (from GET /v1/phone-numbers).

begin
  # Enable SMS on a number
  result = api_instance.enable_sms_on_number(id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->enable_sms_on_number: #{e}"
end
```

#### Using the enable_sms_on_number_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EnableSmsOnNumber200Response>, Integer, Hash)> enable_sms_on_number_with_http_info(id)

```ruby
begin
  # Enable SMS on a number
  data, status_code, headers = api_instance.enable_sms_on_number_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EnableSmsOnNumber200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->enable_sms_on_number_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Phone number record ID (from GET /v1/phone-numbers). |  |

### Return type

[**EnableSmsOnNumber200Response**](EnableSmsOnNumber200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_sms_registration

> <GetSmsRegistration200Response> get_sms_registration(id)

Get a carrier registration

Poll this for approval progress after starting a registration.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
id = 'id_example' # String | 

begin
  # Get a carrier registration
  result = api_instance.get_sms_registration(id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->get_sms_registration: #{e}"
end
```

#### Using the get_sms_registration_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetSmsRegistration200Response>, Integer, Hash)> get_sms_registration_with_http_info(id)

```ruby
begin
  # Get a carrier registration
  data, status_code, headers = api_instance.get_sms_registration_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetSmsRegistration200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->get_sms_registration_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |

### Return type

[**GetSmsRegistration200Response**](GetSmsRegistration200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_sms_opt_outs

> <ListSmsOptOuts200Response> list_sms_opt_outs(opts)

List SMS opt-outs

The recipients who opted out of SMS across your numbers, most recent first: those who replied STOP and those you recorded with `POST /v1/sms/opt-outs`. `source` says which. Compliance surface: you must be able to see and export your opt-out list. Pass `format=csv` to download a CSV instead of JSON. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
opts = {
  format: 'json', # String | 
  limit: 56 # Integer | 
}

begin
  # List SMS opt-outs
  result = api_instance.list_sms_opt_outs(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->list_sms_opt_outs: #{e}"
end
```

#### Using the list_sms_opt_outs_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListSmsOptOuts200Response>, Integer, Hash)> list_sms_opt_outs_with_http_info(opts)

```ruby
begin
  # List SMS opt-outs
  data, status_code, headers = api_instance.list_sms_opt_outs_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListSmsOptOuts200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->list_sms_opt_outs_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **format** | **String** |  | [optional][default to &#39;json&#39;] |
| **limit** | **Integer** |  | [optional][default to 500] |

### Return type

[**ListSmsOptOuts200Response**](ListSmsOptOuts200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, text/csv


## list_sms_registrations

> <ListSmsRegistrations200Response> list_sms_registrations(opts)

List carrier registrations

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
opts = {
  include_deactivated: true # Boolean | Deactivated (terminated) registrations are hidden by default. Pass true to include them.
}

begin
  # List carrier registrations
  result = api_instance.list_sms_registrations(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->list_sms_registrations: #{e}"
end
```

#### Using the list_sms_registrations_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListSmsRegistrations200Response>, Integer, Hash)> list_sms_registrations_with_http_info(opts)

```ruby
begin
  # List carrier registrations
  data, status_code, headers = api_instance.list_sms_registrations_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListSmsRegistrations200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->list_sms_registrations_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **include_deactivated** | **Boolean** | Deactivated (terminated) registrations are hidden by default. Pass true to include them. | [optional] |

### Return type

[**ListSmsRegistrations200Response**](ListSmsRegistrations200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_sms_sender_ids

> <ListSmsSenderIds200Response> list_sms_sender_ids

List alphanumeric sender IDs

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new

begin
  # List alphanumeric sender IDs
  result = api_instance.list_sms_sender_ids
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->list_sms_sender_ids: #{e}"
end
```

#### Using the list_sms_sender_ids_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListSmsSenderIds200Response>, Integer, Hash)> list_sms_sender_ids_with_http_info

```ruby
begin
  # List alphanumeric sender IDs
  data, status_code, headers = api_instance.list_sms_sender_ids_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListSmsSenderIds200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->list_sms_sender_ids_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**ListSmsSenderIds200Response**](ListSmsSenderIds200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## lookup_sms_number

> <LookupSmsNumber200Response> lookup_sms_number(number)

Look up carrier + line type

Carrier name and line type (mobile / landline / voip / toll-free) for a number, plus `smsReachable`. Use it to validate recipients before sending. Each lookup is billed by the carrier-data provider, so call it explicitly (e.g. pre-validating an opt-in list), not on every send. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
number = 'number_example' # String | Number to look up (E.164; formatting is normalized).

begin
  # Look up carrier + line type
  result = api_instance.lookup_sms_number(number)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->lookup_sms_number: #{e}"
end
```

#### Using the lookup_sms_number_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<LookupSmsNumber200Response>, Integer, Hash)> lookup_sms_number_with_http_info(number)

```ruby
begin
  # Look up carrier + line type
  data, status_code, headers = api_instance.lookup_sms_number_with_http_info(number)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <LookupSmsNumber200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->lookup_sms_number_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **number** | **String** | Number to look up (E.164; formatting is normalized). |  |

### Return type

[**LookupSmsNumber200Response**](LookupSmsNumber200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## preflight_sms_registration

> <PreflightSmsRegistration200Response> preflight_sms_registration(preflight_sms_registration_request)

Pre-check a carrier registration

Dry-run of `POST /v1/sms/registrations` for 10DLC. It returns the findings WITHOUT creating anything.  It does three things:  1. Validates and composes the exact brand/campaign payloads a submission would store (branding, disclosures, auto-replies). 2. Runs deterministic compliance lints over them. 3. Runs an AI reviewer over them.  Use it to fix issues before submitting. `block` severity findings indicate a near-certain carrier rejection. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
preflight_sms_registration_request = Zernio::PreflightSmsRegistrationRequest.new({registration_type: 'standard_10dlc', brand: 3.56, campaign: 3.56}) # PreflightSmsRegistrationRequest | 

begin
  # Pre-check a carrier registration
  result = api_instance.preflight_sms_registration(preflight_sms_registration_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->preflight_sms_registration: #{e}"
end
```

#### Using the preflight_sms_registration_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PreflightSmsRegistration200Response>, Integer, Hash)> preflight_sms_registration_with_http_info(preflight_sms_registration_request)

```ruby
begin
  # Pre-check a carrier registration
  data, status_code, headers = api_instance.preflight_sms_registration_with_http_info(preflight_sms_registration_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PreflightSmsRegistration200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->preflight_sms_registration_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **preflight_sms_registration_request** | [**PreflightSmsRegistrationRequest**](PreflightSmsRegistrationRequest.md) |  |  |

### Return type

[**PreflightSmsRegistration200Response**](PreflightSmsRegistration200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## request_sms_sender_id_limit_increase

> <RequestSmsSenderIdLimitIncrease200Response> request_sms_sender_id_limit_increase(request_sms_sender_id_limit_increase_request)

Request a higher sender ID daily limit

Asks support to raise the team's daily sender-ID message cap. There is no self-serve raise: the request (desired cap + use case) is reviewed manually, usually within a business day. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
request_sms_sender_id_limit_increase_request = Zernio::RequestSmsSenderIdLimitIncreaseRequest.new({requested_cap: 37, reason: 'reason_example'}) # RequestSmsSenderIdLimitIncreaseRequest | 

begin
  # Request a higher sender ID daily limit
  result = api_instance.request_sms_sender_id_limit_increase(request_sms_sender_id_limit_increase_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->request_sms_sender_id_limit_increase: #{e}"
end
```

#### Using the request_sms_sender_id_limit_increase_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RequestSmsSenderIdLimitIncrease200Response>, Integer, Hash)> request_sms_sender_id_limit_increase_with_http_info(request_sms_sender_id_limit_increase_request)

```ruby
begin
  # Request a higher sender ID daily limit
  data, status_code, headers = api_instance.request_sms_sender_id_limit_increase_with_http_info(request_sms_sender_id_limit_increase_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RequestSmsSenderIdLimitIncrease200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->request_sms_sender_id_limit_increase_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **request_sms_sender_id_limit_increase_request** | [**RequestSmsSenderIdLimitIncreaseRequest**](RequestSmsSenderIdLimitIncreaseRequest.md) |  |  |

### Return type

[**RequestSmsSenderIdLimitIncrease200Response**](RequestSmsSenderIdLimitIncrease200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## resend_sms_registration_otp

> <ResendSmsRegistrationOtp200Response> resend_sms_registration_otp(id)

Re-send the sole-prop OTP

Re-sends the sole-proprietor verification PIN to the brand's mobile number. Use it when the original code expired or never arrived. Only valid while the registration is pending and awaiting its OTP; rate limited to one send per minute. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
id = 'id_example' # String | 

begin
  # Re-send the sole-prop OTP
  result = api_instance.resend_sms_registration_otp(id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->resend_sms_registration_otp: #{e}"
end
```

#### Using the resend_sms_registration_otp_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ResendSmsRegistrationOtp200Response>, Integer, Hash)> resend_sms_registration_otp_with_http_info(id)

```ruby
begin
  # Re-send the sole-prop OTP
  data, status_code, headers = api_instance.resend_sms_registration_otp_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ResendSmsRegistrationOtp200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->resend_sms_registration_otp_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |

### Return type

[**ResendSmsRegistrationOtp200Response**](ResendSmsRegistrationOtp200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## respond_to_sms_registration_review

> <RespondToSmsRegistrationReview200Response> respond_to_sms_registration_review(id, respond_to_sms_registration_review_request)

Reply to a change request

Replies to a reviewer change request on a registration in `changes_requested` state. Send a note, hosted document URLs (from `POST /v1/sms/opt-in-proof`), or both, sent together.  When the request was written as points (`reviewRequest` on the registration), send one entry in `answers` per point.  ### What happens next  - The registration returns to `requested` (back in review), and you do not need to resubmit the whole registration. - A `rejected` registration can also be answered when we asked for changes to fix it (`reviewRequest` set); it stays `rejected`.  To change the submitted brand/campaign fields themselves, resubmit via `POST /v1/sms/registrations` with `resubmitRequestId` instead. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
id = 'id_example' # String | 
respond_to_sms_registration_review_request = Zernio::RespondToSmsRegistrationReviewRequest.new # RespondToSmsRegistrationReviewRequest | 

begin
  # Reply to a change request
  result = api_instance.respond_to_sms_registration_review(id, respond_to_sms_registration_review_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->respond_to_sms_registration_review: #{e}"
end
```

#### Using the respond_to_sms_registration_review_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RespondToSmsRegistrationReview200Response>, Integer, Hash)> respond_to_sms_registration_review_with_http_info(id, respond_to_sms_registration_review_request)

```ruby
begin
  # Reply to a change request
  data, status_code, headers = api_instance.respond_to_sms_registration_review_with_http_info(id, respond_to_sms_registration_review_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RespondToSmsRegistrationReview200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->respond_to_sms_registration_review_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **respond_to_sms_registration_review_request** | [**RespondToSmsRegistrationReviewRequest**](RespondToSmsRegistrationReviewRequest.md) |  |  |

### Return type

[**RespondToSmsRegistrationReview200Response**](RespondToSmsRegistrationReview200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## reuse_sms_registration_for_number

> <ReuseSmsRegistrationForNumber200Response> reuse_sms_registration_for_number(id)

Add number to SMS registration

Attaches this number to your existing approved 10DLC campaign instead of running a fresh registration: the number inherits the campaign's approval (no new brand or campaign, no extra carrier fee). Enable SMS on the number first (`POST /v1/phone-numbers/{id}/sms`; its response tells you whether a reusable registration exists). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
id = 'id_example' # String | 

begin
  # Add number to SMS registration
  result = api_instance.reuse_sms_registration_for_number(id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->reuse_sms_registration_for_number: #{e}"
end
```

#### Using the reuse_sms_registration_for_number_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ReuseSmsRegistrationForNumber200Response>, Integer, Hash)> reuse_sms_registration_for_number_with_http_info(id)

```ruby
begin
  # Add number to SMS registration
  data, status_code, headers = api_instance.reuse_sms_registration_for_number_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ReuseSmsRegistrationForNumber200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->reuse_sms_registration_for_number_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |

### Return type

[**ReuseSmsRegistrationForNumber200Response**](ReuseSmsRegistrationForNumber200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## send_sms

> <SendSms200Response> send_sms(send_sms_request, opts)

Send an SMS/MMS

Sends an SMS (or MMS when `mediaUrls` is set) from one of your SMS-enabled numbers. At least one of `text` / `mediaUrls` is required. Both numbers are normalized to E.164, so `from` matches regardless of formatting and replies thread into the same inbox conversation.  US numbers must have an approved carrier registration (`/v1/sms/registrations`) before messages deliver.  **Replies and delivery status arrive as webhooks**, not by polling: an inbound reply fires `message.received` with `platform: \"sms\"`, the first message of a new thread also fires `conversation.started`, and this message's own outcome fires `message.delivered` or `message.failed` (the latter carrying the carrier's error code).  **Opted-out recipients:** a send to a number that replied STOP is refused with `409`, never silently dropped.  **Idempotency:** send an `Idempotency-Key` header to make retries safe: same key + same body replays the original response instead of sending a second message; same key + different body returns 422; a key still in flight returns 409. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
send_sms_request = Zernio::SendSmsRequest.new({from: 'from_example', to: 'to_example'}) # SendSmsRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | Optional client-generated unique key (e.g. a UUID) that makes retries safe.  - Same key + same body: replays the original response. - Same key + different body: 422. - Key still processing: 409.  A request cut off mid-handler (e.g. by a function timeout) can leave its key in progress, answering 409 until the key expires after 24 hours.  On the Ads create, boost and duplicate endpoints, a same-body retry runs again once the cut-off request started more than 15 minutes ago. 
}

begin
  # Send an SMS/MMS
  result = api_instance.send_sms(send_sms_request, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->send_sms: #{e}"
end
```

#### Using the send_sms_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SendSms200Response>, Integer, Hash)> send_sms_with_http_info(send_sms_request, opts)

```ruby
begin
  # Send an SMS/MMS
  data, status_code, headers = api_instance.send_sms_with_http_info(send_sms_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SendSms200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->send_sms_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **send_sms_request** | [**SendSmsRequest**](SendSmsRequest.md) |  |  |
| **idempotency_key** | **String** | Optional client-generated unique key (e.g. a UUID) that makes retries safe.  - Same key + same body: replays the original response. - Same key + different body: 422. - Key still processing: 409.  A request cut off mid-handler (e.g. by a function timeout) can leave its key in progress, answering 409 until the key expires after 24 hours.  On the Ads create, boost and duplicate endpoints, a same-body retry runs again once the cut-off request started more than 15 minutes ago.  | [optional] |

### Return type

[**SendSms200Response**](SendSms200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## share_sms_registration

> <ShareBrandedCallingIdentityForm200Response> share_sms_registration(share_sms_registration_request)

Create a registration share link

Creates a single-use, expiring link (valid 7 days) that lets someone else (whoever has the legal business details) fill in the carrier registration form for one of your numbers, without a Zernio login. The registration is created under your account once the form is submitted. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
share_sms_registration_request = Zernio::ShareSmsRegistrationRequest.new({number_id: 'number_id_example'}) # ShareSmsRegistrationRequest | 

begin
  # Create a registration share link
  result = api_instance.share_sms_registration(share_sms_registration_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->share_sms_registration: #{e}"
end
```

#### Using the share_sms_registration_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ShareBrandedCallingIdentityForm200Response>, Integer, Hash)> share_sms_registration_with_http_info(share_sms_registration_request)

```ruby
begin
  # Create a registration share link
  data, status_code, headers = api_instance.share_sms_registration_with_http_info(share_sms_registration_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ShareBrandedCallingIdentityForm200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->share_sms_registration_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **share_sms_registration_request** | [**ShareSmsRegistrationRequest**](ShareSmsRegistrationRequest.md) |  |  |

### Return type

[**ShareBrandedCallingIdentityForm200Response**](ShareBrandedCallingIdentityForm200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## start_sms_registration

> <StartSmsRegistration200Response> start_sms_registration(start_sms_registration_request)

Start a carrier registration

Starts the US carrier registration that a number needs before SMS delivers: 10DLC (standard company or sole-proprietor) or toll-free verification.  - 10DLC needs `brand` + `campaign`. - Toll-free needs `tollFree`.  Approval is asynchronous; poll `GET /v1/sms/registrations/{id}`. Sole-prop registrations first need the OTP step: a code is texted to the brand's mobile number, submit it via `/verify-otp`.  ### Alternatives  - Already have an approved registration? Add another number to it with `POST /v1/phone-numbers/{id}/sms/reuse-registration` instead of registering (and paying the carrier brand fee) again. - Rather have your client fill in the legal business details? Create a share link with `POST /v1/sms/registrations/share`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
start_sms_registration_request = Zernio::StartSmsRegistrationRequest.new({registration_type: 'standard_10dlc'}) # StartSmsRegistrationRequest | 

begin
  # Start a carrier registration
  result = api_instance.start_sms_registration(start_sms_registration_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->start_sms_registration: #{e}"
end
```

#### Using the start_sms_registration_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<StartSmsRegistration200Response>, Integer, Hash)> start_sms_registration_with_http_info(start_sms_registration_request)

```ruby
begin
  # Start a carrier registration
  data, status_code, headers = api_instance.start_sms_registration_with_http_info(start_sms_registration_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <StartSmsRegistration200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->start_sms_registration_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_sms_registration_request** | [**StartSmsRegistrationRequest**](StartSmsRegistrationRequest.md) |  |  |

### Return type

[**StartSmsRegistration200Response**](StartSmsRegistration200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## upload_sms_opt_in_proof

> <UploadSmsOptInProofFile200Response> upload_sms_opt_in_proof(id, file)

Upload opt-in form proof for an appeal

Hosts a screenshot (or PDF) of your SMS opt-in form and returns its public URL.  Carrier reviewers reject campaigns whose consent can't be verified and ask for a \"link/screenshot of the opt-in form\".  The registry has no attachment field, so include the returned URL inside the `messageFlow` you submit with the appeal (`POST /v1/sms/registrations/{id}/appeal`). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
id = 'id_example' # String | 
file = File.new('/path/to/some/file') # File | PNG, JPG, WebP, GIF or PDF, max 4MB.

begin
  # Upload opt-in form proof for an appeal
  result = api_instance.upload_sms_opt_in_proof(id, file)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->upload_sms_opt_in_proof: #{e}"
end
```

#### Using the upload_sms_opt_in_proof_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UploadSmsOptInProofFile200Response>, Integer, Hash)> upload_sms_opt_in_proof_with_http_info(id, file)

```ruby
begin
  # Upload opt-in form proof for an appeal
  data, status_code, headers = api_instance.upload_sms_opt_in_proof_with_http_info(id, file)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UploadSmsOptInProofFile200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->upload_sms_opt_in_proof_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **file** | **File** | PNG, JPG, WebP, GIF or PDF, max 4MB. |  |

### Return type

[**UploadSmsOptInProofFile200Response**](UploadSmsOptInProofFile200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json


## upload_sms_opt_in_proof_file

> <UploadSmsOptInProofFile200Response> upload_sms_opt_in_proof_file(file)

Upload opt-in form proof

Hosts a screenshot (or PDF) of your SMS opt-in form and returns its public URL.  Include that URL in the campaign's `messageFlow` (the opt-in workflow text). The carrier registry has no attachment field, so reviewers verify consent by opening links in that answer.  Works before a registration exists (use it when registering) and for appeals. `/v1/sms/registrations/{id}/opt-in-proof` is an alias. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
file = File.new('/path/to/some/file') # File | PNG, JPG, WebP, GIF or PDF, max 4MB.

begin
  # Upload opt-in form proof
  result = api_instance.upload_sms_opt_in_proof_file(file)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->upload_sms_opt_in_proof_file: #{e}"
end
```

#### Using the upload_sms_opt_in_proof_file_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UploadSmsOptInProofFile200Response>, Integer, Hash)> upload_sms_opt_in_proof_file_with_http_info(file)

```ruby
begin
  # Upload opt-in form proof
  data, status_code, headers = api_instance.upload_sms_opt_in_proof_file_with_http_info(file)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UploadSmsOptInProofFile200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->upload_sms_opt_in_proof_file_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **file** | **File** | PNG, JPG, WebP, GIF or PDF, max 4MB. |  |

### Return type

[**UploadSmsOptInProofFile200Response**](UploadSmsOptInProofFile200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json


## verify_sms_registration_otp

> <VerifySmsRegistrationOtp200Response> verify_sms_registration_otp(id, verify_sms_registration_otp_request)

Submit the sole-prop OTP

Completes sole-proprietor 10DLC brand verification by submitting the one-time PIN texted to the brand's mobile number. On success the registration continues to campaign creation automatically. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization (JWT): bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::SMSApi.new
id = 'id_example' # String | 
verify_sms_registration_otp_request = Zernio::VerifySmsRegistrationOtpRequest.new({otp_pin: 'otp_pin_example'}) # VerifySmsRegistrationOtpRequest | 

begin
  # Submit the sole-prop OTP
  result = api_instance.verify_sms_registration_otp(id, verify_sms_registration_otp_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->verify_sms_registration_otp: #{e}"
end
```

#### Using the verify_sms_registration_otp_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<VerifySmsRegistrationOtp200Response>, Integer, Hash)> verify_sms_registration_otp_with_http_info(id, verify_sms_registration_otp_request)

```ruby
begin
  # Submit the sole-prop OTP
  data, status_code, headers = api_instance.verify_sms_registration_otp_with_http_info(id, verify_sms_registration_otp_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <VerifySmsRegistrationOtp200Response>
rescue Zernio::ApiError => e
  puts "Error when calling SMSApi->verify_sms_registration_otp_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **verify_sms_registration_otp_request** | [**VerifySmsRegistrationOtpRequest**](VerifySmsRegistrationOtpRequest.md) |  |  |

### Return type

[**VerifySmsRegistrationOtp200Response**](VerifySmsRegistrationOtp200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

