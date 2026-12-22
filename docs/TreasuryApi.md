# Zernio::TreasuryApi

All URIs are relative to *https://zernio.com/api*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**cancel_payout_batch**](TreasuryApi.md#cancel_payout_batch) | **POST** /v1/payout-batches/{batchId}/cancel | Cancel an unpaid payout batch |
| [**cancel_topup**](TreasuryApi.md#cancel_topup) | **POST** /v1/balance/top-ups/{topupId}/cancel | Cancel a top-up |
| [**confirm_payout_batch**](TreasuryApi.md#confirm_payout_batch) | **POST** /v1/payout-batches/{batchId}/confirm | Confirm a payout batch payment |
| [**confirm_topup**](TreasuryApi.md#confirm_topup) | **POST** /v1/balance/top-ups/{topupId}/confirm | Confirm a top-up |
| [**create_hosted_topup**](TreasuryApi.md#create_hosted_topup) | **POST** /v1/balance/top-ups/hosted | Add funds on a hosted payment page |
| [**create_payee_onboarding_link**](TreasuryApi.md#create_payee_onboarding_link) | **POST** /v1/payees/{payeeId}/onboarding-link | Create a payee onboarding link |
| [**create_payment_method_setup_link**](TreasuryApi.md#create_payment_method_setup_link) | **POST** /v1/billing/payment-methods/setup-link | Get a link to add a card |
| [**create_topup**](TreasuryApi.md#create_topup) | **POST** /v1/balance/top-ups | Add funds |
| [**create_transfer**](TreasuryApi.md#create_transfer) | **POST** /v1/transfers | Create a transfer (removed) |
| [**get_auto_recharge**](TreasuryApi.md#get_auto_recharge) | **GET** /v1/balance/auto-recharge | Get auto top-up settings |
| [**get_balance**](TreasuryApi.md#get_balance) | **GET** /v1/balance | Get balance |
| [**get_payment_method_setup_link**](TreasuryApi.md#get_payment_method_setup_link) | **GET** /v1/billing/payment-methods/setup-link/{sessionId} | Get where a card link stands |
| [**get_payout_batch**](TreasuryApi.md#get_payout_batch) | **GET** /v1/payout-batches/{batchId} | Get a payout batch |
| [**get_topup_invoice**](TreasuryApi.md#get_topup_invoice) | **GET** /v1/balance/top-ups/{topupId}/invoice | Get a top-up invoice |
| [**get_topup_receipt**](TreasuryApi.md#get_topup_receipt) | **GET** /v1/balance/top-ups/{topupId}/receipt | Get a top-up receipt |
| [**get_topup_statement**](TreasuryApi.md#get_topup_statement) | **GET** /v1/balance/top-ups/{topupId}/statement | Get a top-up invoice (alias) |
| [**get_transfer**](TreasuryApi.md#get_transfer) | **GET** /v1/transfers/{transferId} | Get a transfer |
| [**list_payees**](TreasuryApi.md#list_payees) | **GET** /v1/payees | List payees |
| [**list_payment_methods**](TreasuryApi.md#list_payment_methods) | **GET** /v1/billing/payment-methods | List saved cards |
| [**list_topups**](TreasuryApi.md#list_topups) | **GET** /v1/balance/top-ups | List top-ups |
| [**list_transfers**](TreasuryApi.md#list_transfers) | **GET** /v1/transfers | List transfers |
| [**preview_topup**](TreasuryApi.md#preview_topup) | **POST** /v1/balance/top-ups/preview | Preview a top-up&#39;s tax |
| [**update_auto_recharge**](TreasuryApi.md#update_auto_recharge) | **PATCH** /v1/balance/auto-recharge | Update auto top-up settings |


## cancel_payout_batch

> <GetPayoutBatch200Response> cancel_payout_batch(batch_id)

Cancel an unpaid payout batch

Ends the payment of a batch that is still `awaiting_payment` (3D Secure left unfinished) and makes every amount payable again right away.  - When Stripe reports the charge already made, the batch is paid out instead. - A batch that was already paid is returned unchanged.  Needs an owner, admin or billing admin, signed in or through a full-access key they created. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new
batch_id = 'batch_id_example' # String | Payout batch ID.

begin
  # Cancel an unpaid payout batch
  result = api_instance.cancel_payout_batch(batch_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->cancel_payout_batch: #{e}"
end
```

#### Using the cancel_payout_batch_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetPayoutBatch200Response>, Integer, Hash)> cancel_payout_batch_with_http_info(batch_id)

```ruby
begin
  # Cancel an unpaid payout batch
  data, status_code, headers = api_instance.cancel_payout_batch_with_http_info(batch_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetPayoutBatch200Response>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->cancel_payout_batch_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **batch_id** | **String** | Payout batch ID. |  |

### Return type

[**GetPayoutBatch200Response**](GetPayoutBatch200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## cancel_topup

> <TreasuryTopup> cancel_topup(topup_id)

Cancel a top-up

Ends the payment of a pending top-up (3D Secure left unfinished), so it stops counting toward `pendingTopupCents`, and returns it as `expired`.  - When Stripe reports it already paid, the top-up is credited and comes back `succeeded`. - A top-up that is no longer pending comes back unchanged. - A creator payout payment (`purpose: payout_batch`) answers 409; cancel it from its campaign.  Needs an owner, admin or billing admin, signed in or through a full-access key they created. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new
topup_id = 'topup_id_example' # String | 

begin
  # Cancel a top-up
  result = api_instance.cancel_topup(topup_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->cancel_topup: #{e}"
end
```

#### Using the cancel_topup_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<TreasuryTopup>, Integer, Hash)> cancel_topup_with_http_info(topup_id)

```ruby
begin
  # Cancel a top-up
  data, status_code, headers = api_instance.cancel_topup_with_http_info(topup_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <TreasuryTopup>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->cancel_topup_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **topup_id** | **String** |  |  |

### Return type

[**TreasuryTopup**](TreasuryTopup.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## confirm_payout_batch

> <GetPayoutBatch200Response> confirm_payout_batch(batch_id)

Confirm a payout batch payment

Call after 3D Secure. Reads the batch's payment from Stripe, then:  - charge succeeded: pays the creators (`paying`, then `paid`). - bank refused: ends the batch (`failed`) and makes every amount payable again. - still settling: leaves it `awaiting_payment`.  Safe to repeat. Needs an owner, admin or billing admin, signed in or through a full-access key they created. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new
batch_id = 'batch_id_example' # String | Payout batch ID.

begin
  # Confirm a payout batch payment
  result = api_instance.confirm_payout_batch(batch_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->confirm_payout_batch: #{e}"
end
```

#### Using the confirm_payout_batch_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetPayoutBatch200Response>, Integer, Hash)> confirm_payout_batch_with_http_info(batch_id)

```ruby
begin
  # Confirm a payout batch payment
  data, status_code, headers = api_instance.confirm_payout_batch_with_http_info(batch_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetPayoutBatch200Response>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->confirm_payout_batch_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **batch_id** | **String** | Payout batch ID. |  |

### Return type

[**GetPayoutBatch200Response**](GetPayoutBatch200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## confirm_topup

> <TreasuryTopup> confirm_topup(topup_id)

Confirm a top-up

Call after 3D Secure. Reads the payment from Stripe, then:  - `succeeded`: paid, the top-up is credited. - `failed`: the bank refused it. - `pending`: Stripe is still settling the charge.  Safe to repeat. Needs an owner, admin or billing admin, signed in or through a full-access key they created. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new
topup_id = 'topup_id_example' # String | 

begin
  # Confirm a top-up
  result = api_instance.confirm_topup(topup_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->confirm_topup: #{e}"
end
```

#### Using the confirm_topup_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<TreasuryTopup>, Integer, Hash)> confirm_topup_with_http_info(topup_id)

```ruby
begin
  # Confirm a top-up
  data, status_code, headers = api_instance.confirm_topup_with_http_info(topup_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <TreasuryTopup>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->confirm_topup_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **topup_id** | **String** |  |  |

### Return type

[**TreasuryTopup**](TreasuryTopup.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## create_hosted_topup

> <CreateHostedTopup200Response> create_hosted_topup(create_hosted_topup_request)

Add funds on a hosted payment page

Opens a Stripe hosted invoice page for a top-up of your balance (which also funds ad accounts by Zernio), for a workspace with no saved card or when the bank asks for 3D Secure. A person pays on `pageUrl`. Charges nothing itself.  Use one `fundingKey` per payment attempt. Keep the same key and body to resume the original checkout. With funding protection off, a new attempt ends the billing owner's other open Stripe checkout. When enabled, protection keeps the original checkout open and rejects competing attempts.  Resend the same body with the same key to read where it stands, until `status` is `credited`. Get `expectedTotalCents` from `POST /v1/balance/top-ups/preview` first: tax is added on top of `amountCents`, as with `POST /v1/balance/top-ups`.  - `status: processing` or `requires_action`: not paid yet. Send the person to `pageUrl`. - `status: paid`: paid, being credited. - `status: credited`: `amountCents` is in your balance. `pageUrl` is null.  ### Errors  - 400 `billing_address_required`: the total is over EUR 400 (at the day's ECB rate) and the billing details hold no name and street address. Set `name` and `address` with `PATCH /v1/billing/details` (or in Billing > Billing details), then retry. - 402: the page ended unpaid. Start again with a new `fundingKey`. - 409 `funding_attempt_superseded` (only when funding protection is enabled). Another payment takes precedence or funding is paused. No new page was opened. Resume the original payment with its original key. Check your balance before starting another payment with a fresh key.  - 409 `funding_total_changed`: the total is no longer `expectedTotalCents` (`details.totalCents` has the new one). Nothing was charged and the key is used up: preview again and start with a new `fundingKey`.  - 409 `balance_billing_required`: the workspace is not on the prepaid balance.  - 409: the customer has a Stripe credit balance, which a hosted invoice would use up. - 422 `idempotency_conflict`: the `fundingKey` was used with a different amount.  Only the billing owner: a full-access key of someone who manages billing, or a signed-in session. Anyone else gets 403. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new
create_hosted_topup_request = Zernio::CreateHostedTopupRequest.new({funding_key: 'funding_key_example', amount_cents: 37, expected_total_cents: 37}) # CreateHostedTopupRequest | 

begin
  # Add funds on a hosted payment page
  result = api_instance.create_hosted_topup(create_hosted_topup_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->create_hosted_topup: #{e}"
end
```

#### Using the create_hosted_topup_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateHostedTopup200Response>, Integer, Hash)> create_hosted_topup_with_http_info(create_hosted_topup_request)

```ruby
begin
  # Add funds on a hosted payment page
  data, status_code, headers = api_instance.create_hosted_topup_with_http_info(create_hosted_topup_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateHostedTopup200Response>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->create_hosted_topup_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_hosted_topup_request** | [**CreateHostedTopupRequest**](CreateHostedTopupRequest.md) |  |  |

### Return type

[**CreateHostedTopup200Response**](CreateHostedTopup200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_payee_onboarding_link

> <CreatePayeeOnboardingLink200Response> create_payee_onboarding_link(payee_id)

Create a payee onboarding link

Returns a Stripe-hosted link where the payee completes identity and bank details so they can receive payouts.  Only for a payee that has not submitted their details yet: after that, only the payee changes them, from their own payouts page.  Needs an owner, admin or billing admin, signed in or through a full-access key they created. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new
payee_id = 'payee_id_example' # String | 

begin
  # Create a payee onboarding link
  result = api_instance.create_payee_onboarding_link(payee_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->create_payee_onboarding_link: #{e}"
end
```

#### Using the create_payee_onboarding_link_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreatePayeeOnboardingLink200Response>, Integer, Hash)> create_payee_onboarding_link_with_http_info(payee_id)

```ruby
begin
  # Create a payee onboarding link
  data, status_code, headers = api_instance.create_payee_onboarding_link_with_http_info(payee_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreatePayeeOnboardingLink200Response>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->create_payee_onboarding_link_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **payee_id** | **String** |  |  |

### Return type

[**CreatePayeeOnboardingLink200Response**](CreatePayeeOnboardingLink200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## create_payment_method_setup_link

> <CreatePaymentMethodSetupLink201Response> create_payment_method_setup_link(opts)

Get a link to add a card

Opens a Stripe-hosted page where a person saves a card on the billing owner's account. Charges nothing. Hand `url` to the person: an agent or script must never fill in a card form itself, and Stripe may ask a person on that page to prove they are human.  - The link is valid until `expiresAt` (about 30 minutes). - After saving, Stripe sends the person to `successUrl` (or the Billing page of the dashboard by default), and to `cancelUrl` (or the Billing page) if they cancel. They need not sign in there. - Zernio saves the card within seconds of the save, whether or not the person comes back. - The card becomes the default unless `makeDefault` is false. A card that pays a bill already owed always becomes the default.  Read where the link stands with `GET /v1/billing/payment-methods/setup-link/{sessionId}`, then see the card in `GET /v1/billing/payment-methods`.  A workspace paid from its payer's own wallet saves the card on that wallet, next to the payer's other cards, and leaves the wallet's default card as it is.  An account that owes the $10 card check (`verification.required` in the link's status) still has to pay it from the Billing page of the dashboard: saving the card through the link does not charge it.  ### Errors  - 400 `too_many_payment_methods`: the account already holds 3 saved cards. Remove one in Billing first. - 400 `billing_setup_incomplete`: the account has no Stripe customer yet. - 409 `plan_managed_manually`: the plan is managed by the Zernio team. - 429 `payment_attempts_limited`: five card payments were declined in 24 hours. No link opens until `Retry-After` runs out.  Only someone who manages billing with access to every profile: the owner or a billing manager, signed in or through a full-access key they created. A workspace admin who does not manage billing, a profile-scoped key, a connect token, a member and a viewer get 403. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new
opts = {
  create_payment_method_setup_link_request: Zernio::CreatePaymentMethodSetupLinkRequest.new # CreatePaymentMethodSetupLinkRequest | 
}

begin
  # Get a link to add a card
  result = api_instance.create_payment_method_setup_link(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->create_payment_method_setup_link: #{e}"
end
```

#### Using the create_payment_method_setup_link_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreatePaymentMethodSetupLink201Response>, Integer, Hash)> create_payment_method_setup_link_with_http_info(opts)

```ruby
begin
  # Get a link to add a card
  data, status_code, headers = api_instance.create_payment_method_setup_link_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreatePaymentMethodSetupLink201Response>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->create_payment_method_setup_link_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_payment_method_setup_link_request** | [**CreatePaymentMethodSetupLinkRequest**](CreatePaymentMethodSetupLinkRequest.md) |  | [optional] |

### Return type

[**CreatePaymentMethodSetupLink201Response**](CreatePaymentMethodSetupLink201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_topup

> <CreateTopup201Response> create_topup(create_topup_request, opts)

Add funds

Charges the billing owner's saved card (the default one, or `paymentMethodId`) `amountCents` plus tax, while the payer is present, and credits your balance `amountCents`. There is no card fee.  Tax is added on top of the amount (`taxCents`, `totalCents`): VAT at 21% in Spain, at the customer's country rate for EU consumers; an EU business whose VAT id VIES confirms is reverse charged (no VAT, `reverseCharge: true`); outside the EU there is none.  The invoice also states the VAT in euros at the ECB rate of its date. Usage paid from the balance carries no further VAT. Get the figures before paying with `POST /v1/balance/top-ups/preview`.  Each top-up has an invoice, with VAT where it applies (`GET /v1/balance/top-ups/{topupId}/invoice`), and a card receipt (`GET /v1/balance/top-ups/{topupId}/receipt`).  - `status: succeeded`: the card was charged. `amountCents` is credited to `availableCents` within seconds. Transfers to payees can use it from 7 days after the charge. - `status: requires_action`: the bank asked for 3D Secure. Complete it with Stripe.js `handleNextAction({ clientSecret })`, then call `POST /v1/balance/top-ups/{topupId}/confirm`. One left unconfirmed is cancelled after 30 minutes.  ### Errors  - 402 `payment_required`: no saved card. Hand a person the link from `POST /v1/billing/payment-methods/setup-link` to add one, then retry. - 402 `card_declined`: the bank's reason. - 400: `method: bank_transfer` (bank transfers are not available yet). - 400 `invalid_billing_address`: the billing address gives no tax location. Correct it with `PATCH /v1/billing/details` (or in Billing), then retry. - 400 `billing_address_required`: the total with tax is over EUR 400 (at the day's ECB rate), and such an invoice must name the buyer and their street address, which the billing details lack. Set `name` and `address` with `PATCH /v1/billing/details`, then retry. Nothing is charged. - 429 `payment_attempts_limited`: five card payments were declined in 24 hours. Nothing reaches the bank until `Retry-After` runs out.  Needs an owner, admin or billing admin, signed in or through a full-access key they created. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new
create_topup_request = Zernio::CreateTopupRequest.new({amount_cents: 37, method: 'card'}) # CreateTopupRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | Optional client-generated unique key (e.g. a UUID) that makes retries safe.  - Same key + same body: replays the original response. - Same key + different body: 422. - Key still processing: 409.  A request cut off mid-handler (e.g. by a function timeout) can leave its key in progress, answering 409 until the key expires after 24 hours.  On the Ads create, boost and duplicate endpoints, a same-body retry runs again once the cut-off request started more than 15 minutes ago. 
}

begin
  # Add funds
  result = api_instance.create_topup(create_topup_request, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->create_topup: #{e}"
end
```

#### Using the create_topup_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateTopup201Response>, Integer, Hash)> create_topup_with_http_info(create_topup_request, opts)

```ruby
begin
  # Add funds
  data, status_code, headers = api_instance.create_topup_with_http_info(create_topup_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateTopup201Response>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->create_topup_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_topup_request** | [**CreateTopupRequest**](CreateTopupRequest.md) |  |  |
| **idempotency_key** | **String** | Optional client-generated unique key (e.g. a UUID) that makes retries safe.  - Same key + same body: replays the original response. - Same key + different body: 422. - Key still processing: 409.  A request cut off mid-handler (e.g. by a function timeout) can leave its key in progress, answering 409 until the key expires after 24 hours.  On the Ads create, boost and duplicate endpoints, a same-body retry runs again once the cut-off request started more than 15 minutes ago.  | [optional] |

### Return type

[**CreateTopup201Response**](CreateTopup201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_transfer

> create_transfer(create_transfer_request, opts)

Create a transfer (removed)

Removed on 2026-11-06: the balance no longer pays creators. Every call answers 410.  Pay creators with one card payment per payout batch: `POST /v1/creator-campaigns/{campaignId}/payout-batches`. `GET /v1/transfers` still lists the transfers payout batches made. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new
create_transfer_request = Zernio::CreateTransferRequest.new({payee_id: 'payee_id_example', amount_cents: 37}) # CreateTransferRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | Optional client-generated unique key (e.g. a UUID) that makes retries safe.  - Same key + same body: replays the original response. - Same key + different body: 422. - Key still processing: 409.  A request cut off mid-handler (e.g. by a function timeout) can leave its key in progress, answering 409 until the key expires after 24 hours.  On the Ads create, boost and duplicate endpoints, a same-body retry runs again once the cut-off request started more than 15 minutes ago. 
}

begin
  # Create a transfer (removed)
  api_instance.create_transfer(create_transfer_request, opts)
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->create_transfer: #{e}"
end
```

#### Using the create_transfer_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> create_transfer_with_http_info(create_transfer_request, opts)

```ruby
begin
  # Create a transfer (removed)
  data, status_code, headers = api_instance.create_transfer_with_http_info(create_transfer_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->create_transfer_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_transfer_request** | [**CreateTransferRequest**](CreateTransferRequest.md) |  |  |
| **idempotency_key** | **String** | Optional client-generated unique key (e.g. a UUID) that makes retries safe.  - Same key + same body: replays the original response. - Same key + different body: 422. - Key still processing: 409.  A request cut off mid-handler (e.g. by a function timeout) can leave its key in progress, answering 409 until the key expires after 24 hours.  On the Ads create, boost and duplicate endpoints, a same-body retry runs again once the cut-off request started more than 15 minutes ago.  | [optional] |

### Return type

nil (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## get_auto_recharge

> <AutoRecharge> get_auto_recharge

Get auto top-up settings

Your balance's auto top-up rule: when your balance drops below `belowCents`, we bring it back to `toCents` from the billing owner's saved card, tax added on top as for any top-up.  One charge is never more than `toCents` plus tax, unless the balance is below $0 (a purchase, usage past $0) or a monthly renewal is due, which the same charge also covers.  Account credit you held when you moved to the balance pays an auto top-up first, without a card charge or invoice (see `recentCreditRecharges` on `GET /v1/balance`). The card is charged only once that credit is used up, and only while the balance is still below `belowCents`.  The first read gives the default rule, sized from your last 30 days of pay-per-use: below about a week of spend (at least $5), back up by about two more weeks (at least $20).  Auto top-up turned on in the dashboard while adding funds starts from that payment instead: back to the amount paid (at most $20), below a quarter of it in whole dollars (at least $1).  - 409 `balance_billing_required`: the account is not on the prepaid balance, nor moved onto it at a date still ahead. An account moved onto it can read and change its rule before that date; nothing is charged until it.  A profile-scoped key answers 403. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new

begin
  # Get auto top-up settings
  result = api_instance.get_auto_recharge
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->get_auto_recharge: #{e}"
end
```

#### Using the get_auto_recharge_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AutoRecharge>, Integer, Hash)> get_auto_recharge_with_http_info

```ruby
begin
  # Get auto top-up settings
  data, status_code, headers = api_instance.get_auto_recharge_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AutoRecharge>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->get_auto_recharge_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**AutoRecharge**](AutoRecharge.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_balance

> <GetBalance200Response> get_balance

Get balance

Returns your team's balance:  - the balance pay-per-use draws on - funds added but still waiting for payment - your latest payments into the balance and payout batch payments  Funds added by card are in `availableCents` as soon as they are paid. The balance never pays creators: payouts are charged to your card per payout batch.  A card dispute or refund is debited from the available balance and can make it negative. New payout batches are refused until it is positive again.  A profile-scoped key answers 403, since the balance belongs to the whole team. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new

begin
  # Get balance
  result = api_instance.get_balance
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->get_balance: #{e}"
end
```

#### Using the get_balance_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetBalance200Response>, Integer, Hash)> get_balance_with_http_info

```ruby
begin
  # Get balance
  data, status_code, headers = api_instance.get_balance_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetBalance200Response>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->get_balance_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**GetBalance200Response**](GetBalance200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_payment_method_setup_link

> <GetPaymentMethodSetupLink200Response> get_payment_method_setup_link(session_id)

Get where a card link stands

Where a link from `POST /v1/billing/payment-methods/setup-link` stands.  - `status: open`: no card saved yet. The person can still use `url` until `expiresAt`. - `status: complete`: the card is saved (`paymentMethodId`). It shows in `GET /v1/billing/payment-methods` within seconds. - `status: expired`: the link ended with no card. Get a new one.  `verification.required` true: the account owes the $10 card check, which is paid from the Billing page of the dashboard.  Same callers as `POST /v1/billing/payment-methods/setup-link`. A session of another account answers 404. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new
session_id = 'session_id_example' # String | The `sessionId` the link was created with.

begin
  # Get where a card link stands
  result = api_instance.get_payment_method_setup_link(session_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->get_payment_method_setup_link: #{e}"
end
```

#### Using the get_payment_method_setup_link_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetPaymentMethodSetupLink200Response>, Integer, Hash)> get_payment_method_setup_link_with_http_info(session_id)

```ruby
begin
  # Get where a card link stands
  data, status_code, headers = api_instance.get_payment_method_setup_link_with_http_info(session_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetPaymentMethodSetupLink200Response>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->get_payment_method_setup_link_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **session_id** | **String** | The &#x60;sessionId&#x60; the link was created with. |  |

### Return type

[**GetPaymentMethodSetupLink200Response**](GetPaymentMethodSetupLink200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_payout_batch

> <GetPayoutBatch200Response> get_payout_batch(batch_id)

Get a payout batch

One payout batch with its status and each creator's item. Poll it after the card payment to see when every creator is paid.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new
batch_id = 'batch_id_example' # String | Payout batch ID.

begin
  # Get a payout batch
  result = api_instance.get_payout_batch(batch_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->get_payout_batch: #{e}"
end
```

#### Using the get_payout_batch_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetPayoutBatch200Response>, Integer, Hash)> get_payout_batch_with_http_info(batch_id)

```ruby
begin
  # Get a payout batch
  data, status_code, headers = api_instance.get_payout_batch_with_http_info(batch_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetPayoutBatch200Response>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->get_payout_batch_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **batch_id** | **String** | Payout batch ID. |  |

### Return type

[**GetPayoutBatch200Response**](GetPayoutBatch200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_topup_invoice

> <GetTopupInvoice200Response> get_topup_invoice(topup_id)

Get a top-up invoice

The invoice for funds added to the balance, once paid: the PDF of the Stripe invoice it was paid through.  It shows the amount added to your balance and the tax charged on top: VAT where it applies, or a reverse charge note for an EU business with a valid VAT id. Usage paid from the balance carries no further VAT.  - `format: pdf` is the invoice PDF; `format: page` is its Stripe-hosted page when the PDF is not ready. - 404 before the top-up is paid, and for a payment with no invoice (top-ups before 2026-11-05, creator payout payments). Its card receipt is at getTopupReceipt.  The link is short-lived, so fetch it when you need it. A profile-scoped key answers 403. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new
topup_id = 'topup_id_example' # String | 

begin
  # Get a top-up invoice
  result = api_instance.get_topup_invoice(topup_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->get_topup_invoice: #{e}"
end
```

#### Using the get_topup_invoice_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetTopupInvoice200Response>, Integer, Hash)> get_topup_invoice_with_http_info(topup_id)

```ruby
begin
  # Get a top-up invoice
  data, status_code, headers = api_instance.get_topup_invoice_with_http_info(topup_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetTopupInvoice200Response>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->get_topup_invoice_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **topup_id** | **String** |  |  |

### Return type

[**GetTopupInvoice200Response**](GetTopupInvoice200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_topup_receipt

> File get_topup_receipt(topup_id, opts)

Get a top-up receipt

The receipt for a paid top-up or creator payout payment (`purpose: payout_batch`). `url` is the payment's invoice PDF when it has one (`format: pdf`), else Stripe's card receipt page (`format: page`); `invoiceUrl` and `receiptUrl` give each on its own.  The invoice alone is at getTopupInvoice. The link is short-lived, so fetch it when you need it. A profile-scoped key answers 403.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new
topup_id = 'topup_id_example' # String | 
opts = {
  download: true # Boolean | true answers the card receipt itself as a PDF file (application/pdf, as an attachment) instead of the JSON links.
}

begin
  # Get a top-up receipt
  result = api_instance.get_topup_receipt(topup_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->get_topup_receipt: #{e}"
end
```

#### Using the get_topup_receipt_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(File, Integer, Hash)> get_topup_receipt_with_http_info(topup_id, opts)

```ruby
begin
  # Get a top-up receipt
  data, status_code, headers = api_instance.get_topup_receipt_with_http_info(topup_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => File
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->get_topup_receipt_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **topup_id** | **String** |  |  |
| **download** | **Boolean** | true answers the card receipt itself as a PDF file (application/pdf, as an attachment) instead of the JSON links. | [optional] |

### Return type

**File**

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/pdf, application/json


## get_topup_statement

> <GetTopupInvoice200Response> get_topup_statement(topup_id)

Get a top-up invoice (alias)

Alias of getTopupInvoice, kept for clients written against its first name.  The invoice for funds added to the balance, once paid: the PDF of the Stripe invoice it was paid through.  It shows the amount added to your balance and the tax charged on top: VAT where it applies, or a reverse charge note for an EU business with a valid VAT id. Usage paid from the balance carries no further VAT.  - `format: pdf` is the invoice PDF; `format: page` is its Stripe-hosted page when the PDF is not ready. - 404 before the top-up is paid, and for a payment with no invoice (top-ups before 2026-11-05, creator payout payments). Its card receipt is at getTopupReceipt.  The link is short-lived, so fetch it when you need it. A profile-scoped key answers 403. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new
topup_id = 'topup_id_example' # String | 

begin
  # Get a top-up invoice (alias)
  result = api_instance.get_topup_statement(topup_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->get_topup_statement: #{e}"
end
```

#### Using the get_topup_statement_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetTopupInvoice200Response>, Integer, Hash)> get_topup_statement_with_http_info(topup_id)

```ruby
begin
  # Get a top-up invoice (alias)
  data, status_code, headers = api_instance.get_topup_statement_with_http_info(topup_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetTopupInvoice200Response>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->get_topup_statement_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **topup_id** | **String** |  |  |

### Return type

[**GetTopupInvoice200Response**](GetTopupInvoice200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_transfer

> <TreasuryTransfer> get_transfer(transfer_id)

Get a transfer

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new
transfer_id = 'transfer_id_example' # String | 

begin
  # Get a transfer
  result = api_instance.get_transfer(transfer_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->get_transfer: #{e}"
end
```

#### Using the get_transfer_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<TreasuryTransfer>, Integer, Hash)> get_transfer_with_http_info(transfer_id)

```ruby
begin
  # Get a transfer
  data, status_code, headers = api_instance.get_transfer_with_http_info(transfer_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <TreasuryTransfer>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->get_transfer_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **transfer_id** | **String** |  |  |

### Return type

[**TreasuryTransfer**](TreasuryTransfer.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_payees

> <ListPayees200Response> list_payees

List payees

Payees you can transfer to. A payee can receive transfers once `payoutsEnabled` is true. A profile-scoped key answers 403.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new

begin
  # List payees
  result = api_instance.list_payees
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->list_payees: #{e}"
end
```

#### Using the list_payees_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListPayees200Response>, Integer, Hash)> list_payees_with_http_info

```ruby
begin
  # List payees
  data, status_code, headers = api_instance.list_payees_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListPayees200Response>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->list_payees_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**ListPayees200Response**](ListPayees200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_payment_methods

> <ListPaymentMethods200Response> list_payment_methods

List saved cards

The billing owner's saved cards (and Stripe Link wallets), the default first: the cards top-ups, auto top-ups and bills are charged to. The same list as the dashboard's Billing page.  A workspace paid from its payer's own wallet lists the one card that pays it, with `payerWallet: true`. A plan managed by the Zernio team lists none.  To add a card, get a link for a person with `POST /v1/billing/payment-methods/setup-link`.  Needs an owner, admin or billing admin, signed in or through a full-access key they created. A profile-scoped key, a member or a viewer gets 403. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new

begin
  # List saved cards
  result = api_instance.list_payment_methods
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->list_payment_methods: #{e}"
end
```

#### Using the list_payment_methods_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListPaymentMethods200Response>, Integer, Hash)> list_payment_methods_with_http_info

```ruby
begin
  # List saved cards
  data, status_code, headers = api_instance.list_payment_methods_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListPaymentMethods200Response>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->list_payment_methods_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**ListPaymentMethods200Response**](ListPaymentMethods200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_topups

> <ListTopups200Response> list_topups(opts)

List top-ups

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new
opts = {
  limit: 56, # Integer | 
  skip: 56 # Integer | 
}

begin
  # List top-ups
  result = api_instance.list_topups(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->list_topups: #{e}"
end
```

#### Using the list_topups_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListTopups200Response>, Integer, Hash)> list_topups_with_http_info(opts)

```ruby
begin
  # List top-ups
  data, status_code, headers = api_instance.list_topups_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListTopups200Response>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->list_topups_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** |  | [optional][default to 50] |
| **skip** | **Integer** |  | [optional][default to 0] |

### Return type

[**ListTopups200Response**](ListTopups200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_transfers

> <ListTransfers200Response> list_transfers(opts)

List transfers

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new
opts = {
  limit: 56, # Integer | 
  skip: 56 # Integer | 
}

begin
  # List transfers
  result = api_instance.list_transfers(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->list_transfers: #{e}"
end
```

#### Using the list_transfers_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListTransfers200Response>, Integer, Hash)> list_transfers_with_http_info(opts)

```ruby
begin
  # List transfers
  data, status_code, headers = api_instance.list_transfers_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListTransfers200Response>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->list_transfers_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** |  | [optional][default to 50] |
| **skip** | **Integer** |  | [optional][default to 0] |

### Return type

[**ListTransfers200Response**](ListTransfers200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## preview_topup

> <PreviewTopup200Response> preview_topup(preview_topup_request)

Preview a top-up's tax

The tax a top-up of `amountCents` will carry and the total the card is charged, calculated by Stripe Tax from the billing owner's billing address and tax ids, as the top-up's invoice will be. Charges nothing.  - 400 `invalid_billing_address`: the billing address gives no tax location, so a top-up would be refused too. Correct it with `PATCH /v1/billing/details`.  Needs a full-access key or a signed-in session; a profile-scoped key answers 403. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new
preview_topup_request = Zernio::PreviewTopupRequest.new({amount_cents: 37}) # PreviewTopupRequest | 

begin
  # Preview a top-up's tax
  result = api_instance.preview_topup(preview_topup_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->preview_topup: #{e}"
end
```

#### Using the preview_topup_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PreviewTopup200Response>, Integer, Hash)> preview_topup_with_http_info(preview_topup_request)

```ruby
begin
  # Preview a top-up's tax
  data, status_code, headers = api_instance.preview_topup_with_http_info(preview_topup_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PreviewTopup200Response>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->preview_topup_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **preview_topup_request** | [**PreviewTopupRequest**](PreviewTopupRequest.md) |  |  |

### Return type

[**PreviewTopup200Response**](PreviewTopup200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_auto_recharge

> <AutoRecharge> update_auto_recharge(update_auto_recharge_request)

Update auto top-up settings

Changes the auto top-up rule. Omitted fields keep their value.  Soft declines (insufficient funds, velocity limits, `do_not_honor`, generic declines, transient issuer errors) retry with escalating backoff after 1 hour, 6 hours, and 24 hours (`retryCount` incremented, `nextRetryAt` set).  The first failure emails a warning and every failed attempt emits `balance.auto_recharge.failed` (`disabled: false` while retries remain) so you can act before shutoff. Hard declines (fraud, lost or stolen, expired, Radar blocks), 3D Secure challenges, and missing cards are not retried off-session.  A failure that is not the card's (an outage) is tried again an hour later and never counts toward `retryCount`.  When the last try fails (or on a non-retryable failure), auto top-up switches off (`disabledReason: payment_failed`) until the card is updated, emits `balance.auto_recharge.failed` with `disabled: true`, and emails the billing owner. Adding funds yourself resets an active retry streak.  A bank asking for 3D Secure counts as a decline that is not retried: the charge happens while you are away, so the email asks you to update the card in Billing.  A pay-per-use request that finds the balance at $0 runs the auto top-up first (with the rule on, a saved card, no retry pending and `awaitsFirstPayment` false) and goes through when the charge lands, so a new balance at $0 is charged on first use.  When this month's auto top-ups plus the next one would pass `monthlyLimitCents`, the card is not charged and you get one email that month. At $0, pay-per-use then answers 402 `usage_limit_reached`.  - 400: a field is out of range, `toCents` is not at least $4 above `belowCents`, or, while auto top-up is on, `monthlyLimitCents` is lower than the back-to amount `toCents` (one top-up from $0 would pass it, so it could never charge). Omitted fields are checked with their stored values. - 409 `balance_billing_required`: the account is not on the prepaid balance, nor moved onto it at a date still ahead. An account moved onto it can read and change its rule before that date; nothing is charged until it. - 409 `payment_method_required`: the change turns auto top-up on, or changes its amounts while on, and there is no saved card.  A change that turns auto top-up on (or back on), or changes its amounts while on, is recorded as the billing owner's consent: the card it charges and the auto top-up line, `consentWording` as your app showed it, or our own line for those amounts when you send none.  Needs an owner, admin or billing admin, signed in or through a full-access key they created. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::TreasuryApi.new
update_auto_recharge_request = Zernio::UpdateAutoRechargeRequest.new # UpdateAutoRechargeRequest | 

begin
  # Update auto top-up settings
  result = api_instance.update_auto_recharge(update_auto_recharge_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->update_auto_recharge: #{e}"
end
```

#### Using the update_auto_recharge_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AutoRecharge>, Integer, Hash)> update_auto_recharge_with_http_info(update_auto_recharge_request)

```ruby
begin
  # Update auto top-up settings
  data, status_code, headers = api_instance.update_auto_recharge_with_http_info(update_auto_recharge_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AutoRecharge>
rescue Zernio::ApiError => e
  puts "Error when calling TreasuryApi->update_auto_recharge_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **update_auto_recharge_request** | [**UpdateAutoRechargeRequest**](UpdateAutoRechargeRequest.md) |  |  |

### Return type

[**AutoRecharge**](AutoRecharge.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

