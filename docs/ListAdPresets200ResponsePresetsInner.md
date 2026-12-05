# Zernio::ListAdPresets200ResponsePresetsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **preset** | **String** |  |  |
| **destination** | **String** |  |  |
| **optimization_goal** | **String** |  |  |
| **whatsapp_phone_number** | **String** | The connected WhatsApp number the ad opens, in E.164. |  |
| **linked_by** | **String** | &#x60;page&#x60;: the number is linked to the Page. &#x60;business&#x60;: its WhatsApp Business Account is in the Business Manager of the ad account or the Page. |  |
| **welcome_message** | [**ListAdPresets200ResponsePresetsInnerWelcomeMessage**](ListAdPresets200ResponsePresetsInnerWelcomeMessage.md) |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ListAdPresets200ResponsePresetsInner.new(
  preset: null,
  destination: null,
  optimization_goal: null,
  whatsapp_phone_number: null,
  linked_by: null,
  welcome_message: null
)
```

