# Zernio::ListCommentAutomations200ResponseAutomationsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  | [optional] |
| **name** | **String** |  | [optional] |
| **platform** | **String** |  | [optional] |
| **trigger** | **String** |  | [optional] |
| **account_id** | **String** |  | [optional] |
| **platform_post_id** | **String** |  | [optional] |
| **target_type** | **String** | ad: platformPostId is the Meta ad id the automation answers every post of. | [optional] |
| **post_title** | **String** |  | [optional] |
| **post_id** | **String** |  | [optional] |
| **keywords** | **Array&lt;String&gt;** |  | [optional] |
| **match_mode** | **String** | How a keyword is compared with the comment. &#39;contains&#39; (default) matches anywhere, even inside another word (keyword &#39;app&#39; fires on &#39;happy&#39;). &#39;word&#39; matches the keyword only as a standalone word. &#39;exact&#39; requires the whole comment to be exactly the keyword. | [optional] |
| **exclude_keywords** | **Array&lt;String&gt;** | Comments containing one of these never trigger the automation, even when a trigger keyword also matches. Compared using the same matchMode. | [optional] |
| **typo_tolerance** | **Boolean** | Only with matchMode&#x3D;word: also fire on close misspellings of a keyword (one edit for 4-7 character keywords, two from 8 up). Keywords shorter than 4 characters are never fuzzy-matched. | [optional] |
| **dm_message** | **String** | Instagram and Facebook only. On reply-only platforms (tiktok, threads, linkedin, youtube) every DM-leg field is omitted: dmMessage, dmMessageVariations, buttons, template, quickReplies, dmMedia, publicReplyPolicy, dedupeSameTextHours, actions, audience, followGate, dmDelaySeconds and alsoMatchInDms. | [optional] |
| **buttons** | [**Array&lt;DmButton&gt;**](DmButton.md) | Inline DM buttons (up to 3). Omitted when none are set. | [optional] |
| **template** | [**CommentAutomationTemplate**](CommentAutomationTemplate.md) |  | [optional] |
| **comment_reply** | **String** |  | [optional] |
| **dm_message_variations** | **Array&lt;String&gt;** | Alternate DM texts rotated at random with dmMessage. Omitted when none. | [optional] |
| **comment_reply_variations** | **Array&lt;String&gt;** | Alternate public replies rotated at random with commentReply. Omitted when none. | [optional] |
| **link_tracking** | **Boolean** | Whether link buttons in the DM are wrapped in a tracked redirect to count clicks. | [optional] |
| **click_tag** | **String** | Tag applied to a contact when they click a tracked link. | [optional] |
| **dm_delay_seconds** | **Integer** | Seconds waited after the trigger before the DM is sent. Absent when the DM goes out immediately. | [optional] |
| **comment_reply_delay_seconds** | **Integer** | Seconds waited before the public reply is posted. Absent when it follows the DM immediately. | [optional] |
| **also_match_in_dms** | **Boolean** | Whether these keywords also fire on a plain inbound DM. | [optional] |
| **repeat_policy** | [**CommentAutomationRepeatPolicy**](CommentAutomationRepeatPolicy.md) |  | [optional] |
| **dedupe_same_text_hours** | **Integer** | Same-text dedupe window in hours. Omitted when off. | [optional] |
| **public_reply_policy** | **String** |  | [optional] |
| **actions** | [**CommentAutomationActions**](CommentAutomationActions.md) |  | [optional] |
| **quick_replies** | [**Array&lt;CommentAutomationQuickReply&gt;**](CommentAutomationQuickReply.md) |  | [optional] |
| **dm_media** | [**CommentAutomationDmMedia**](CommentAutomationDmMedia.md) |  | [optional] |
| **audience** | [**CommentAutomationAudience**](CommentAutomationAudience.md) |  | [optional] |
| **follow_gate** | [**CommentAutomationFollowGate**](CommentAutomationFollowGate.md) |  | [optional] |
| **is_active** | **Boolean** |  | [optional] |
| **stats** | [**CommentAutomationStats**](CommentAutomationStats.md) |  | [optional] |
| **created_at** | **Time** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ListCommentAutomations200ResponseAutomationsInner.new(
  id: null,
  name: null,
  platform: null,
  trigger: null,
  account_id: null,
  platform_post_id: null,
  target_type: null,
  post_title: null,
  post_id: null,
  keywords: null,
  match_mode: null,
  exclude_keywords: null,
  typo_tolerance: null,
  dm_message: null,
  buttons: null,
  template: null,
  comment_reply: null,
  dm_message_variations: null,
  comment_reply_variations: null,
  link_tracking: null,
  click_tag: null,
  dm_delay_seconds: null,
  comment_reply_delay_seconds: null,
  also_match_in_dms: null,
  repeat_policy: null,
  dedupe_same_text_hours: null,
  public_reply_policy: null,
  actions: null,
  quick_replies: null,
  dm_media: null,
  audience: null,
  follow_gate: null,
  is_active: null,
  stats: null,
  created_at: null
)
```

