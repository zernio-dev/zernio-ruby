# Zernio::AdCreativesApi

All URIs are relative to *https://zernio.com/api*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**approve_partnership_creator**](AdCreativesApi.md#approve_partnership_creator) | **POST** /v1/ads/partnership-approved-creators | Approve a creator |
| [**check_partnership_approved_creators**](AdCreativesApi.md#check_partnership_approved_creators) | **GET** /v1/ads/partnership-approved-creators | Check approved creators |
| [**create_ad_creative**](AdCreativesApi.md#create_ad_creative) | **POST** /v1/ads/creatives | Create a standalone creative |
| [**create_partnership_ad_code**](AdCreativesApi.md#create_partnership_ad_code) | **POST** /v1/ads/partnership-ad-codes | Create a partnership ad code |
| [**delete_ad_creative**](AdCreativesApi.md#delete_ad_creative) | **DELETE** /v1/ads/creatives/{creativeId} | Delete a creative |
| [**delete_ad_video**](AdCreativesApi.md#delete_ad_video) | **DELETE** /v1/ads/videos/{videoId} | Delete an ad video |
| [**delete_partnership_ad_code**](AdCreativesApi.md#delete_partnership_ad_code) | **DELETE** /v1/ads/partnership-ad-codes | Delete a partnership ad code |
| [**generate_ad_previews**](AdCreativesApi.md#generate_ad_previews) | **POST** /v1/ads/preview | Render pre-create ad previews |
| [**get_ad_creative**](AdCreativesApi.md#get_ad_creative) | **GET** /v1/ads/creatives/{creativeId} | Creative details |
| [**get_ad_media**](AdCreativesApi.md#get_ad_media) | **GET** /v1/ads/{adId}/media | Direct video and image URLs for an ad |
| [**get_ad_previews**](AdCreativesApi.md#get_ad_previews) | **GET** /v1/ads/{adId}/preview | Render previews of an existing ad |
| [**get_ad_video_status**](AdCreativesApi.md#get_ad_video_status) | **GET** /v1/ads/videos/{videoId} | Get ad video processing status |
| [**list_ad_creatives**](AdCreativesApi.md#list_ad_creatives) | **GET** /v1/ads/creatives | Creative library |
| [**list_ad_images**](AdCreativesApi.md#list_ad_images) | **GET** /v1/ads/images | Ad image library |
| [**list_ad_videos**](AdCreativesApi.md#list_ad_videos) | **GET** /v1/ads/videos | Ad video library |
| [**list_ads_tik_tok_identities**](AdCreativesApi.md#list_ads_tik_tok_identities) | **GET** /v1/ads/tiktok-identities | List TikTok ad identities |
| [**list_partnership_ad_content**](AdCreativesApi.md#list_partnership_ad_content) | **GET** /v1/ads/partnership-content | List partnership ad content |
| [**list_partnership_ad_permissions**](AdCreativesApi.md#list_partnership_ad_permissions) | **GET** /v1/ads/partnership-permissions | List partnership permissions |
| [**list_partnership_boost_access**](AdCreativesApi.md#list_partnership_boost_access) | **GET** /v1/ads/partnership-boost-access | List brands allowed to boost a post |
| [**list_partnership_creator_posts**](AdCreativesApi.md#list_partnership_creator_posts) | **GET** /v1/ads/partnership-creator-posts | List creator posts |
| [**remove_partnership_approved_creator**](AdCreativesApi.md#remove_partnership_approved_creator) | **DELETE** /v1/ads/partnership-approved-creators | Remove an approved creator |
| [**set_partnership_ad_permission**](AdCreativesApi.md#set_partnership_ad_permission) | **POST** /v1/ads/partnership-permissions | Set partnership permission |
| [**set_partnership_boost_access**](AdCreativesApi.md#set_partnership_boost_access) | **POST** /v1/ads/partnership-boost-access | Allow or stop a brand boosting a post |
| [**update_ad_creative**](AdCreativesApi.md#update_ad_creative) | **PUT** /v1/ads/creatives/{creativeId} | Rename a creative |
| [**upload_ad_image**](AdCreativesApi.md#upload_ad_image) | **POST** /v1/ads/images | Upload an ad image from base64 |
| [**upload_ad_video**](AdCreativesApi.md#upload_ad_video) | **POST** /v1/ads/videos | Upload an ad video |


## approve_partnership_creator

> <ApprovePartnershipCreator201Response> approve_partnership_creator(approve_partnership_creator_request)

Approve a creator

Adds a creator to your Instagram account's approved creators list, so they can tag your brand in branded content (private beta).  Requires instagram_branded_content_brand permission. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
approve_partnership_creator_request = Zernio::ApprovePartnershipCreatorRequest.new({account_id: 'account_id_example', creator_username: 'creator_username_example'}) # ApprovePartnershipCreatorRequest | 

begin
  # Approve a creator
  result = api_instance.approve_partnership_creator(approve_partnership_creator_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->approve_partnership_creator: #{e}"
end
```

#### Using the approve_partnership_creator_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ApprovePartnershipCreator201Response>, Integer, Hash)> approve_partnership_creator_with_http_info(approve_partnership_creator_request)

```ruby
begin
  # Approve a creator
  data, status_code, headers = api_instance.approve_partnership_creator_with_http_info(approve_partnership_creator_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ApprovePartnershipCreator201Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->approve_partnership_creator_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **approve_partnership_creator_request** | [**ApprovePartnershipCreatorRequest**](ApprovePartnershipCreatorRequest.md) |  |  |

### Return type

[**ApprovePartnershipCreator201Response**](ApprovePartnershipCreator201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## check_partnership_approved_creators

> <CheckPartnershipApprovedCreators200Response> check_partnership_approved_creators(account_id, creator_usernames)

Check approved creators

Tells which of the given creators are on your Instagram account's approved creators list, the creators allowed to tag your brand in branded content (private beta).  Instagram answers only about the creators you name, so the whole list cannot be read. A creator Instagram cannot find (private, personal or nonexistent account) comes back with a null id. Requires instagram_branded_content_brand permission. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
account_id = 'account_id_example' # String | Zernio SocialAccount ID.
creator_usernames = 'creator_usernames_example' # String | Comma-separated creator usernames, between 1 and 25.

begin
  # Check approved creators
  result = api_instance.check_partnership_approved_creators(account_id, creator_usernames)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->check_partnership_approved_creators: #{e}"
end
```

#### Using the check_partnership_approved_creators_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CheckPartnershipApprovedCreators200Response>, Integer, Hash)> check_partnership_approved_creators_with_http_info(account_id, creator_usernames)

```ruby
begin
  # Check approved creators
  data, status_code, headers = api_instance.check_partnership_approved_creators_with_http_info(account_id, creator_usernames)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CheckPartnershipApprovedCreators200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->check_partnership_approved_creators_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | Zernio SocialAccount ID. |  |
| **creator_usernames** | **String** | Comma-separated creator usernames, between 1 and 25. |  |

### Return type

[**CheckPartnershipApprovedCreators200Response**](CheckPartnershipApprovedCreators200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## create_ad_creative

> <AdWriteValidation> create_ad_creative(create_ad_creative_request)

Create a standalone creative

Creates a reusable Meta creative from an image or carousel without creating an ad, ready to attach to ads later.  The creative goes in the library WITHOUT an ad, reusable on the create endpoints via `existingCreativeId`.  ### Source  Provide exactly one of:  - `imageUrl` (uploaded server-side) - `imageHash` (from POST /v1/ads/images or the library list) - `carouselCards` (2-10 hand-built cards)  ### Other fields  - The Page (and linked Instagram account, when present) is resolved from `accountId` as the story actor. `instagramAccountId` overrides the Instagram account. - `creativeFeatures` configures Advantage+ enhancements. - `promotion` is not supported and any object is rejected with 400. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
create_ad_creative_request = Zernio::CreateAdCreativeRequest.new({account_id: 'account_id_example', ad_account_id: 'ad_account_id_example', headline: 'headline_example', body: 'body_example', link_url: 'link_url_example'}) # CreateAdCreativeRequest | 

begin
  # Create a standalone creative
  result = api_instance.create_ad_creative(create_ad_creative_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->create_ad_creative: #{e}"
end
```

#### Using the create_ad_creative_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AdWriteValidation>, Integer, Hash)> create_ad_creative_with_http_info(create_ad_creative_request)

```ruby
begin
  # Create a standalone creative
  data, status_code, headers = api_instance.create_ad_creative_with_http_info(create_ad_creative_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AdWriteValidation>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->create_ad_creative_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_ad_creative_request** | [**CreateAdCreativeRequest**](CreateAdCreativeRequest.md) |  |  |

### Return type

[**AdWriteValidation**](AdWriteValidation.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_partnership_ad_code

> <CreatePartnershipAdCode201Response> create_partnership_ad_code(create_partnership_ad_code_request)

Create a partnership ad code

Creates a partnership ad code for one of the creator's Instagram posts (private beta).  The creator shares the code with a brand, which can then run the post as a Partnership Ad. Instagram shows the code only when it is created. Requires instagram_branded_content_creator permission. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
create_partnership_ad_code_request = Zernio::CreatePartnershipAdCodeRequest.new({account_id: 'account_id_example', media_id: 'media_id_example'}) # CreatePartnershipAdCodeRequest | 

begin
  # Create a partnership ad code
  result = api_instance.create_partnership_ad_code(create_partnership_ad_code_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->create_partnership_ad_code: #{e}"
end
```

#### Using the create_partnership_ad_code_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreatePartnershipAdCode201Response>, Integer, Hash)> create_partnership_ad_code_with_http_info(create_partnership_ad_code_request)

```ruby
begin
  # Create a partnership ad code
  data, status_code, headers = api_instance.create_partnership_ad_code_with_http_info(create_partnership_ad_code_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreatePartnershipAdCode201Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->create_partnership_ad_code_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_partnership_ad_code_request** | [**CreatePartnershipAdCodeRequest**](CreatePartnershipAdCodeRequest.md) |  |  |

### Return type

[**CreatePartnershipAdCode201Response**](CreatePartnershipAdCode201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_ad_creative

> <DeleteAdCreative200Response> delete_ad_creative(creative_id, account_id, opts)

Delete a creative

Deletes a Meta creative from the library, which Meta only allows when no ad uses it.  Meta only allows deleting creatives not referenced by any ad; otherwise its 400 surfaces verbatim. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
creative_id = 'creative_id_example' # String | Platform creative id
account_id = 'account_id_example' # String | Zernio SocialAccount id (posting or ads variant) used to resolve the Meta token.
opts = {
  stage: true # Boolean | Send true to store this write as a staged change instead of applying it. The response is `202` with the change, and POST /v1/ads/changes/{changeId}/confirm applies it later.
}

begin
  # Delete a creative
  result = api_instance.delete_ad_creative(creative_id, account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->delete_ad_creative: #{e}"
end
```

#### Using the delete_ad_creative_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DeleteAdCreative200Response>, Integer, Hash)> delete_ad_creative_with_http_info(creative_id, account_id, opts)

```ruby
begin
  # Delete a creative
  data, status_code, headers = api_instance.delete_ad_creative_with_http_info(creative_id, account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DeleteAdCreative200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->delete_ad_creative_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **creative_id** | **String** | Platform creative id |  |
| **account_id** | **String** | Zernio SocialAccount id (posting or ads variant) used to resolve the Meta token. |  |
| **stage** | **Boolean** | Send true to store this write as a staged change instead of applying it. The response is &#x60;202&#x60; with the change, and POST /v1/ads/changes/{changeId}/confirm applies it later. | [optional] |

### Return type

[**DeleteAdCreative200Response**](DeleteAdCreative200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_ad_video

> <DeleteAdVideo200Response> delete_ad_video(video_id, account_id, ad_account_id, opts)

Delete an ad video

Removes a video from a Meta ad account's video library.  Meta's canonical `DELETE /{video_id}` fails with code 10 / subcode 1363055 for videos uploaded via `/act_X/advideos`, even with `ads_management`.  This endpoint uses the working account-scoped shape `DELETE /act_X/advideos?video_id=<id>` and returns Meta's `{success: true}` verbatim.  Deleting a video that lives in a different ad account, or that Meta has already removed, returns Meta's error verbatim as a 4xx. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
video_id = 'video_id_example' # String | Meta ad video id (numeric).
account_id = 'account_id_example' # String | Zernio SocialAccount id (posting or ads variant) used to resolve the Meta token.
ad_account_id = 'ad_account_id_example' # String | Meta ad account id (act_<n>) that owns the video.
opts = {
  stage: true # Boolean | Send true to store this write as a staged change instead of applying it. The response is `202` with the change, and POST /v1/ads/changes/{changeId}/confirm applies it later.
}

begin
  # Delete an ad video
  result = api_instance.delete_ad_video(video_id, account_id, ad_account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->delete_ad_video: #{e}"
end
```

#### Using the delete_ad_video_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DeleteAdVideo200Response>, Integer, Hash)> delete_ad_video_with_http_info(video_id, account_id, ad_account_id, opts)

```ruby
begin
  # Delete an ad video
  data, status_code, headers = api_instance.delete_ad_video_with_http_info(video_id, account_id, ad_account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DeleteAdVideo200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->delete_ad_video_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **video_id** | **String** | Meta ad video id (numeric). |  |
| **account_id** | **String** | Zernio SocialAccount id (posting or ads variant) used to resolve the Meta token. |  |
| **ad_account_id** | **String** | Meta ad account id (act_&lt;n&gt;) that owns the video. |  |
| **stage** | **Boolean** | Send true to store this write as a staged change instead of applying it. The response is &#x60;202&#x60; with the change, and POST /v1/ads/changes/{changeId}/confirm applies it later. | [optional] |

### Return type

[**DeleteAdVideo200Response**](DeleteAdVideo200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_partnership_ad_code

> <DeletePartnershipAdCode200Response> delete_partnership_ad_code(account_id, media_id)

Delete a partnership ad code

Deletes the partnership ad code of one of the creator's Instagram posts, so brands can no longer use it for new ads (private beta).  Requires instagram_branded_content_creator permission. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
account_id = 'account_id_example' # String | Zernio SocialAccount ID.
media_id = 'media_id_example' # String | Instagram media ID of one of the creator account posts.

begin
  # Delete a partnership ad code
  result = api_instance.delete_partnership_ad_code(account_id, media_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->delete_partnership_ad_code: #{e}"
end
```

#### Using the delete_partnership_ad_code_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DeletePartnershipAdCode200Response>, Integer, Hash)> delete_partnership_ad_code_with_http_info(account_id, media_id)

```ruby
begin
  # Delete a partnership ad code
  data, status_code, headers = api_instance.delete_partnership_ad_code_with_http_info(account_id, media_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DeletePartnershipAdCode200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->delete_partnership_ad_code_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | Zernio SocialAccount ID. |  |
| **media_id** | **String** | Instagram media ID of one of the creator account posts. |  |

### Return type

[**DeletePartnershipAdCode200Response**](DeletePartnershipAdCode200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## generate_ad_previews

> <GenerateAdPreviews200Response> generate_ad_previews(generate_ad_previews_request)

Render pre-create ad previews

Shows how a Meta creative will look in each placement before you create the ad, as embeddable previews.  Renders how a creative would look per placement BEFORE any ad exists. Provide exactly one creative source: `creativeSpec` renders via Meta's `/generatepreviews`, `existingCreativeId` via Meta's `/{creative_id}/previews`. Each preview is an HTML `<iframe>` snippet embeddable directly. Unknown `formats` values return Meta's 400 verbatim. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
generate_ad_previews_request = Zernio::GenerateAdPreviewsRequest.new({account_id: 'account_id_example', ad_account_id: 'ad_account_id_example'}) # GenerateAdPreviewsRequest | 

begin
  # Render pre-create ad previews
  result = api_instance.generate_ad_previews(generate_ad_previews_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->generate_ad_previews: #{e}"
end
```

#### Using the generate_ad_previews_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GenerateAdPreviews200Response>, Integer, Hash)> generate_ad_previews_with_http_info(generate_ad_previews_request)

```ruby
begin
  # Render pre-create ad previews
  data, status_code, headers = api_instance.generate_ad_previews_with_http_info(generate_ad_previews_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GenerateAdPreviews200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->generate_ad_previews_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **generate_ad_previews_request** | [**GenerateAdPreviewsRequest**](GenerateAdPreviewsRequest.md) |  |  |

### Return type

[**GenerateAdPreviews200Response**](GenerateAdPreviews200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## get_ad_creative

> <GetAdCreative200Response> get_ad_creative(creative_id, account_id, opts)

Creative details

Shows the details of one Meta creative, such as its content, status and thumbnail.  One creative's details, verbatim from Meta. `fields` is a raw-passthrough override of the default projection.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
creative_id = 'creative_id_example' # String | Platform creative id
account_id = 'account_id_example' # String | Zernio SocialAccount id (posting or ads variant) used to resolve the Meta token.
opts = {
  fields: 'id,name,status,object_story_spec{page_id,link_data{link,message}}', # String | Comma-separated Graph field override. Supports nested {} projections and Graph field modifiers, so a nested edge can be paged explicitly: without a .limit() modifier the expansion runs at the Meta default page size and the tail is dropped silently.
  thumbnail_width: 600, # Integer | Width in pixels of the `thumbnail_url` rendering, forwarded to Meta as `thumbnail_width`. Without it Meta returns a 64x64 thumbnail.
  thumbnail_height: 600 # Integer | Height in pixels of the `thumbnail_url` rendering, forwarded to Meta as `thumbnail_height`. Without it Meta returns a 64x64 thumbnail.
}

begin
  # Creative details
  result = api_instance.get_ad_creative(creative_id, account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->get_ad_creative: #{e}"
end
```

#### Using the get_ad_creative_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetAdCreative200Response>, Integer, Hash)> get_ad_creative_with_http_info(creative_id, account_id, opts)

```ruby
begin
  # Creative details
  data, status_code, headers = api_instance.get_ad_creative_with_http_info(creative_id, account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetAdCreative200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->get_ad_creative_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **creative_id** | **String** | Platform creative id |  |
| **account_id** | **String** | Zernio SocialAccount id (posting or ads variant) used to resolve the Meta token. |  |
| **fields** | **String** | Comma-separated Graph field override. Supports nested {} projections and Graph field modifiers, so a nested edge can be paged explicitly: without a .limit() modifier the expansion runs at the Meta default page size and the tail is dropped silently. | [optional] |
| **thumbnail_width** | **Integer** | Width in pixels of the &#x60;thumbnail_url&#x60; rendering, forwarded to Meta as &#x60;thumbnail_width&#x60;. Without it Meta returns a 64x64 thumbnail. | [optional] |
| **thumbnail_height** | **Integer** | Height in pixels of the &#x60;thumbnail_url&#x60; rendering, forwarded to Meta as &#x60;thumbnail_height&#x60;. Without it Meta returns a 64x64 thumbnail. | [optional] |

### Return type

[**GetAdCreative200Response**](GetAdCreative200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_ad_media

> <GetAdMedia200Response> get_ad_media(ad_id, opts)

Direct video and image URLs for an ad

Returns fresh, short-lived download links for every image and video a Meta ad uses, including the original media of a boosted Instagram post.  The direct signed URLs cover every video and image asset used by the ad's live creative, normalised across shapes:  - single image/video - carousel - Reels/Story (`object_story_spec.video_data`) - dynamic creative (`asset_feed_spec`)  Video items include Meta's poster thumbnail and the video's Meta id when available.  ### Boosted Instagram posts  Creatives with no image of their own return the original post's media: the image, the video with its cover as `thumbnailUrl`, or every child of a carousel post with `index`.  When the connection cannot read the Instagram post, the item is a 1080px rendering of the creative instead.  ### URL lifetime  This endpoint reads Meta live rather than the stored creative blob, because Meta's signed fbcdn URLs carry an `oe=<hex>` expiration (image_url ~24 h, video source ~12 d).  Treat URLs as short-lived: re-fetch this endpoint before serving or downloading assets instead of caching URLs beyond that window.  **Meta ads that are not synced yet.** Pass `accountId` with a Meta platform ad id that is not in Zernio's store to read its media live through that connection; the response carries `synced: false`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
ad_id = 'ad_id_example' # String | Zernio ad id (24-char hex) or platform ad id.
opts = {
  account_id: 'account_id_example' # String | Meta only. A Zernio connection id (Meta Ads or Facebook connection) used when `{adId}` is a Meta ad not in Zernio's synced store, e.g. an Ads Manager ad on an ad account reached only through a Facebook connection.  The ad is then read live from Meta through that connection, and the response carries `synced: false`. Ads Meta reports as DELETED are returned too, with their status.  Same rules as GET /v1/ads/campaigns/{campaignId}:  - Connection on a profile the API key cannot access: 404. - Ad on an ad account outside the connection's selected ad accounts: 403 `ad_account_not_selected`. - Id Meta cannot read through the connection, or not an ad (e.g. a campaign or ad set id): 404 `ad_not_found`. - Connection that is not Meta: 501.  Ignored when the ad is in the store (its own connection is used). Without it, an unsynced ad answers 404 `ad_not_found`. Writes (PUT, DELETE, status) still need the ad in the store. 
}

begin
  # Direct video and image URLs for an ad
  result = api_instance.get_ad_media(ad_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->get_ad_media: #{e}"
end
```

#### Using the get_ad_media_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetAdMedia200Response>, Integer, Hash)> get_ad_media_with_http_info(ad_id, opts)

```ruby
begin
  # Direct video and image URLs for an ad
  data, status_code, headers = api_instance.get_ad_media_with_http_info(ad_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetAdMedia200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->get_ad_media_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ad_id** | **String** | Zernio ad id (24-char hex) or platform ad id. |  |
| **account_id** | **String** | Meta only. A Zernio connection id (Meta Ads or Facebook connection) used when &#x60;{adId}&#x60; is a Meta ad not in Zernio&#39;s synced store, e.g. an Ads Manager ad on an ad account reached only through a Facebook connection.  The ad is then read live from Meta through that connection, and the response carries &#x60;synced: false&#x60;. Ads Meta reports as DELETED are returned too, with their status.  Same rules as GET /v1/ads/campaigns/{campaignId}:  - Connection on a profile the API key cannot access: 404. - Ad on an ad account outside the connection&#39;s selected ad accounts: 403 &#x60;ad_account_not_selected&#x60;. - Id Meta cannot read through the connection, or not an ad (e.g. a campaign or ad set id): 404 &#x60;ad_not_found&#x60;. - Connection that is not Meta: 501.  Ignored when the ad is in the store (its own connection is used). Without it, an unsynced ad answers 404 &#x60;ad_not_found&#x60;. Writes (PUT, DELETE, status) still need the ad in the store.  | [optional] |

### Return type

[**GetAdMedia200Response**](GetAdMedia200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_ad_previews

> <GetAdPreviews200Response> get_ad_previews(ad_id, opts)

Render previews of an existing ad

Shows how an existing Meta, LinkedIn, Pinterest or X ad looks, as embeddable previews.  Each preview's `html` is an `<iframe>` snippet you can embed directly. Each network renders it with its own preview API:  | Network | Platform API | `format` values | Notes | |---|---|---|---| | Meta | `/{ad_id}/previews` | the `formats` you ask for (Meta `ad_format`) | Unknown `formats` values return Meta's 400 verbatim. | | LinkedIn | `/rest/adPreviews` (`q=creative`) | `{placementName}_{contentPresentationType}`, e.g. `FEED_DESKTOP_WEBSITE`, `FEED_MOBILE_WEBSITE` | One preview per placement. The iframes expire after 3 hours. | | Pinterest | `/ad_accounts/{id}/ad_previews`, from the ad's Pin | `PIN` | `url` carries the preview page, which expires after 7 days. | | X | `/accounts/{id}/tweet_previews`, from the promoted post | `TWEET` | |  `formats` applies to Meta only; LinkedIn, Pinterest and X ignore it. Other ad networks (Google, TikTok, ...) answer 501.  **Meta ads that are not synced yet.** Pass `accountId` with a Meta platform ad id that is not in Zernio's store to render it live through that connection; the response carries `synced: false`. LinkedIn, Pinterest and X ads must be in Zernio's store. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
ad_id = 'ad_id_example' # String | Zernio ad id (24-char hex), or a numeric Meta, LinkedIn or Pinterest platform ad id. X ads take the Zernio id.
opts = {
  account_id: 'account_id_example', # String | Meta only. A Zernio connection id (Meta Ads or Facebook connection) used when `{adId}` is a Meta ad not in Zernio's synced store, e.g. an Ads Manager ad on an ad account reached only through a Facebook connection.  The ad is then read live from Meta through that connection, and the response carries `synced: false`. Ads Meta reports as DELETED are returned too, with their status.  Same rules as GET /v1/ads/campaigns/{campaignId}:  - Connection on a profile the API key cannot access: 404. - Ad on an ad account outside the connection's selected ad accounts: 403 `ad_account_not_selected`. - Id Meta cannot read through the connection, or not an ad (e.g. a campaign or ad set id): 404 `ad_not_found`. - Connection that is not Meta: 501.  Ignored when the ad is in the store (its own connection is used). Without it, an unsynced ad answers 404 `ad_not_found`. Writes (PUT, DELETE, status) still need the ad in the store. 
  formats: 'formats_example', # String | Meta only. Comma-separated Meta ad_format values (max 10), one preview per format. Defaults to DESKTOP_FEED_STANDARD.
  product_item_ids: 'product_item_ids_example' # String | Meta only. Comma-separated Meta catalog product item ids or `catalog_id:base64url(retailer_id)` values (max 50) to render in a catalog ad, forwarded as Meta's `product_item_ids`. Without it Meta picks products from the ad's product set.
}

begin
  # Render previews of an existing ad
  result = api_instance.get_ad_previews(ad_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->get_ad_previews: #{e}"
end
```

#### Using the get_ad_previews_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetAdPreviews200Response>, Integer, Hash)> get_ad_previews_with_http_info(ad_id, opts)

```ruby
begin
  # Render previews of an existing ad
  data, status_code, headers = api_instance.get_ad_previews_with_http_info(ad_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetAdPreviews200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->get_ad_previews_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ad_id** | **String** | Zernio ad id (24-char hex), or a numeric Meta, LinkedIn or Pinterest platform ad id. X ads take the Zernio id. |  |
| **account_id** | **String** | Meta only. A Zernio connection id (Meta Ads or Facebook connection) used when &#x60;{adId}&#x60; is a Meta ad not in Zernio&#39;s synced store, e.g. an Ads Manager ad on an ad account reached only through a Facebook connection.  The ad is then read live from Meta through that connection, and the response carries &#x60;synced: false&#x60;. Ads Meta reports as DELETED are returned too, with their status.  Same rules as GET /v1/ads/campaigns/{campaignId}:  - Connection on a profile the API key cannot access: 404. - Ad on an ad account outside the connection&#39;s selected ad accounts: 403 &#x60;ad_account_not_selected&#x60;. - Id Meta cannot read through the connection, or not an ad (e.g. a campaign or ad set id): 404 &#x60;ad_not_found&#x60;. - Connection that is not Meta: 501.  Ignored when the ad is in the store (its own connection is used). Without it, an unsynced ad answers 404 &#x60;ad_not_found&#x60;. Writes (PUT, DELETE, status) still need the ad in the store.  | [optional] |
| **formats** | **String** | Meta only. Comma-separated Meta ad_format values (max 10), one preview per format. Defaults to DESKTOP_FEED_STANDARD. | [optional] |
| **product_item_ids** | **String** | Meta only. Comma-separated Meta catalog product item ids or &#x60;catalog_id:base64url(retailer_id)&#x60; values (max 50) to render in a catalog ad, forwarded as Meta&#39;s &#x60;product_item_ids&#x60;. Without it Meta picks products from the ad&#39;s product set. | [optional] |

### Return type

[**GetAdPreviews200Response**](GetAdPreviews200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_ad_video_status

> <GetAdVideoStatus200Response> get_ad_video_status(video_id, account_id, ad_account_id)

Get ad video processing status

Checks whether an uploaded Meta ad video has finished processing and is ready to use in an ad.  Reads a video's processing state live from Meta (`GET /{video-id}?fields=status`). Poll this after `POST /v1/ads/videos` with `async: true` until `status` is `ready`; the video is only usable as `video.id` on the create endpoints from then on.  `status` is normalised: `ready`, `error` (Meta's `error` or `expired`), and `processing` for every other Meta state. `platformStatus` carries Meta's raw `video_status` and `processingProgress` Meta's 0-100 percentage when it reports one. Polling every 5 to 10 seconds is plenty.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
video_id = 'video_id_example' # String | Meta ad video id (numeric).
account_id = 'account_id_example' # String | Zernio SocialAccount id (posting or ads variant) used to resolve the Meta token.
ad_account_id = 'ad_account_id_example' # String | Meta ad account id (act_<n>) the video was uploaded to.

begin
  # Get ad video processing status
  result = api_instance.get_ad_video_status(video_id, account_id, ad_account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->get_ad_video_status: #{e}"
end
```

#### Using the get_ad_video_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetAdVideoStatus200Response>, Integer, Hash)> get_ad_video_status_with_http_info(video_id, account_id, ad_account_id)

```ruby
begin
  # Get ad video processing status
  data, status_code, headers = api_instance.get_ad_video_status_with_http_info(video_id, account_id, ad_account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetAdVideoStatus200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->get_ad_video_status_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **video_id** | **String** | Meta ad video id (numeric). |  |
| **account_id** | **String** | Zernio SocialAccount id (posting or ads variant) used to resolve the Meta token. |  |
| **ad_account_id** | **String** | Meta ad account id (act_&lt;n&gt;) the video was uploaded to. |  |

### Return type

[**GetAdVideoStatus200Response**](GetAdVideoStatus200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_ad_creatives

> <ListAdCreatives200Response> list_ad_creatives(account_id, ad_account_id, opts)

Creative library

Lists the creatives saved in a Meta ad account so you can reuse one in a new ad.  Lists the ad account's creative library (Meta's `/act_X/adcreatives`), rows returned verbatim. The default projection covers id, name, status, object type, thumbnail, object_story_spec / asset_feed_spec and url_tags; `fields` is a raw-passthrough override. Any creative id here is reusable on the create endpoints via `existingCreativeId`.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
account_id = 'account_id_example' # String | Zernio SocialAccount id (posting or ads variant) used to resolve the Meta token.
ad_account_id = 'ad_account_id_example' # String | Meta ad account id (act_<n>).
opts = {
  fields: 'id,name,status,object_story_spec{page_id,link_data{link,message}}', # String | Comma-separated Graph field override. Supports nested {} projections and Graph field modifiers, so a nested edge can be paged explicitly: without a .limit() modifier the expansion runs at the Meta default page size and the tail is dropped silently.
  limit: 56, # Integer | Rows per page
  after: 'after_example' # String | Cursor from paging.after of the previous page.
}

begin
  # Creative library
  result = api_instance.list_ad_creatives(account_id, ad_account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->list_ad_creatives: #{e}"
end
```

#### Using the list_ad_creatives_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListAdCreatives200Response>, Integer, Hash)> list_ad_creatives_with_http_info(account_id, ad_account_id, opts)

```ruby
begin
  # Creative library
  data, status_code, headers = api_instance.list_ad_creatives_with_http_info(account_id, ad_account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListAdCreatives200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->list_ad_creatives_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | Zernio SocialAccount id (posting or ads variant) used to resolve the Meta token. |  |
| **ad_account_id** | **String** | Meta ad account id (act_&lt;n&gt;). |  |
| **fields** | **String** | Comma-separated Graph field override. Supports nested {} projections and Graph field modifiers, so a nested edge can be paged explicitly: without a .limit() modifier the expansion runs at the Meta default page size and the tail is dropped silently. | [optional] |
| **limit** | **Integer** | Rows per page | [optional][default to 25] |
| **after** | **String** | Cursor from paging.after of the previous page. | [optional] |

### Return type

[**ListAdCreatives200Response**](ListAdCreatives200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_ad_images

> <ListAdImages200Response> list_ad_images(account_id, ad_account_id, opts)

Ad image library

Lists the images in a Meta ad account's library so you can reuse one in a creative.  Lists the ad account's image library (Meta's `/act_X/adimages`), rows returned verbatim. The default projection covers hash, url, name, dimensions and status; `fields` is a raw-passthrough override. Any `hash` here is reusable wherever Meta accepts `image_hash` (e.g. `imageHash` on POST /v1/ads/creatives).

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
account_id = 'account_id_example' # String | Zernio SocialAccount id (posting or ads variant) used to resolve the Meta token.
ad_account_id = 'ad_account_id_example' # String | Meta ad account id (act_<n>).
opts = {
  fields: 'hash,url,name,width,height,status', # String | Comma-separated Graph field override. Supports nested {} projections and Graph field modifiers, so a nested edge can be paged explicitly: without a .limit() modifier the expansion runs at the Meta default page size and the tail is dropped silently.
  limit: 56, # Integer | Rows per page
  after: 'after_example' # String | Cursor from paging.after of the previous page.
}

begin
  # Ad image library
  result = api_instance.list_ad_images(account_id, ad_account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->list_ad_images: #{e}"
end
```

#### Using the list_ad_images_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListAdImages200Response>, Integer, Hash)> list_ad_images_with_http_info(account_id, ad_account_id, opts)

```ruby
begin
  # Ad image library
  data, status_code, headers = api_instance.list_ad_images_with_http_info(account_id, ad_account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListAdImages200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->list_ad_images_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | Zernio SocialAccount id (posting or ads variant) used to resolve the Meta token. |  |
| **ad_account_id** | **String** | Meta ad account id (act_&lt;n&gt;). |  |
| **fields** | **String** | Comma-separated Graph field override. Supports nested {} projections and Graph field modifiers, so a nested edge can be paged explicitly: without a .limit() modifier the expansion runs at the Meta default page size and the tail is dropped silently. | [optional] |
| **limit** | **Integer** | Rows per page | [optional][default to 25] |
| **after** | **String** | Cursor from paging.after of the previous page. | [optional] |

### Return type

[**ListAdImages200Response**](ListAdImages200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_ad_videos

> <ListAdVideos200Response> list_ad_videos(account_id, ad_account_id, opts)

Ad video library

Lists the videos in a Meta ad account's library, including ones uploaded elsewhere, so you can reuse one across ads.  It lists the ad account's video library (Meta's `/act_X/advideos`), rows returned verbatim. The default projection covers id, title, status, poster frames, length and `source` (the playable MP4). `fields` is a raw-passthrough override.  Any `id` here is reusable as `video.id` on the create endpoints, so N ads that differ only in copy share one upload.  ### Previewing with `source`  `source` lets you PLAY a video before picking it, which a poster frame alone can't settle when several videos share a first frame.  It is a signed CDN URL that EXPIRES, so treat it as good for preview at selection time only. Never persist it; re-list to get a fresh one.  ### Videos uploaded elsewhere  This is the only way to reach a video uploaded OUTSIDE Zernio (Ads Manager, another tool). Videos we uploaded also come back as `creative.videoId` on GET /v1/ads.  ### Readiness and uploads  Meta transcodes asynchronously, so a row is only usable once `status.video_status` reads `ready`.  Upload a new video via POST /v1/ads/videos, or inline via `video.url` on POST /v1/ads/create. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
account_id = 'account_id_example' # String | Zernio SocialAccount id (posting or ads variant) used to resolve the Meta token.
ad_account_id = 'ad_account_id_example' # String | Meta ad account id (act_<n>).
opts = {
  fields: 'id,title,status,thumbnails,length', # String | Comma-separated Graph field override. Supports nested {} projections and Graph field modifiers, so a nested edge can be paged explicitly: without a .limit() modifier the expansion runs at the Meta default page size and the tail is dropped silently.
  limit: 56, # Integer | Rows per page
  after: 'after_example' # String | Cursor from paging.after of the previous page.
}

begin
  # Ad video library
  result = api_instance.list_ad_videos(account_id, ad_account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->list_ad_videos: #{e}"
end
```

#### Using the list_ad_videos_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListAdVideos200Response>, Integer, Hash)> list_ad_videos_with_http_info(account_id, ad_account_id, opts)

```ruby
begin
  # Ad video library
  data, status_code, headers = api_instance.list_ad_videos_with_http_info(account_id, ad_account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListAdVideos200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->list_ad_videos_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | Zernio SocialAccount id (posting or ads variant) used to resolve the Meta token. |  |
| **ad_account_id** | **String** | Meta ad account id (act_&lt;n&gt;). |  |
| **fields** | **String** | Comma-separated Graph field override. Supports nested {} projections and Graph field modifiers, so a nested edge can be paged explicitly: without a .limit() modifier the expansion runs at the Meta default page size and the tail is dropped silently. | [optional] |
| **limit** | **Integer** | Rows per page | [optional][default to 25] |
| **after** | **String** | Cursor from paging.after of the previous page. | [optional] |

### Return type

[**ListAdVideos200Response**](ListAdVideos200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_ads_tik_tok_identities

> <ListAdsTikTokIdentities200Response> list_ads_tik_tok_identities(account_id, ad_account_id)

List TikTok ad identities

Lists the identities an ad on this TikTok advertiser may run as (the profile shown on the ad):  - the advertiser's own TikTok accounts (TT_USER) - Business Center authorized accounts (BC_AUTH_TT) - custom brand identities (CUSTOMIZED_USER)  Pass the chosen `identityId` on POST /v1/ads/create or POST /v1/ads/boost. Spark-post identities (AUTH_CODE) are not listed; a Spark code creates its own. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
account_id = 'account_id_example' # String | A tiktok or tiktokads account ID
ad_account_id = 'ad_account_id_example' # String | TikTok advertiser ID

begin
  # List TikTok ad identities
  result = api_instance.list_ads_tik_tok_identities(account_id, ad_account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->list_ads_tik_tok_identities: #{e}"
end
```

#### Using the list_ads_tik_tok_identities_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListAdsTikTokIdentities200Response>, Integer, Hash)> list_ads_tik_tok_identities_with_http_info(account_id, ad_account_id)

```ruby
begin
  # List TikTok ad identities
  data, status_code, headers = api_instance.list_ads_tik_tok_identities_with_http_info(account_id, ad_account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListAdsTikTokIdentities200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->list_ads_tik_tok_identities_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | A tiktok or tiktokads account ID |  |
| **ad_account_id** | **String** | TikTok advertiser ID |  |

### Return type

[**ListAdsTikTokIdentities200Response**](ListAdsTikTokIdentities200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_partnership_ad_content

> <ListPartnershipAdContent200Response> list_partnership_ad_content(account_id, opts)

List partnership ad content

Lists a creator's Instagram posts you can run as Partnership Ads, looked up by creator or post link (private beta).  Lists creator Instagram posts available to the advertiser for Partnership Ads. Supply creatorUsername or postUrl. Requires instagram_branded_content_ads_brand permission and an advertiser Instagram Business Account whose Facebook Page belongs to a Meta business portfolio. Returns up to 50 posts. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
account_id = 'account_id_example' # String | Zernio SocialAccount ID.
opts = {
  creator_username: 'creator_username_example', # String | Creator username. Required unless postUrl is supplied.
  post_url: 'post_url_example', # String | Instagram post permalink. Required unless creatorUsername is supplied.
  only_allowlisted: true # Boolean | With creatorUsername, return only posts that are ready to run as ads. Ignored with postUrl.
}

begin
  # List partnership ad content
  result = api_instance.list_partnership_ad_content(account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->list_partnership_ad_content: #{e}"
end
```

#### Using the list_partnership_ad_content_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListPartnershipAdContent200Response>, Integer, Hash)> list_partnership_ad_content_with_http_info(account_id, opts)

```ruby
begin
  # List partnership ad content
  data, status_code, headers = api_instance.list_partnership_ad_content_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListPartnershipAdContent200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->list_partnership_ad_content_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | Zernio SocialAccount ID. |  |
| **creator_username** | **String** | Creator username. Required unless postUrl is supplied. | [optional] |
| **post_url** | **String** | Instagram post permalink. Required unless creatorUsername is supplied. | [optional] |
| **only_allowlisted** | **Boolean** | With creatorUsername, return only posts that are ready to run as ads. Ignored with postUrl. | [optional] |

### Return type

[**ListPartnershipAdContent200Response**](ListPartnershipAdContent200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_partnership_ad_permissions

> <ListPartnershipAdPermissions200Response> list_partnership_ad_permissions(account_id, opts)

List partnership permissions

Lists the creators who have granted, or have pending, permission for your Instagram account to run Partnership Ads with them (private beta).  Lists granted or pending creator permissions for the advertiser Instagram Business Account. Requires instagram_branded_content_ads_brand permission. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
account_id = 'account_id_example' # String | Zernio SocialAccount ID.
opts = {
  creator_username: 'creator_username_example' # String | Filter by creator username.
}

begin
  # List partnership permissions
  result = api_instance.list_partnership_ad_permissions(account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->list_partnership_ad_permissions: #{e}"
end
```

#### Using the list_partnership_ad_permissions_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListPartnershipAdPermissions200Response>, Integer, Hash)> list_partnership_ad_permissions_with_http_info(account_id, opts)

```ruby
begin
  # List partnership permissions
  data, status_code, headers = api_instance.list_partnership_ad_permissions_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListPartnershipAdPermissions200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->list_partnership_ad_permissions_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | Zernio SocialAccount ID. |  |
| **creator_username** | **String** | Filter by creator username. | [optional] |

### Return type

[**ListPartnershipAdPermissions200Response**](ListPartnershipAdPermissions200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_partnership_boost_access

> <ListPartnershipBoostAccess200Response> list_partnership_boost_access(account_id, media_id)

List brands allowed to boost a post

Lists the brands a creator allows to boost one of their branded content posts (private beta).  Brands come back as Instagram account IDs. Applies to posts that carry the paid partnership label. Requires instagram_branded_content_creator permission. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
account_id = 'account_id_example' # String | Zernio SocialAccount ID.
media_id = 'media_id_example' # String | Instagram media ID of one of the creator account posts.

begin
  # List brands allowed to boost a post
  result = api_instance.list_partnership_boost_access(account_id, media_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->list_partnership_boost_access: #{e}"
end
```

#### Using the list_partnership_boost_access_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListPartnershipBoostAccess200Response>, Integer, Hash)> list_partnership_boost_access_with_http_info(account_id, media_id)

```ruby
begin
  # List brands allowed to boost a post
  data, status_code, headers = api_instance.list_partnership_boost_access_with_http_info(account_id, media_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListPartnershipBoostAccess200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->list_partnership_boost_access_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | Zernio SocialAccount ID. |  |
| **media_id** | **String** | Instagram media ID of one of the creator account posts. |  |

### Return type

[**ListPartnershipBoostAccess200Response**](ListPartnershipBoostAccess200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_partnership_creator_posts

> <ListPartnershipCreatorPosts200Response> list_partnership_creator_posts(account_id)

List creator posts

Lists the latest posts of a creator's own Instagram account, to pick the one a brand may run as a Partnership Ad (private beta).  Returns up to 25 posts, newest first. Use a post id with the ad code and boost access endpoints. Requires instagram_branded_content_creator permission. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
account_id = 'account_id_example' # String | Zernio SocialAccount ID.

begin
  # List creator posts
  result = api_instance.list_partnership_creator_posts(account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->list_partnership_creator_posts: #{e}"
end
```

#### Using the list_partnership_creator_posts_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListPartnershipCreatorPosts200Response>, Integer, Hash)> list_partnership_creator_posts_with_http_info(account_id)

```ruby
begin
  # List creator posts
  data, status_code, headers = api_instance.list_partnership_creator_posts_with_http_info(account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListPartnershipCreatorPosts200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->list_partnership_creator_posts_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | Zernio SocialAccount ID. |  |

### Return type

[**ListPartnershipCreatorPosts200Response**](ListPartnershipCreatorPosts200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## remove_partnership_approved_creator

> <ApprovePartnershipCreator201Response> remove_partnership_approved_creator(account_id, creator_username)

Remove an approved creator

Removes a creator from your Instagram account's approved creators list (private beta).  Requires instagram_branded_content_brand permission. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
account_id = 'account_id_example' # String | Zernio SocialAccount ID.
creator_username = 'creator_username_example' # String | Username of the creator to remove.

begin
  # Remove an approved creator
  result = api_instance.remove_partnership_approved_creator(account_id, creator_username)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->remove_partnership_approved_creator: #{e}"
end
```

#### Using the remove_partnership_approved_creator_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ApprovePartnershipCreator201Response>, Integer, Hash)> remove_partnership_approved_creator_with_http_info(account_id, creator_username)

```ruby
begin
  # Remove an approved creator
  data, status_code, headers = api_instance.remove_partnership_approved_creator_with_http_info(account_id, creator_username)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ApprovePartnershipCreator201Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->remove_partnership_approved_creator_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | Zernio SocialAccount ID. |  |
| **creator_username** | **String** | Username of the creator to remove. |  |

### Return type

[**ApprovePartnershipCreator201Response**](ApprovePartnershipCreator201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## set_partnership_ad_permission

> <SetPartnershipAdPermission200Response> set_partnership_ad_permission(set_partnership_ad_permission_request)

Set partnership permission

Asks a creator for permission to run Partnership Ads with their content, or revokes it (private beta).  Requests permission from a creator or revokes it when revoke is true. Requests require the creator to approve in Instagram. Requires instagram_branded_content_ads_brand permission. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
set_partnership_ad_permission_request = Zernio::SetPartnershipAdPermissionRequest.new({account_id: 'account_id_example', creator_username: 'creator_username_example'}) # SetPartnershipAdPermissionRequest | 

begin
  # Set partnership permission
  result = api_instance.set_partnership_ad_permission(set_partnership_ad_permission_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->set_partnership_ad_permission: #{e}"
end
```

#### Using the set_partnership_ad_permission_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SetPartnershipAdPermission200Response>, Integer, Hash)> set_partnership_ad_permission_with_http_info(set_partnership_ad_permission_request)

```ruby
begin
  # Set partnership permission
  data, status_code, headers = api_instance.set_partnership_ad_permission_with_http_info(set_partnership_ad_permission_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SetPartnershipAdPermission200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->set_partnership_ad_permission_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **set_partnership_ad_permission_request** | [**SetPartnershipAdPermissionRequest**](SetPartnershipAdPermissionRequest.md) |  |  |

### Return type

[**SetPartnershipAdPermission200Response**](SetPartnershipAdPermission200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## set_partnership_boost_access

> <SetPartnershipBoostAccess200Response> set_partnership_boost_access(set_partnership_boost_access_request)

Allow or stop a brand boosting a post

Lets a creator allow a brand to boost one of their branded content posts, or withdraw that (private beta).  Applies to posts that carry the paid partnership label. Requires instagram_branded_content_creator permission. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
set_partnership_boost_access_request = Zernio::SetPartnershipBoostAccessRequest.new({account_id: 'account_id_example', media_id: 'media_id_example', brand_username: 'brand_username_example', allowed: false}) # SetPartnershipBoostAccessRequest | 

begin
  # Allow or stop a brand boosting a post
  result = api_instance.set_partnership_boost_access(set_partnership_boost_access_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->set_partnership_boost_access: #{e}"
end
```

#### Using the set_partnership_boost_access_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SetPartnershipBoostAccess200Response>, Integer, Hash)> set_partnership_boost_access_with_http_info(set_partnership_boost_access_request)

```ruby
begin
  # Allow or stop a brand boosting a post
  data, status_code, headers = api_instance.set_partnership_boost_access_with_http_info(set_partnership_boost_access_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SetPartnershipBoostAccess200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->set_partnership_boost_access_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **set_partnership_boost_access_request** | [**SetPartnershipBoostAccessRequest**](SetPartnershipBoostAccessRequest.md) |  |  |

### Return type

[**SetPartnershipBoostAccess200Response**](SetPartnershipBoostAccess200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_ad_creative

> <UpdateAdCreative200Response> update_ad_creative(creative_id, update_ad_creative_request)

Rename a creative

Renames a Meta creative (Meta does not allow other changes, so make a new creative to change its content).  Creatives are immutable on Meta beyond `name`. For content changes create a new creative (POST /v1/ads/creatives) and swap it onto the ad (PUT /v1/ads/{adId} with `creative`). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
creative_id = 'creative_id_example' # String | Platform creative id
update_ad_creative_request = Zernio::UpdateAdCreativeRequest.new({account_id: 'account_id_example', name: 'name_example'}) # UpdateAdCreativeRequest | 

begin
  # Rename a creative
  result = api_instance.update_ad_creative(creative_id, update_ad_creative_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->update_ad_creative: #{e}"
end
```

#### Using the update_ad_creative_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateAdCreative200Response>, Integer, Hash)> update_ad_creative_with_http_info(creative_id, update_ad_creative_request)

```ruby
begin
  # Rename a creative
  data, status_code, headers = api_instance.update_ad_creative_with_http_info(creative_id, update_ad_creative_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateAdCreative200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->update_ad_creative_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **creative_id** | **String** | Platform creative id |  |
| **update_ad_creative_request** | [**UpdateAdCreativeRequest**](UpdateAdCreativeRequest.md) |  |  |

### Return type

[**UpdateAdCreative200Response**](UpdateAdCreative200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## upload_ad_image

> <UploadAdImage201Response> upload_ad_image(upload_ad_image_request)

Upload an ad image from base64

Uploads an image file to a Meta ad account's library, for creatives that are not hosted at a public URL.  Returns the image `hash` (Meta's identifier for the asset) and the Meta-hosted `url`, which can be used directly as `imageUrl` on the create endpoints. Max 30 MB decoded. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
upload_ad_image_request = Zernio::UploadAdImageRequest.new({account_id: 'account_id_example', ad_account_id: 'ad_account_id_example', image_base64: 'image_base64_example'}) # UploadAdImageRequest | 

begin
  # Upload an ad image from base64
  result = api_instance.upload_ad_image(upload_ad_image_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->upload_ad_image: #{e}"
end
```

#### Using the upload_ad_image_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UploadAdImage201Response>, Integer, Hash)> upload_ad_image_with_http_info(upload_ad_image_request)

```ruby
begin
  # Upload an ad image from base64
  data, status_code, headers = api_instance.upload_ad_image_with_http_info(upload_ad_image_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UploadAdImage201Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->upload_ad_image_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **upload_ad_image_request** | [**UploadAdImageRequest**](UploadAdImageRequest.md) |  |  |

### Return type

[**UploadAdImage201Response**](UploadAdImage201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## upload_ad_video

> <UploadAdVideo201Response> upload_ad_video(upload_ad_video_request)

Upload an ad video

Uploads a video to a Meta ad account from a URL or file, so you can preview it or use it in ads before any ad exists.  This is a standalone ad-video upload (parallel to POST /v1/ads/images). A video creative can then be rendered via POST /v1/ads/preview or attached via `video.id` on POST /v1/ads/create before an ad exists.  ### Input  Exactly one is required:  - `videoUrl`: an https URL we download server-side (SSRF-guarded). - `videoBase64`: raw bytes. Capped by Vercel's body limit, around 4.5 MB payload in practice, so larger videos must come via `videoUrl`.  ### Response  Returns the Meta `video.id` (reusable wherever `video.id` is accepted) plus Meta's auto-generated poster URL when available.  By default the endpoint waits until Meta reports the video ready and answers 201. Chunked upload + transcode can take minutes; the handler runs up to 800 s.  A `videoUrl` file over 500 MB always answers 202 with `video.status: processing` as soon as Meta opens the upload session. The bytes are sent after the response, as in async mode, and the `ad.video.processed` webhook fires when it ends.  Sending a large file can take far longer than 800 s: Zernio sends it in background steps that resume where the previous one stopped, up to about 100 minutes. The host serving `videoUrl` must keep the file unchanged until then.  Sending the same `videoUrl` to the same ad account again from the same user while it uploads, or within 30 minutes after, answers 202 with the same video id instead of uploading a second copy.  A re-send in the few seconds while the first one opens its upload session answers 409: retry it.  When the transfer leaves too little of that time for Meta to finish processing, the endpoint answers 202 with `video.status: processing` and the video id instead of timing out. Then poll `GET /v1/ads/videos/{videoId}` until `status` is `ready`. No `ad.video.processed` webhook fires for that case.  ### Async mode  Send `async: true` to get a 202 with `video.status: processing`: for `videoUrl` as soon as Meta opens the upload session, before the bytes are sent; for `videoBase64` once Meta has the bytes. Then either:  - poll `GET /v1/ads/videos/{videoId}` until `status` is `ready`, or - subscribe to the `ad.video.processed` webhook. It also fires with `video.status: error` when sending the bytes fails; Zernio then deletes the partial video.  A create call that references the video while it is still processing waits up to 30 s, then answers 409 `invalid_resource_state` naming the status endpoint. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdCreativesApi.new
upload_ad_video_request = Zernio::UploadAdVideoRequest.new({account_id: 'account_id_example', ad_account_id: 'ad_account_id_example'}) # UploadAdVideoRequest | 

begin
  # Upload an ad video
  result = api_instance.upload_ad_video(upload_ad_video_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->upload_ad_video: #{e}"
end
```

#### Using the upload_ad_video_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UploadAdVideo201Response>, Integer, Hash)> upload_ad_video_with_http_info(upload_ad_video_request)

```ruby
begin
  # Upload an ad video
  data, status_code, headers = api_instance.upload_ad_video_with_http_info(upload_ad_video_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UploadAdVideo201Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdCreativesApi->upload_ad_video_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **upload_ad_video_request** | [**UploadAdVideoRequest**](UploadAdVideoRequest.md) |  |  |

### Return type

[**UploadAdVideo201Response**](UploadAdVideo201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

