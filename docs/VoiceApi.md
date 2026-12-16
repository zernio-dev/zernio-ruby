# Zernio::VoiceApi

All URIs are relative to *https://zernio.com/api*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**attach_number_to_sip_trunk**](VoiceApi.md#attach_number_to_sip_trunk) | **POST** /v1/phone-numbers/{id}/sip-trunk | Attach a number to a SIP trunk |
| [**create_sip_trunk**](VoiceApi.md#create_sip_trunk) | **POST** /v1/phone-numbers/sip-trunks | Create a SIP trunk |
| [**create_voice_call**](VoiceApi.md#create_voice_call) | **POST** /v1/voice/calls | Place an outbound phone call |
| [**create_voice_web_inbound_session**](VoiceApi.md#create_voice_web_inbound_session) | **POST** /v1/voice/calls/web/inbound | Register a browser to receive calls |
| [**create_voice_web_session**](VoiceApi.md#create_voice_web_session) | **POST** /v1/voice/calls/web | Mint a browser softphone session |
| [**delete_sip_trunk**](VoiceApi.md#delete_sip_trunk) | **DELETE** /v1/phone-numbers/sip-trunks/{id} | Delete a SIP trunk |
| [**detach_number_from_sip_trunk**](VoiceApi.md#detach_number_from_sip_trunk) | **DELETE** /v1/phone-numbers/{id}/sip-trunk | Detach a number from its SIP trunk |
| [**dial_voice_web_call**](VoiceApi.md#dial_voice_web_call) | **POST** /v1/voice/calls/web/dial | Dial from the browser softphone |
| [**disable_voice_on_number**](VoiceApi.md#disable_voice_on_number) | **DELETE** /v1/phone-numbers/{id}/voice | Disable phone calling on a number |
| [**enable_voice_on_number**](VoiceApi.md#enable_voice_on_number) | **POST** /v1/phone-numbers/{id}/voice | Enable phone calling on a number |
| [**end_voice_call**](VoiceApi.md#end_voice_call) | **POST** /v1/voice/calls/{id}/end | Hang up a live call |
| [**get_sip_trunk**](VoiceApi.md#get_sip_trunk) | **GET** /v1/phone-numbers/sip-trunks/{id} | Get a SIP trunk |
| [**get_voice_call**](VoiceApi.md#get_voice_call) | **GET** /v1/voice/calls/{id} | Get a phone call |
| [**get_voice_call_estimate**](VoiceApi.md#get_voice_call_estimate) | **GET** /v1/voice/calls/estimate | Estimate call cost |
| [**get_voice_call_recording**](VoiceApi.md#get_voice_call_recording) | **GET** /v1/voice/calls/{id}/recording | Get a call recording |
| [**list_sip_trunks**](VoiceApi.md#list_sip_trunks) | **GET** /v1/phone-numbers/sip-trunks | List SIP trunks |
| [**list_voice_calls**](VoiceApi.md#list_voice_calls) | **GET** /v1/voice/calls | List phone calls |
| [**rotate_sip_trunk_credentials**](VoiceApi.md#rotate_sip_trunk_credentials) | **POST** /v1/phone-numbers/sip-trunks/{id}/rotate-credentials | Rotate a SIP trunk&#39;s password |
| [**transfer_voice_call**](VoiceApi.md#transfer_voice_call) | **POST** /v1/voice/calls/{id}/transfer | Blind-transfer a live call |


## attach_number_to_sip_trunk

> <AttachNumberToSipTrunk200Response> attach_number_to_sip_trunk(id, attach_number_to_sip_trunk_request)

Attach a number to a SIP trunk

Routes the number's calls to the trunk. The external platform receives its inbound directly and can present it as outbound caller ID.  While attached, Zernio-side voice features are off for this number: call forwarding, IVR, voicemail, recording, the softphone, and WhatsApp calling. So the number must have Calls and WhatsApp calling disabled before attaching.  SMS and WhatsApp messaging are unaffected. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::VoiceApi.new
id = 'id_example' # String | Phone number record ID (from GET /v1/phone-numbers).
attach_number_to_sip_trunk_request = Zernio::AttachNumberToSipTrunkRequest.new({trunk_id: 'trunk_id_example'}) # AttachNumberToSipTrunkRequest | 

begin
  # Attach a number to a SIP trunk
  result = api_instance.attach_number_to_sip_trunk(id, attach_number_to_sip_trunk_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->attach_number_to_sip_trunk: #{e}"
end
```

#### Using the attach_number_to_sip_trunk_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AttachNumberToSipTrunk200Response>, Integer, Hash)> attach_number_to_sip_trunk_with_http_info(id, attach_number_to_sip_trunk_request)

```ruby
begin
  # Attach a number to a SIP trunk
  data, status_code, headers = api_instance.attach_number_to_sip_trunk_with_http_info(id, attach_number_to_sip_trunk_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AttachNumberToSipTrunk200Response>
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->attach_number_to_sip_trunk_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Phone number record ID (from GET /v1/phone-numbers). |  |
| **attach_number_to_sip_trunk_request** | [**AttachNumberToSipTrunkRequest**](AttachNumberToSipTrunkRequest.md) |  |  |

### Return type

[**AttachNumberToSipTrunk200Response**](AttachNumberToSipTrunk200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_sip_trunk

> <CreateSipTrunk201Response> create_sip_trunk(create_sip_trunk_request)

Create a SIP trunk

Creates a SIP trunk an external voice platform (Retell, ElevenLabs, Vapi, or any SIP endpoint) can import your Zernio numbers into. The trunk carries both directions: inbound calls on attached numbers are delivered to `sipHost`, and the platform originates outbound calls through `termination.uri` with the digest credentials.  The `digestPassword` is returned only by this call (and by rotate-credentials); store it immediately. Attach any number of numbers to a trunk. Several trunks may point at the same host. Each carries its own credentials and spend cap, so separate destinations (e.g. an agency's clients) stay isolated. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::VoiceApi.new
create_sip_trunk_request = Zernio::CreateSipTrunkRequest.new({label: 'label_example', sip_host: 'sip_host_example'}) # CreateSipTrunkRequest | 

begin
  # Create a SIP trunk
  result = api_instance.create_sip_trunk(create_sip_trunk_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->create_sip_trunk: #{e}"
end
```

#### Using the create_sip_trunk_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateSipTrunk201Response>, Integer, Hash)> create_sip_trunk_with_http_info(create_sip_trunk_request)

```ruby
begin
  # Create a SIP trunk
  data, status_code, headers = api_instance.create_sip_trunk_with_http_info(create_sip_trunk_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateSipTrunk201Response>
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->create_sip_trunk_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_sip_trunk_request** | [**CreateSipTrunkRequest**](CreateSipTrunkRequest.md) |  |  |

### Return type

[**CreateSipTrunk201Response**](CreateSipTrunk201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_voice_call

> <CreateVoiceCall200Response> create_voice_call(create_voice_call_request, opts)

Place an outbound phone call

Dials `to` FROM one of your voice-enabled numbers and, on answer, bridges the callee to the number's stored forward destination, or to the per-call `forwardTo` override.  Destinations can be your own AI voice agent (Vapi/Retell), a phone, or a SIP endpoint. An optional `greeting` is spoken to the callee before the bridge.  ### Response and limits  The 200 response means the call is dialing. The lifecycle continues asynchronously: track it via `GET /v1/voice/calls/{id}` or the `call.*` webhooks.  Calls are not capped by count. Each team runs at most 10 calls at once (outbound calls plus calls forwarded to a phone) and has a daily safety limit on calling spend over the last 24 hours.  The profile of the calling number can set tighter limits of its own (`maxOutboundCallsPerHour`, `maxDailyCallSpendUsd` on the profile; see `GET /v1/profiles/{profileId}/limits`).  Past a limit the call is refused with 429 `call_limit_reached`, and `details.limit` names it.  ### Balance time limit  On balance billing a call runs only as long as the balance, plus what auto top-up can still add this month, funds at its per-minute price, minus calls already in progress. Then it ends with `hangup_cause: time_limit`. Under one minute is refused with 402.  ### Idempotency  Send an `Idempotency-Key` header to make retries safe. Same key + same body replays the original response instead of dialing (and billing) a second call. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::VoiceApi.new
create_voice_call_request = Zernio::CreateVoiceCallRequest.new({to: 'to_example'}) # CreateVoiceCallRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | Optional client-generated unique key (e.g. a UUID) that makes retries safe.  - Same key + same body: replays the original response. - Same key + different body: 422. - Key still processing: 409.  A request cut off mid-handler (e.g. by a function timeout) can leave its key in progress, answering 409 until the key expires after 24 hours.  On the Ads create, boost and duplicate endpoints, a same-body retry runs again once the cut-off request started more than 15 minutes ago. 
}

begin
  # Place an outbound phone call
  result = api_instance.create_voice_call(create_voice_call_request, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->create_voice_call: #{e}"
end
```

#### Using the create_voice_call_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateVoiceCall200Response>, Integer, Hash)> create_voice_call_with_http_info(create_voice_call_request, opts)

```ruby
begin
  # Place an outbound phone call
  data, status_code, headers = api_instance.create_voice_call_with_http_info(create_voice_call_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateVoiceCall200Response>
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->create_voice_call_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_voice_call_request** | [**CreateVoiceCallRequest**](CreateVoiceCallRequest.md) |  |  |
| **idempotency_key** | **String** | Optional client-generated unique key (e.g. a UUID) that makes retries safe.  - Same key + same body: replays the original response. - Same key + different body: 422. - Key still processing: 409.  A request cut off mid-handler (e.g. by a function timeout) can leave its key in progress, answering 409 until the key expires after 24 hours.  On the Ads create, boost and duplicate endpoints, a same-body retry runs again once the cut-off request started more than 15 minutes ago.  | [optional] |

### Return type

[**CreateVoiceCall200Response**](CreateVoiceCall200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_voice_web_inbound_session

> <CreateVoiceWebInboundSession200Response> create_voice_web_inbound_session(opts)

Register a browser to receive calls

Mints a login token for the `@telnyx/webrtc` SDK so a browser can receive inbound calls to numbers with `ringInBrowser` on.  With an API key or OAuth token, `phoneNumberId` is required. The token then rings only for that number, so each of your users can take calls for their own number. Only the most recently registered tab of a number rings.  Recording and transcription follow the number's settings. An unanswered or unregistered browser falls back to the number's forward destination, then voicemail.  From a dashboard session without `phoneNumberId`, the token rings for every number of the owner that the member can take calls for. Tokens last about 24 hours; request a new one to register again. Connector tokens get `403`.  Returns `{ enabled: false }` when the number (or, owner-wide, every number) has Calls or `ringInBrowser` off. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::VoiceApi.new
opts = {
  create_voice_web_inbound_session_request: Zernio::CreateVoiceWebInboundSessionRequest.new # CreateVoiceWebInboundSessionRequest | 
}

begin
  # Register a browser to receive calls
  result = api_instance.create_voice_web_inbound_session(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->create_voice_web_inbound_session: #{e}"
end
```

#### Using the create_voice_web_inbound_session_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateVoiceWebInboundSession200Response>, Integer, Hash)> create_voice_web_inbound_session_with_http_info(opts)

```ruby
begin
  # Register a browser to receive calls
  data, status_code, headers = api_instance.create_voice_web_inbound_session_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateVoiceWebInboundSession200Response>
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->create_voice_web_inbound_session_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_voice_web_inbound_session_request** | [**CreateVoiceWebInboundSessionRequest**](CreateVoiceWebInboundSessionRequest.md) |  | [optional] |

### Return type

[**CreateVoiceWebInboundSession200Response**](CreateVoiceWebInboundSession200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_voice_web_session

> <CreateVoiceWebSession200Response> create_voice_web_session

Mint a browser softphone session

Step 1 of the two-step browser softphone handshake. Mints a WebRTC session (token + credential) the browser registers with the `@telnyx/webrtc` SDK.  1. Call this endpoint and register the browser with the returned session. 2. Once registered, call `POST /v1/voice/calls/web/dial` with the returned `credentialId` to place the call.  The split avoids bridging to a browser that has not finished registering. The token lives ~1 hour (it must outlive the whole call, not only the handshake).  The session answers about 5 seconds after its credential is created, so the browser can log in at once. If the SDK still reports a login failure (46001), retry the login with the same token after a short backoff; minting a new session restarts the wait. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::VoiceApi.new

begin
  # Mint a browser softphone session
  result = api_instance.create_voice_web_session
  p result
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->create_voice_web_session: #{e}"
end
```

#### Using the create_voice_web_session_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateVoiceWebSession200Response>, Integer, Hash)> create_voice_web_session_with_http_info

```ruby
begin
  # Mint a browser softphone session
  data, status_code, headers = api_instance.create_voice_web_session_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateVoiceWebSession200Response>
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->create_voice_web_session_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**CreateVoiceWebSession200Response**](CreateVoiceWebSession200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_sip_trunk

> <DeleteSipTrunk200Response> delete_sip_trunk(id)

Delete a SIP trunk

Detaches every number still attached to the trunk (their inbound calls go back to Zernio calling), then tears down the trunk and its carrier-side objects. Its credentials stop working immediately. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::VoiceApi.new
id = 'id_example' # String | 

begin
  # Delete a SIP trunk
  result = api_instance.delete_sip_trunk(id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->delete_sip_trunk: #{e}"
end
```

#### Using the delete_sip_trunk_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DeleteSipTrunk200Response>, Integer, Hash)> delete_sip_trunk_with_http_info(id)

```ruby
begin
  # Delete a SIP trunk
  data, status_code, headers = api_instance.delete_sip_trunk_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DeleteSipTrunk200Response>
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->delete_sip_trunk_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |

### Return type

[**DeleteSipTrunk200Response**](DeleteSipTrunk200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## detach_number_from_sip_trunk

> <DetachNumberFromSipTrunk200Response> detach_number_from_sip_trunk(id)

Detach a number from its SIP trunk

Returns the number's calls to Zernio routing. Idempotent when the number is not attached to any trunk. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::VoiceApi.new
id = 'id_example' # String | 

begin
  # Detach a number from its SIP trunk
  result = api_instance.detach_number_from_sip_trunk(id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->detach_number_from_sip_trunk: #{e}"
end
```

#### Using the detach_number_from_sip_trunk_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DetachNumberFromSipTrunk200Response>, Integer, Hash)> detach_number_from_sip_trunk_with_http_info(id)

```ruby
begin
  # Detach a number from its SIP trunk
  data, status_code, headers = api_instance.detach_number_from_sip_trunk_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DetachNumberFromSipTrunk200Response>
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->detach_number_from_sip_trunk_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |

### Return type

[**DetachNumberFromSipTrunk200Response**](DetachNumberFromSipTrunk200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## dial_voice_web_call

> <DialVoiceWebCall200Response> dial_voice_web_call(dial_voice_web_call_request)

Dial from the browser softphone

Step 2 of the browser softphone handshake: rings the browser registered with the credential from `POST /v1/voice/calls/web` first, and dials the target only once the browser answers.  The callee's pickup then connects immediately, with no ringing after they answer.  - The call is logged as outbound (from = your number, to = target) and recorded per the number's settings. - `ringTimeoutSeconds` applies to the target's phone, not to the browser. - On balance billing the call gets the same time limit as `POST /v1/voice/calls`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::VoiceApi.new
dial_voice_web_call_request = Zernio::DialVoiceWebCallRequest.new({to: 'to_example', credential_id: 'credential_id_example'}) # DialVoiceWebCallRequest | 

begin
  # Dial from the browser softphone
  result = api_instance.dial_voice_web_call(dial_voice_web_call_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->dial_voice_web_call: #{e}"
end
```

#### Using the dial_voice_web_call_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DialVoiceWebCall200Response>, Integer, Hash)> dial_voice_web_call_with_http_info(dial_voice_web_call_request)

```ruby
begin
  # Dial from the browser softphone
  data, status_code, headers = api_instance.dial_voice_web_call_with_http_info(dial_voice_web_call_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DialVoiceWebCall200Response>
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->dial_voice_web_call_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **dial_voice_web_call_request** | [**DialVoiceWebCallRequest**](DialVoiceWebCallRequest.md) |  |  |

### Return type

[**DialVoiceWebCall200Response**](DialVoiceWebCall200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## disable_voice_on_number

> <DisableVoiceOnNumber200Response> disable_voice_on_number(id)

Disable phone calling on a number

Turns off PSTN calling for the number. The stored forward destination and settings are preserved, so re-enabling restores the prior config. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::VoiceApi.new
id = 'id_example' # String | 

begin
  # Disable phone calling on a number
  result = api_instance.disable_voice_on_number(id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->disable_voice_on_number: #{e}"
end
```

#### Using the disable_voice_on_number_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DisableVoiceOnNumber200Response>, Integer, Hash)> disable_voice_on_number_with_http_info(id)

```ruby
begin
  # Disable phone calling on a number
  data, status_code, headers = api_instance.disable_voice_on_number_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DisableVoiceOnNumber200Response>
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->disable_voice_on_number_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |

### Return type

[**DisableVoiceOnNumber200Response**](DisableVoiceOnNumber200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## enable_voice_on_number

> <EnableVoiceOnNumber200Response> enable_voice_on_number(id, opts)

Enable phone calling on a number

Turns on regular phone (PSTN) calling for one of your numbers and configures how inbound calls are handled.  Inbound calls route to `forwardTo`: your own AI voice agent (Vapi/Retell), a phone, or a SIP endpoint. A number can also be voice-enabled with no forward (outbound-only).  Optional extras: voicemail, business-hours windows, an IVR menu, a caller blocklist, recording, and transcription.  ### Updating settings  Idempotent, and doubles as the settings update: only fields present in the body are written.  - Omitting `forwardTo` preserves the current destination. - Sending an empty string clears it. - For `sip:` forwards that require digest authentication, pass `sipAuthUsername` and `sipAuthPassword` as separate fields (never inline in `forwardTo`). `sipAuthPassword` is stored encrypted and never returned; `sipAuthPasswordConfigured` indicates whether one is set. Omitting either preserves it; `null` or `\"\"` clears it. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::VoiceApi.new
id = 'id_example' # String | Phone number record ID (from GET /v1/phone-numbers).
opts = {
  enable_voice_on_number_request: Zernio::EnableVoiceOnNumberRequest.new # EnableVoiceOnNumberRequest | 
}

begin
  # Enable phone calling on a number
  result = api_instance.enable_voice_on_number(id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->enable_voice_on_number: #{e}"
end
```

#### Using the enable_voice_on_number_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EnableVoiceOnNumber200Response>, Integer, Hash)> enable_voice_on_number_with_http_info(id, opts)

```ruby
begin
  # Enable phone calling on a number
  data, status_code, headers = api_instance.enable_voice_on_number_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EnableVoiceOnNumber200Response>
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->enable_voice_on_number_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Phone number record ID (from GET /v1/phone-numbers). |  |
| **enable_voice_on_number_request** | [**EnableVoiceOnNumberRequest**](EnableVoiceOnNumberRequest.md) |  | [optional] |

### Return type

[**EnableVoiceOnNumber200Response**](EnableVoiceOnNumber200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## end_voice_call

> <EndVoiceCall200Response> end_voice_call(id)

Hang up a live call

Hangs up a live call on demand, including an outbound call that is still ringing and has not been answered yet (the callee stops ringing immediately).  ### Supported calls  - PSTN calls. - WhatsApp calls: the `callId` returned by `POST /v1/whatsapp/calls`, or an inbound WhatsApp call id.  A WhatsApp call forwarded to a `wss://` destination also ends automatically when that WebSocket closes.  ### Idempotency and timing  Idempotent: ending a call that already ended (or never connected) returns success with the call's current status.  Final duration/cost are written asynchronously when the hangup event lands, so the call doc may briefly still show its prior status. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::VoiceApi.new
id = 'id_example' # String | 

begin
  # Hang up a live call
  result = api_instance.end_voice_call(id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->end_voice_call: #{e}"
end
```

#### Using the end_voice_call_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EndVoiceCall200Response>, Integer, Hash)> end_voice_call_with_http_info(id)

```ruby
begin
  # Hang up a live call
  data, status_code, headers = api_instance.end_voice_call_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EndVoiceCall200Response>
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->end_voice_call_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |

### Return type

[**EndVoiceCall200Response**](EndVoiceCall200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_sip_trunk

> <GetSipTrunk200Response> get_sip_trunk(id)

Get a SIP trunk

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::VoiceApi.new
id = 'id_example' # String | 

begin
  # Get a SIP trunk
  result = api_instance.get_sip_trunk(id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->get_sip_trunk: #{e}"
end
```

#### Using the get_sip_trunk_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetSipTrunk200Response>, Integer, Hash)> get_sip_trunk_with_http_info(id)

```ruby
begin
  # Get a SIP trunk
  data, status_code, headers = api_instance.get_sip_trunk_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetSipTrunk200Response>
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->get_sip_trunk_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |

### Return type

[**GetSipTrunk200Response**](GetSipTrunk200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_voice_call

> <GetVoiceCall200Response> get_voice_call(id)

Get a phone call

Full call detail, including the transcript segments when transcription was on.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::VoiceApi.new
id = 'id_example' # String | 

begin
  # Get a phone call
  result = api_instance.get_voice_call(id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->get_voice_call: #{e}"
end
```

#### Using the get_voice_call_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetVoiceCall200Response>, Integer, Hash)> get_voice_call_with_http_info(id)

```ruby
begin
  # Get a phone call
  data, status_code, headers = api_instance.get_voice_call_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetVoiceCall200Response>
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->get_voice_call_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |

### Return type

[**GetVoiceCall200Response**](GetVoiceCall200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_voice_call_estimate

> <GetVoiceCallEstimate200Response> get_voice_call_estimate(to, opts)

Estimate call cost

Pre-call cost estimate for an outbound phone call, placed through the Voice API or through a [SIP trunk](/platforms/voice/integrations/elevenlabs).  Rates come from the carrier's live price list. The carrier prices a route by the caller ID, so pass the number you will call from (`from` or `fromNumberId`).  - **Caller-ID rates.** A caller in the destination country gets local rates. EEA callers get cheaper rates to EEA destinations, and some caller prefixes pay a surcharge. `rates.*.origination` names the band used. - **Mobile and landline.** `rates.mobile` and `rates.landline` are quoted separately, with every network the carrier lists. `lineType` says which one `to` is, and `perMinuteUsd` follows it. - **Trunk or Voice API.** Trunk calls bill twice the carrier rate. Voice API calls add a $0.002/min call-control fee before the markup, plus optional forward, recording and transcription legs.  `via` defaults to `trunk` when the caller number is attached to a SIP trunk (or `trunkId` is passed), and to `voice` otherwise. For trunk calls, `trunk` reports whether the trunk's limits would refuse the call.  `trunk.maxDestinationRateUsd` is compared with the carrier's rate for the route, which is half the billed rate. Isle of Man, Jersey and Guernsey numbers on +44 count as their own countries for the whitelist.  The dialed network cannot be known from the number, so the invoice can differ within the `minPerMinuteUsd` to `maxPerMinuteUsd` range. The real cost comes from the settled carrier record after the call.  PSTN calls have no separate Meta bill, so `totalCostUSD` equals `billableCostUSD`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::VoiceApi.new
to = 'to_example' # String | Destination number, E.164 (leading + optional).
opts = {
  from: 'from_example', # String | Caller ID the call would present, E.164. Picks the carrier's caller-ID rates, and prices a trunk call when the number is attached to a SIP trunk. A verified Branded Calling number calling the US adds the per-call surcharge.
  from_number_id: 'from_number_id_example', # String | Id of one of your numbers to use as the caller ID, instead of `from`.
  trunk_id: 'trunk_id_example', # String | SIP trunk the call goes through. Prices it as a trunk call and checks that trunk's limits. Without `from`, a number attached to the trunk is the caller ID.
  via: 'trunk', # String | Force trunk or Voice API pricing. Defaults from the caller number, see above. `trunk` without a caller ID quotes the dearest caller band.
  forward_to: 'forward_to_example', # String | Voice API only. Destination the call bridges to: `tel:+E164`, `sip:...` or `wss://...`. Defaults to the dialing number's configured forward. A `tel:` destination adds a second carrier leg to the quote. Encode the `+` as `%2B`.
  minutes: 56, # Integer | 
  recording: true, # Boolean | Voice API only.
  transcription: true # Boolean | Voice API only.
}

begin
  # Estimate call cost
  result = api_instance.get_voice_call_estimate(to, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->get_voice_call_estimate: #{e}"
end
```

#### Using the get_voice_call_estimate_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetVoiceCallEstimate200Response>, Integer, Hash)> get_voice_call_estimate_with_http_info(to, opts)

```ruby
begin
  # Estimate call cost
  data, status_code, headers = api_instance.get_voice_call_estimate_with_http_info(to, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetVoiceCallEstimate200Response>
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->get_voice_call_estimate_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **to** | **String** | Destination number, E.164 (leading + optional). |  |
| **from** | **String** | Caller ID the call would present, E.164. Picks the carrier&#39;s caller-ID rates, and prices a trunk call when the number is attached to a SIP trunk. A verified Branded Calling number calling the US adds the per-call surcharge. | [optional] |
| **from_number_id** | **String** | Id of one of your numbers to use as the caller ID, instead of &#x60;from&#x60;. | [optional] |
| **trunk_id** | **String** | SIP trunk the call goes through. Prices it as a trunk call and checks that trunk&#39;s limits. Without &#x60;from&#x60;, a number attached to the trunk is the caller ID. | [optional] |
| **via** | **String** | Force trunk or Voice API pricing. Defaults from the caller number, see above. &#x60;trunk&#x60; without a caller ID quotes the dearest caller band. | [optional] |
| **forward_to** | **String** | Voice API only. Destination the call bridges to: &#x60;tel:+E164&#x60;, &#x60;sip:...&#x60; or &#x60;wss://...&#x60;. Defaults to the dialing number&#39;s configured forward. A &#x60;tel:&#x60; destination adds a second carrier leg to the quote. Encode the &#x60;+&#x60; as &#x60;%2B&#x60;. | [optional] |
| **minutes** | **Integer** |  | [optional][default to 1] |
| **recording** | **Boolean** | Voice API only. | [optional] |
| **transcription** | **Boolean** | Voice API only. | [optional] |

### Return type

[**GetVoiceCallEstimate200Response**](GetVoiceCallEstimate200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_voice_call_recording

> <GetWhatsAppCallRecording200Response> get_voice_call_recording(id, opts)

Get a call recording

Resolves a fresh, playable MP3 URL for the call's recording (provider-signed URLs expire ~10 minutes after signing, so this endpoint re-signs on demand). Default responds `302 Found` redirecting to the fresh URL; pass `as=json` to receive `{ url }` instead. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::VoiceApi.new
id = 'id_example' # String | 
opts = {
  as: 'json' # String | `json` returns `{ url }` instead of a 302 redirect.
}

begin
  # Get a call recording
  result = api_instance.get_voice_call_recording(id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->get_voice_call_recording: #{e}"
end
```

#### Using the get_voice_call_recording_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsAppCallRecording200Response>, Integer, Hash)> get_voice_call_recording_with_http_info(id, opts)

```ruby
begin
  # Get a call recording
  data, status_code, headers = api_instance.get_voice_call_recording_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsAppCallRecording200Response>
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->get_voice_call_recording_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **as** | **String** | &#x60;json&#x60; returns &#x60;{ url }&#x60; instead of a 302 redirect. | [optional] |

### Return type

[**GetWhatsAppCallRecording200Response**](GetWhatsAppCallRecording200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_sip_trunks

> <ListSipTrunks200Response> list_sip_trunks

List SIP trunks

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::VoiceApi.new

begin
  # List SIP trunks
  result = api_instance.list_sip_trunks
  p result
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->list_sip_trunks: #{e}"
end
```

#### Using the list_sip_trunks_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListSipTrunks200Response>, Integer, Hash)> list_sip_trunks_with_http_info

```ruby
begin
  # List SIP trunks
  data, status_code, headers = api_instance.list_sip_trunks_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListSipTrunks200Response>
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->list_sip_trunks_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**ListSipTrunks200Response**](ListSipTrunks200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_voice_calls

> <ListVoiceCalls200Response> list_voice_calls(opts)

List phone calls

Your PSTN voice calls (inbound + outbound), newest first. Cursor pagination: pass the returned `nextCursor` as `before` for the next page. For a history that also includes WhatsApp calls, use `GET /v1/calls`.  `profileId` or `externalId` lists one profile's calls: a call belongs to the profile of the account (number) it was placed on.  A profile-scoped API key or member only ever lists its own profiles' calls, with or without a filter (since 1.630.0). Full-access keys and sessions list the whole team's. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::VoiceApi.new
opts = {
  status: 'ringing', # String | 
  direction: 'inbound', # String | 
  number: 'number_example', # String | Exact filter: calls involving this number (typically one of your DIDs). E.164, leading + optional.
  before: Time.parse('2013-10-20T19:20:30+01:00'), # Time | 
  limit: 56, # Integer | 
  profile_id: 'profile_id_example', # String | Only calls of this profile. Mutually exclusive with `externalId`. 404 when the profile is not in your team or outside a scoped key's profiles.
  external_id: 'external_id_example' # String | Same as `profileId`, naming the profile by the `externalId` you set on it. 404 when none of your visible profiles carries it; 400 when two of them do.
}

begin
  # List phone calls
  result = api_instance.list_voice_calls(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->list_voice_calls: #{e}"
end
```

#### Using the list_voice_calls_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListVoiceCalls200Response>, Integer, Hash)> list_voice_calls_with_http_info(opts)

```ruby
begin
  # List phone calls
  data, status_code, headers = api_instance.list_voice_calls_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListVoiceCalls200Response>
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->list_voice_calls_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  | [optional] |
| **direction** | **String** |  | [optional] |
| **number** | **String** | Exact filter: calls involving this number (typically one of your DIDs). E.164, leading + optional. | [optional] |
| **before** | **Time** |  | [optional] |
| **limit** | **Integer** |  | [optional][default to 50] |
| **profile_id** | **String** | Only calls of this profile. Mutually exclusive with &#x60;externalId&#x60;. 404 when the profile is not in your team or outside a scoped key&#39;s profiles. | [optional] |
| **external_id** | **String** | Same as &#x60;profileId&#x60;, naming the profile by the &#x60;externalId&#x60; you set on it. 404 when none of your visible profiles carries it; 400 when two of them do. | [optional] |

### Return type

[**ListVoiceCalls200Response**](ListVoiceCalls200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## rotate_sip_trunk_credentials

> <RotateSipTrunkCredentials200Response> rotate_sip_trunk_credentials(id)

Rotate a SIP trunk's password

Mints a new digest password on the trunk. The old password stops working immediately, so update the destination platform right away. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::VoiceApi.new
id = 'id_example' # String | 

begin
  # Rotate a SIP trunk's password
  result = api_instance.rotate_sip_trunk_credentials(id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->rotate_sip_trunk_credentials: #{e}"
end
```

#### Using the rotate_sip_trunk_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RotateSipTrunkCredentials200Response>, Integer, Hash)> rotate_sip_trunk_credentials_with_http_info(id)

```ruby
begin
  # Rotate a SIP trunk's password
  data, status_code, headers = api_instance.rotate_sip_trunk_credentials_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RotateSipTrunkCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->rotate_sip_trunk_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |

### Return type

[**RotateSipTrunkCredentials200Response**](RotateSipTrunkCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## transfer_voice_call

> <TransferVoiceCall200Response> transfer_voice_call(id, transfer_voice_call_request)

Blind-transfer a live call

Moves the call's current leg to a new destination (a phone number or a SIP endpoint).  This is a BLIND transfer: control of the leg is handed off and the call ends normally when the transferred leg hangs up. The caller ID presented on the transfer leg is your own number unless you pass `callerId: \"caller\"` on an inbound call, which presents the original caller's number. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::VoiceApi.new
id = 'id_example' # String | 
transfer_voice_call_request = Zernio::TransferVoiceCallRequest.new({to: 'to_example'}) # TransferVoiceCallRequest | 

begin
  # Blind-transfer a live call
  result = api_instance.transfer_voice_call(id, transfer_voice_call_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->transfer_voice_call: #{e}"
end
```

#### Using the transfer_voice_call_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<TransferVoiceCall200Response>, Integer, Hash)> transfer_voice_call_with_http_info(id, transfer_voice_call_request)

```ruby
begin
  # Blind-transfer a live call
  data, status_code, headers = api_instance.transfer_voice_call_with_http_info(id, transfer_voice_call_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <TransferVoiceCall200Response>
rescue Zernio::ApiError => e
  puts "Error when calling VoiceApi->transfer_voice_call_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **transfer_voice_call_request** | [**TransferVoiceCallRequest**](TransferVoiceCallRequest.md) |  |  |

### Return type

[**TransferVoiceCall200Response**](TransferVoiceCall200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

