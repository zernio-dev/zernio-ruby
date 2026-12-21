# Zernio::OpenedManagedAdAccountAccount

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The ad account by Zernio&#39;s id (&#x60;managedAdAccountId&#x60;). |  |
| **enrollment_id** | **String** | The business (application) the account was opened for. | [optional] |
| **account_id** | **String** | The ads account id to use with the other ads endpoints. Null until the account is open. |  |
| **platform** | **String** |  |  |
| **ad_account_id** | **String** | The ad account id on the network. Null until it is created. |  |
| **name** | **String** |  |  |
| **status** | [**ManagedAdAccountStatus**](ManagedAdAccountStatus.md) |  |  |
| **currency** | **String** |  |  |
| **time_zone** | **String** |  |  |
| **fee_bps** | **Integer** | The Zernio fee on media spend, in basis points. Current managed ad spend has no platform fee. |  |
| **created_at** | **Time** |  |  |
| **page_connection** | [**ManagedPageConnection**](ManagedPageConnection.md) |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::OpenedManagedAdAccountAccount.new(
  id: null,
  enrollment_id: null,
  account_id: null,
  platform: null,
  ad_account_id: null,
  name: null,
  status: null,
  currency: null,
  time_zone: null,
  fee_bps: null,
  created_at: null,
  page_connection: null
)
```

