# Zernio::CommentAutomationsApi

All URIs are relative to *https://zernio.com/api*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_comment_automation**](CommentAutomationsApi.md#create_comment_automation) | **POST** /v1/comment-automations | Create comment-to-DM automation |
| [**delete_comment_automation**](CommentAutomationsApi.md#delete_comment_automation) | **DELETE** /v1/comment-automations/{automationId} | Delete automation |
| [**get_comment_automation**](CommentAutomationsApi.md#get_comment_automation) | **GET** /v1/comment-automations/{automationId} | Get automation details |
| [**get_comment_link_tracking**](CommentAutomationsApi.md#get_comment_link_tracking) | **GET** /v1/user/comment-link-tracking | Get comment-to-DM link tracking |
| [**list_comment_automation_logs**](CommentAutomationsApi.md#list_comment_automation_logs) | **GET** /v1/comment-automations/{automationId}/logs | List automation logs |
| [**list_comment_automations**](CommentAutomationsApi.md#list_comment_automations) | **GET** /v1/comment-automations | List comment-to-DM automations |
| [**update_comment_automation**](CommentAutomationsApi.md#update_comment_automation) | **PATCH** /v1/comment-automations/{automationId} | Update automation settings |
| [**update_comment_link_tracking**](CommentAutomationsApi.md#update_comment_link_tracking) | **PATCH** /v1/user/comment-link-tracking | Turn comment-to-DM link tracking on or off |


## create_comment_automation

> <CreateCommentAutomation200Response> create_comment_automation(create_comment_automation_request)

Create comment-to-DM automation

Create a keyword-triggered automation. On Instagram and Facebook, when someone comments a matching keyword (or, with `trigger: story_reply`, replies to your Instagram story with one), they automatically receive a DM.  ### Platforms  - `instagram`, `facebook`: the full DM automation (private reply, buttons, product card, audience rules, follow gate) plus the optional public reply. - `tiktok`, `threads`, `linkedin`, `youtube`: public reply only (see below). - X accounts are refused with a 400 (`platform_not_supported`): X comment polling is off, so an X automation could never fire.  #### Public-reply-only platforms  These platforms have no private reply to a comment, so the automation answers a matching comment with `commentReply` and nothing else. `commentReply` is required.  The DM fields are rejected with a 400 naming the field: `dmMessage`, `dmMessageVariations`, `buttons`, `template`, `quickReplies`, `alsoMatchInDms`, `audience`, `followGate`, `dmDelaySeconds`, `commentReplyDelaySeconds`.  How fast the reply follows the comment:  - TikTok (business accounts only) and Threads: within seconds, since their comments arrive by webhook. - A LinkedIn Page connected by a Page administrator: within seconds, by webhook. - Other LinkedIn accounts and YouTube: about 20 minutes on a post under 24 hours old, up to a few hours on a quiet account. Full schedule: https://docs.zernio.com/products/comments#how-often-youtube-and-linkedin-are-polled  `repeatPolicy` applies there too: with the default `once`, a person gets one public reply per automation, and their later comments get none.  ### Continuing into a workflow  To continue into a specific workflow after the recipient taps a button, use `{\"type\":\"postback\",\"title\":\"Send it\",\"payload\":\"zernio:workflow:<workflowId>\"}`. The target must be active and belong to the same account and profile. This also works for product-card buttons.  - The tap starts that workflow directly, without matching its keyword or first-message condition. - A tap on a workflow that is waiting on `wait_for_reply` in that conversation answers that wait and resumes the run. - A tap on a different active workflow starts it and exits the other live runs. - A tap for a paused or invalid target does nothing. - A tap after the workflow was deleted can start another active workflow whose keywords match the button title.  The initial comment DM alone does not start the workflow: the recipient must tap.  ### Triggers (`trigger`)  - `comment` (default): fires on keyword comments on a post or reel. - `story_reply`: fires when someone replies to your Instagram story with a keyword, and answers them with a DM. Set `platformPostId` to a story media id to scope to one story, or omit it to match replies to any story. - `live_comment` (Instagram only): fires on keyword comments made during one of your Instagram live broadcasts and answers them with a private reply. Meta only accepts the private reply while the broadcast is live. - `story_mention` (Instagram only): fires when someone mentions your account in their story, and answers them with a DM. A mention carries no text and Meta does not identify the story, so `keywords` must be empty and `platformPostId` omitted.  `comment` automations never fire on live comments, and `live_comment` ones never fire on post comments.  ### How comments are picked up  Comments on Instagram and Facebook arrive by webhook. Every 10 minutes Zernio also reads the latest comments and replies back and runs any comment the webhook did not deliver, so a dropped webhook still fires.  That read covers the bound post, or for an account-wide automation the 5 newest posts plus up to 5 older Instagram or Facebook posts whose comment count grew, up to 20 Graph reads per account per run.  A post not fully read is picked up again on the next run. A comment is answered at most once, whichever path sees it first.  An automation answers only comments posted while it is active. A comment posted before the automation was created, or before it was last switched on with `isActive: true`, never fires on either path, even when its webhook arrives late.  Creating an automation paused and switching it on later answers only the comments posted after the switch, so existing comments on the post get no DM.  ### Targeting (comment trigger)  - Per-post: set `platformPostId` to scope to one specific post (only one active per-post automation is allowed per post). - On Instagram, `platformPostId` is the media id from GET /v1/external-posts, not the number in an instagram.com link. A link id (19 digits) is swapped for the matching synced post's media id, or rejected with a 400 if that post has not synced yet. - Account-wide (\"any post\"): omit `platformPostId` (and `postId`). The automation evaluates every comment on every post on the account.  You can stack unlimited account-wide automations, each with its own keyword set, and they all run independently. Per-post automations take priority on their post.  ### Audience (`audience`, Instagram only)  Restrict the automation to followers or non-followers, and/or to accounts above a follower count.  Instagram only reveals the follow relationship for people who have messaged the account, so `audience.whenUnknown` decides what happens for everyone else. That includes `verify`, which sends a one-tap confirmation DM (`followGate`) and then delivers the real DM automatically.  People we already know follow you skip the tap entirely, unless `audience.gateEveryone` is set.  Set `audience.tapToUnlock: true` instead to send that button DM to every commenter and deliver the real DM on the tap with no follow check.  ### Matching in DMs  Set `alsoMatchInDms: true` on a `comment` automation to also answer people who send a keyword as a direct message instead of commenting it. Requires at least one keyword.  One automation then covers both doors, and each door is deduplicated separately: someone who already got the DM from their comment still gets it if they later DM the keyword.  ### Link tracking  Links in the DM's buttons can be click-tracked (`linkTracking`, on by default) and clickers optionally tagged (`clickTag`) for segmentation. Stats returned include delivered, read, and link clicks.  ### Personalisation  `{{first_name}}`, `{{name}}` and `{{username}}` in `dmMessage`, `commentReply`, their variations and button titles resolve from the commenter.  - `{{first_name}}`: the first word of the display name. - `{{name}}`: the display name. - `{{username}}`: the platform username.  When the platform gives no display name, `{{first_name}}` and `{{name}}` fall back to the platform username (unless it is all digits). A value still unknown resolves to an empty string and the space before it is dropped.  ### Behaviour  - `repeatPolicy`: whether a person can get the DM again. - `dedupeSameTextHours`: stops two automations sending the same text to one person. - `publicReplyPolicy`: whether the public reply waits for the DM. - `actions`: likes or hides the matched comment. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::CommentAutomationsApi.new
create_comment_automation_request = Zernio::CreateCommentAutomationRequest.new({profile_id: 'profile_id_example', account_id: 'account_id_example', name: 'name_example'}) # CreateCommentAutomationRequest | 

begin
  # Create comment-to-DM automation
  result = api_instance.create_comment_automation(create_comment_automation_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling CommentAutomationsApi->create_comment_automation: #{e}"
end
```

#### Using the create_comment_automation_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateCommentAutomation200Response>, Integer, Hash)> create_comment_automation_with_http_info(create_comment_automation_request)

```ruby
begin
  # Create comment-to-DM automation
  data, status_code, headers = api_instance.create_comment_automation_with_http_info(create_comment_automation_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateCommentAutomation200Response>
rescue Zernio::ApiError => e
  puts "Error when calling CommentAutomationsApi->create_comment_automation_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_comment_automation_request** | [**CreateCommentAutomationRequest**](CreateCommentAutomationRequest.md) |  |  |

### Return type

[**CreateCommentAutomation200Response**](CreateCommentAutomation200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_comment_automation

> <UpdateYoutubeDefaultPlaylist200Response> delete_comment_automation(automation_id)

Delete automation

Delete an automation. Its trigger logs are kept so tracked links already sent in DMs keep redirecting; they are removed with the account.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::CommentAutomationsApi.new
automation_id = 'automation_id_example' # String | 

begin
  # Delete automation
  result = api_instance.delete_comment_automation(automation_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling CommentAutomationsApi->delete_comment_automation: #{e}"
end
```

#### Using the delete_comment_automation_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateYoutubeDefaultPlaylist200Response>, Integer, Hash)> delete_comment_automation_with_http_info(automation_id)

```ruby
begin
  # Delete automation
  data, status_code, headers = api_instance.delete_comment_automation_with_http_info(automation_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateYoutubeDefaultPlaylist200Response>
rescue Zernio::ApiError => e
  puts "Error when calling CommentAutomationsApi->delete_comment_automation_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **automation_id** | **String** |  |  |

### Return type

[**UpdateYoutubeDefaultPlaylist200Response**](UpdateYoutubeDefaultPlaylist200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_comment_automation

> <GetCommentAutomation200Response> get_comment_automation(automation_id)

Get automation details

Returns an automation with its configuration, stats, and recent trigger logs.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::CommentAutomationsApi.new
automation_id = 'automation_id_example' # String | 

begin
  # Get automation details
  result = api_instance.get_comment_automation(automation_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling CommentAutomationsApi->get_comment_automation: #{e}"
end
```

#### Using the get_comment_automation_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetCommentAutomation200Response>, Integer, Hash)> get_comment_automation_with_http_info(automation_id)

```ruby
begin
  # Get automation details
  data, status_code, headers = api_instance.get_comment_automation_with_http_info(automation_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetCommentAutomation200Response>
rescue Zernio::ApiError => e
  puts "Error when calling CommentAutomationsApi->get_comment_automation_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **automation_id** | **String** |  |  |

### Return type

[**GetCommentAutomation200Response**](GetCommentAutomation200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_comment_link_tracking

> <GetCommentLinkTracking200Response> get_comment_link_tracking

Get comment-to-DM link tracking

Whether link buttons in comment automation DMs are sent through a tracked redirect so their clicks are counted. On unless turned off. In a workspace the setting is the workspace's.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::CommentAutomationsApi.new

begin
  # Get comment-to-DM link tracking
  result = api_instance.get_comment_link_tracking
  p result
rescue Zernio::ApiError => e
  puts "Error when calling CommentAutomationsApi->get_comment_link_tracking: #{e}"
end
```

#### Using the get_comment_link_tracking_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetCommentLinkTracking200Response>, Integer, Hash)> get_comment_link_tracking_with_http_info

```ruby
begin
  # Get comment-to-DM link tracking
  data, status_code, headers = api_instance.get_comment_link_tracking_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetCommentLinkTracking200Response>
rescue Zernio::ApiError => e
  puts "Error when calling CommentAutomationsApi->get_comment_link_tracking_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**GetCommentLinkTracking200Response**](GetCommentLinkTracking200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_comment_automation_logs

> <ListCommentAutomationLogs200Response> list_comment_automation_logs(automation_id, opts)

List automation logs

Paginated list of every comment that triggered this automation, with send status and commenter info.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::CommentAutomationsApi.new
automation_id = 'automation_id_example' # String | 
opts = {
  status: 'pending', # String | Filter by result status
  limit: 56, # Integer | 
  skip: 56 # Integer | 
}

begin
  # List automation logs
  result = api_instance.list_comment_automation_logs(automation_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling CommentAutomationsApi->list_comment_automation_logs: #{e}"
end
```

#### Using the list_comment_automation_logs_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListCommentAutomationLogs200Response>, Integer, Hash)> list_comment_automation_logs_with_http_info(automation_id, opts)

```ruby
begin
  # List automation logs
  data, status_code, headers = api_instance.list_comment_automation_logs_with_http_info(automation_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListCommentAutomationLogs200Response>
rescue Zernio::ApiError => e
  puts "Error when calling CommentAutomationsApi->list_comment_automation_logs_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **automation_id** | **String** |  |  |
| **status** | **String** | Filter by result status | [optional] |
| **limit** | **Integer** |  | [optional][default to 50] |
| **skip** | **Integer** |  | [optional][default to 0] |

### Return type

[**ListCommentAutomationLogs200Response**](ListCommentAutomationLogs200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_comment_automations

> <ListCommentAutomations200Response> list_comment_automations(opts)

List comment-to-DM automations

List all comment-to-DM automations for a profile. Returns automations with their stats.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::CommentAutomationsApi.new
opts = {
  profile_id: 'profile_id_example' # String | Filter by profile. Omit to list across all profiles
}

begin
  # List comment-to-DM automations
  result = api_instance.list_comment_automations(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling CommentAutomationsApi->list_comment_automations: #{e}"
end
```

#### Using the list_comment_automations_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListCommentAutomations200Response>, Integer, Hash)> list_comment_automations_with_http_info(opts)

```ruby
begin
  # List comment-to-DM automations
  data, status_code, headers = api_instance.list_comment_automations_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListCommentAutomations200Response>
rescue Zernio::ApiError => e
  puts "Error when calling CommentAutomationsApi->list_comment_automations_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Filter by profile. Omit to list across all profiles | [optional] |

### Return type

[**ListCommentAutomations200Response**](ListCommentAutomations200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_comment_automation

> <UpdateCommentAutomation200Response> update_comment_automation(automation_id, opts)

Update automation settings

Update an automation's keywords, DM message, inline buttons, comment reply, post binding, or active status.  An edit also applies to people already waiting for their DM: their next step uses the new settings. A DM delay already started keeps its length, and an added `audience` may not be checked.  ### Buttons  - Pass `buttons: []` to clear all buttons. - When `buttons` is non-empty, `dmMessage` (the new one if you're changing it, otherwise the stored one) must be 640 characters or less.  ### Public-reply-only platforms  On a TikTok, Threads, LinkedIn or YouTube automation (public reply only):  - The DM fields are rejected with a 400 naming the field (`code` invalid_field_value, `param` the field). - `commentReply` cannot be cleared. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::CommentAutomationsApi.new
automation_id = 'automation_id_example' # String | 
opts = {
  update_comment_automation_request: Zernio::UpdateCommentAutomationRequest.new # UpdateCommentAutomationRequest | 
}

begin
  # Update automation settings
  result = api_instance.update_comment_automation(automation_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling CommentAutomationsApi->update_comment_automation: #{e}"
end
```

#### Using the update_comment_automation_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateCommentAutomation200Response>, Integer, Hash)> update_comment_automation_with_http_info(automation_id, opts)

```ruby
begin
  # Update automation settings
  data, status_code, headers = api_instance.update_comment_automation_with_http_info(automation_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateCommentAutomation200Response>
rescue Zernio::ApiError => e
  puts "Error when calling CommentAutomationsApi->update_comment_automation_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **automation_id** | **String** |  |  |
| **update_comment_automation_request** | [**UpdateCommentAutomationRequest**](UpdateCommentAutomationRequest.md) |  | [optional] |

### Return type

[**UpdateCommentAutomation200Response**](UpdateCommentAutomation200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_comment_link_tracking

> <GetCommentLinkTracking200Response> update_comment_link_tracking(get_comment_link_tracking200_response)

Turn comment-to-DM link tracking on or off

When off, link buttons in comment automation DMs are sent exactly as written and clicks are not counted. In a workspace this changes the workspace's setting, which only its owner or an admin may do.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::CommentAutomationsApi.new
get_comment_link_tracking200_response = Zernio::GetCommentLinkTracking200Response.new({enabled: false}) # GetCommentLinkTracking200Response | 

begin
  # Turn comment-to-DM link tracking on or off
  result = api_instance.update_comment_link_tracking(get_comment_link_tracking200_response)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling CommentAutomationsApi->update_comment_link_tracking: #{e}"
end
```

#### Using the update_comment_link_tracking_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetCommentLinkTracking200Response>, Integer, Hash)> update_comment_link_tracking_with_http_info(get_comment_link_tracking200_response)

```ruby
begin
  # Turn comment-to-DM link tracking on or off
  data, status_code, headers = api_instance.update_comment_link_tracking_with_http_info(get_comment_link_tracking200_response)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetCommentLinkTracking200Response>
rescue Zernio::ApiError => e
  puts "Error when calling CommentAutomationsApi->update_comment_link_tracking_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **get_comment_link_tracking200_response** | [**GetCommentLinkTracking200Response**](GetCommentLinkTracking200Response.md) |  |  |

### Return type

[**GetCommentLinkTracking200Response**](GetCommentLinkTracking200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

