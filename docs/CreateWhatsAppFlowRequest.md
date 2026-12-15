# Zernio::CreateWhatsAppFlowRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | WhatsApp account ID |  |
| **name** | **String** | Flow display name |  |
| **categories** | **Array&lt;String&gt;** | Flow categories |  |
| **clone_flow_id** | **String** | Optional: ID of an existing flow to clone the Flow JSON from. The flow must be in the same WhatsApp Business Account as accountId. | [optional] |
| **as_version** | **Boolean** | When cloning, true keeps the clone in cloneFlowId&#39;s version lineage (auto-numbered next version); false/absent creates an independent flow. Ignored without cloneFlowId. | [optional] |
| **endpoint_uri** | **String** | HTTPS-only data exchange endpoint for the flow. Settable only while the flow is in DRAFT, and the flow&#39;s uploaded Flow JSON must declare data_api_version \&quot;3.0\&quot; for the endpoint to be used. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreateWhatsAppFlowRequest.new(
  account_id: null,
  name: null,
  categories: null,
  clone_flow_id: null,
  as_version: null,
  endpoint_uri: null
)
```

