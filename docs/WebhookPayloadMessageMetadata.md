# Zernio::WebhookPayloadMessageMetadata

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **standby** | **Boolean** | true when this inbound arrived on Meta&#39;s standby path because another app owned the conversation: Meta Business Agent on WhatsApp, or another handover receiver (such as Page Inbox) on Facebook and Instagram. That app answers it; Zernio only observes and no automation runs. See conversation.control_changed.  To take control back:  - WhatsApp: sending a reply takes control back. - Facebook, and Instagram accounts connected through a Facebook Page: a send tries take_thread_control once and resends. Meta allows the take only when the account has a default app set in conversation routing and has allowed Zernio to take control of conversations. - Instagram Login connections: cannot take or request control; wait for the owner to pass it.  | [optional] |
| **quoted_message_id** | **String** | Raw platform envelope id (WhatsApp &#x60;context.id&#x60;; Instagram and Facebook Messenger &#x60;reply_to.mid&#x60;) of the message this one is a quote-reply to, forwarded verbatim. It may not equal the stored id of that message (see &#x60;quotedMessage.platformMessageId&#x60;). On outgoing messages the same field appears on &#x60;message.sent&#x60;, but only on some surfaces: see WebhookPayloadMessageSent.metadata.quotedMessageId.  | [optional] |
| **quoted_message** | [**WebhookPayloadMessageMetadataQuotedMessage**](WebhookPayloadMessageMetadataQuotedMessage.md) |  | [optional] |
| **quick_reply_payload** | **String** | Payload from a quick reply tap (Facebook/Instagram Messenger). | [optional] |
| **postback_payload** | **String** | Payload from a postback button tap (Facebook/Instagram Messenger). | [optional] |
| **postback_title** | **String** | Title of the tapped postback button (Facebook/Instagram Messenger). | [optional] |
| **callback_data** | **String** | Callback data from an inline keyboard button tap (Telegram). | [optional] |
| **interactive_type** | **String** | WhatsApp only. Which kind of interactive reply the user sent: &#x60;button_reply&#x60; (tap on an interactive button), &#x60;list_reply&#x60; (tap on a list row), or &#x60;nfm_reply&#x60; (a WhatsApp Flow submission or an &#x60;address_message&#x60; submission, see &#x60;nfmReplyName&#x60;).  | [optional] |
| **interactive_id** | **String** | WhatsApp only. The &#x60;id&#x60; of the tapped button or list row, matching the &#x60;id&#x60; you supplied when the message was sent. Not set for Flow responses.  | [optional] |
| **button_payload** | **String** | WhatsApp only. Payload attached to a tapped template button. Template buttons emit a plain &#x60;button&#x60; webhook (not an interactive reply), so &#x60;interactiveType&#x60; is empty while this field is populated.  | [optional] |
| **flow_response_json** | **String** | WhatsApp only. Raw &#x60;nfm_reply.response_json&#x60; string returned by a Flow submission. Useful if you need the exact wire payload; for typed access use &#x60;flowResponseData&#x60; instead.  | [optional] |
| **flow_response_data** | **Hash&lt;String, Object&gt;** | WhatsApp only. Parsed Flow response JSON, populated when &#x60;flowResponseJson&#x60; is valid JSON (otherwise omitted). Keys and value types depend on the Flow submitted.  An &#x60;address_message&#x60; submission (&#x60;nfmReplyName: address_message&#x60;) carries the address fields (&#x60;name&#x60;, &#x60;address&#x60;, &#x60;city&#x60;, &#x60;state&#x60;, &#x60;in_pin_code&#x60;, ...), either at the top level or nested under &#x60;values&#x60;; read both.  | [optional] |
| **nfm_reply_name** | **String** | WhatsApp only. &#x60;nfm_reply.name&#x60; as Meta sent it, e.g. &#x60;flow&#x60; or &#x60;address_message&#x60;. Address submissions share the &#x60;nfm_reply&#x60; envelope with Flow submissions and are otherwise indistinguishable in &#x60;flowResponseData&#x60;; use this field to tell them apart.  | [optional] |
| **order** | [**WebhookPayloadMessageMetadataOrder**](WebhookPayloadMessageMetadataOrder.md) |  | [optional] |
| **referred_product** | [**WebhookPayloadMessageMetadataReferredProduct**](WebhookPayloadMessageMetadataReferredProduct.md) |  | [optional] |
| **forwarded** | **Boolean** | WhatsApp only. True when the user forwarded this message (5 times or fewer). Absent when not forwarded. | [optional] |
| **frequently_forwarded** | **Boolean** | WhatsApp only. True when the message was forwarded more than 5 times; Meta then omits forwarded. | [optional] |
| **location** | [**WebhookPayloadMessageMetadataLocation**](WebhookPayloadMessageMetadataLocation.md) |  | [optional] |
| **contacts** | **Array&lt;Hash&lt;String, Object&gt;&gt;** | WhatsApp only. Contact cards the user shared, forwarded verbatim from Meta. Read &#x60;contactsOrigin&#x60; before treating any number here as the sender&#39;s own.  | [optional] |
| **contacts_origin** | **String** | WhatsApp only. How the contact card was shared. Omitted when Meta sends no origin.  - &#x60;contact_request&#x60;: the user tapped a &#x60;request_contact_info&#x60; button, so the number is their own and consented. - &#x60;other&#x60;: they picked a card from their address book. It may be anyone&#39;s and must NOT be stored as the sender&#39;s identity.  | [optional] |
| **story_reply** | [**WebhookPayloadMessageMetadataStoryReply**](WebhookPayloadMessageMetadataStoryReply.md) |  | [optional] |
| **is_story_mention** | **Boolean** | Instagram only. True when the message was generated by an IG user mentioning the account in their own story (&#x60;story_mention&#x60; attachment type). Mutually exclusive in practice with &#x60;storyReply&#x60;.  | [optional] |
| **referral** | [**WebhookPayloadMessageMetadataReferral**](WebhookPayloadMessageMetadataReferral.md) |  | [optional] |
| **ad** | [**ConversationAdAttribution**](ConversationAdAttribution.md) | The click enriched from your synced ads: the ad name, campaign, ad set and ad account Zernio holds for this ad ID.  **Present with &#x60;referral&#x60;** whenever the referral is attributable:  - Instagram and Facebook: every forwarded referral (an &#x60;ad_id&#x60; or a &#x60;ref&#x60;). - WhatsApp: a referral carrying &#x60;ctwa_clid&#x60;, &#x60;source_id&#x60;, &#x60;source_url&#x60; or &#x60;headline&#x60;.  Built from this message&#39;s referral, so it follows a returning click, while the conversation&#39;s &#x60;adAttribution&#x60; keeps the first one.  | [optional] |
| **unsupported** | [**WebhookPayloadMessageMetadataUnsupported**](WebhookPayloadMessageMetadataUnsupported.md) |  | [optional] |
| **no_renderable_content** | **Boolean** | Instagram / Facebook Messenger only. Set when the message carries nothing an integrator can render: a &#x60;template&#x60; attachment with no text and no parseable content, an Instagram story reply that arrives with neither text nor attachments (Meta strips its media without setting &#x60;is_unsupported&#x60;), or Meta&#39;s own &#x60;is_unsupported&#x60; flag.  Sibling of &#x60;unsupported&#x60; above (WhatsApp only, carries Meta&#39;s error code/title/details and unsupported type); this field has no error envelope, only the boolean.  Absence means \&quot;not flagged\&quot;, never \&quot;checked and renderable\&quot;.  | [optional] |
| **tiktok_message_type** | **String** | TikTok only. The message type as TikTok reports it, forwarded verbatim (for example image, video, sticker, share_post, emoji, reaction, template).  Present on every TikTok DM that is not plain text. Those arrive with text empty and, for image, video, share_post, sticker and emoji, an attachment:  - share_post: type share, with the embed url and payload.videoId. - sticker/emoji: type sticker, url signed and expiring.  | [optional] |
| **channel** | **String** | iMessage only. Delivery channel the message arrived on (imessage, sms, rcs or whatsapp). | [optional] |
| **message_type** | **String** | iMessage only. Provider message type (for example text, audio, sticker). | [optional] |
| **thread_id** | **String** | iMessage only. Id of the reply thread the message belongs to. | [optional] |
| **language_code** | **String** | iMessage only. Language detected by the provider. | [optional] |
| **transcript** | **String** | iMessage only. Provider transcription of a voice message. | [optional] |
| **markdown_text** | **String** | iMessage only. Rich-text markup rendered to markdown; &#x60;text&#x60; stays plain. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::WebhookPayloadMessageMetadata.new(
  standby: null,
  quoted_message_id: null,
  quoted_message: null,
  quick_reply_payload: null,
  postback_payload: null,
  postback_title: null,
  callback_data: null,
  interactive_type: null,
  interactive_id: null,
  button_payload: null,
  flow_response_json: null,
  flow_response_data: null,
  nfm_reply_name: null,
  order: null,
  referred_product: null,
  forwarded: null,
  frequently_forwarded: null,
  location: null,
  contacts: null,
  contacts_origin: null,
  story_reply: null,
  is_story_mention: null,
  referral: null,
  ad: null,
  unsupported: null,
  no_renderable_content: null,
  tiktok_message_type: null,
  channel: null,
  message_type: null,
  thread_id: null,
  language_code: null,
  transcript: null,
  markdown_text: null
)
```

