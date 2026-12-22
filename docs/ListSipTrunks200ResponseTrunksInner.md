# Zernio::ListSipTrunks200ResponseTrunksInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  | [optional] |
| **label** | **String** |  | [optional] |
| **sip_host** | **String** |  | [optional] |
| **sip_port** | **Integer** |  | [optional] |
| **transport** | **String** |  | [optional] |
| **termination** | [**ListSipTrunks200ResponseTrunksInnerTermination**](ListSipTrunks200ResponseTrunksInnerTermination.md) |  | [optional] |
| **numbers_attached** | **Integer** |  | [optional] |
| **outbound_status** | **String** | Whether the trunk can place outbound calls. paused_billing: billing is stopped on the paying account (empty balance, overdue payment or account hold); outbound resumes once that is cleared. disabled: switched off by Zernio support. Null when it could not be read. Inbound calls ring in every state. | [optional] |
| **created_at** | **Time** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ListSipTrunks200ResponseTrunksInner.new(
  id: null,
  label: null,
  sip_host: null,
  sip_port: null,
  transport: null,
  termination: null,
  numbers_attached: null,
  outbound_status: null,
  created_at: null
)
```

