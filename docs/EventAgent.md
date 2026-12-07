# Zernio::EventAgent

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The assistant or agent product. &#x60;other&#x60; for anything else, named in &#x60;vendor&#x60;. |  |
| **vendor** | **String** | The company or product as you know it, e.g. openai, anthropic, Comet. | [optional] |
| **protocol** | **String** | How the agent reached you: Agentic Commerce Protocol (acp), Universal Commerce Protocol (ucp), a Shopify AI channel order (shopify_agentic), Copilot Checkout, Perplexity buying, an MCP tool call, a business messaging agent, or an agent driving a browser on your site. | [optional] |
| **involvement** | **String** | Defaults to executed when &#x60;protocol&#x60; is given, else referred. | [optional] |
| **verified** | **Boolean** | Set only by Zernio, after checking a Web Bot Auth or Visa Trusted Agent Protocol signature. A value sent through the API is stored as false. | [optional] |
| **verification_method** | **String** |  | [optional] |
| **session_id** | **String** | The agent&#39;s session, checkout or conversation id. | [optional] |
| **run_id** | **String** | The agent&#39;s run id, when it has one apart from the session. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::EventAgent.new(
  name: null,
  vendor: null,
  protocol: null,
  involvement: null,
  verified: null,
  verification_method: null,
  session_id: null,
  run_id: null
)
```

