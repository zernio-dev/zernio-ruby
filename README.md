# zernio-sdk

Use [API v2](#api-v2) for new integrations.

## Installation

Install via RubyGems:

```bash
gem install zernio-sdk
```

Or add it to your Gemfile:

```ruby
gem "zernio-sdk"
```

The legacy `late-sdk` gem is still published for backwards compatibility and exposes the same API (`Late = Zernio`).

## API v2

Set the `ZERNIO_API_KEY` environment variable to your API key. Both versions use the same key. The v2 client is available as `Zernio::V2` or `ZernioV2`.

`require 'zernio-sdk'` loads both clients. `require 'zernio/v2'` loads only v2.

### Create the client

```ruby
require 'zernio/v2'

zernio = Zernio::V2::Client.new(api_key: ENV.fetch('ZERNIO_API_KEY'))
```

The client defaults to `https://api.zernio.com/v2` with a 60-second timeout. Set `base_url:` or `timeout:` (in seconds) to override these defaults. Requests include `Authorization: Bearer <key>` and the user agent `zernio-ruby/<version> (v2)`.

Use `zernio.accounts`, `zernio.posts`, `zernio.profiles` or `zernio.whats_app` to access those APIs.

### List with a cursor

```ruby
page = zernio.accounts.list_accounts(limit: 50)
page.data.each { |account| puts account.id }
next_page = zernio.accounts.list_accounts(limit: 50, cursor: page.pagination.next_cursor) if page.pagination.has_more

# Alternatively, start from the first page and print every account ID.
zernio.each_item { |cursor| zernio.accounts.list_accounts(limit: 100, cursor: cursor) }.each do |account|
  puts account.id
end
```

`each_item` returns a lazy `Enumerator` that follows `pagination.nextCursor` while `hasMore` is true.

### Writes and idempotency keys

This creates a profile. Choose a name unique to your team and a new idempotency key for each profile. To retry the same request after a timeout, reuse both the key and the body.

```ruby
profile = zernio.profiles.create_profile({ name: 'Acme' }, idempotency_key: 'acme-profile-1')
```

If you omit `idempotency_key:`, the client generates a new UUID v4 for each call that requires an `Idempotency-Key` header. Repeating the call then counts as a new write.

### Errors

The client raises `Zernio::V2::ZernioV2Error` on an HTTP error. This example looks up a sample ID outside your workspace to show how to handle a 404.

```ruby
begin
  zernio.profiles.get_profile('000000000000000000000000')
rescue Zernio::V2::ZernioV2Error => e
  puts e.status
  puts e.code
  puts e.type
  puts e.message
  puts e.request_id
  puts 'Try again later' if e.retryable?
end
```

The error also exposes `param`, `issues`, `accepted`, `details` and `doc_url`. For a timeout or an unreachable host, the same class reports status `0`, type `connection_error` and code `timeout` or `network_error`. For these connection errors, `retryable?` is true on a GET or a write that requires an idempotency key and uses one you supplied.

The client rejects `zernio.accounts.list_accounts(limit: 500)` with `ArgumentError` before sending a request. The maximum is 100.

<a name="getting-started"></a>

## Getting started with API v1

Existing v1 code continues to work with `require 'zernio-sdk'`. See the [v1 setup and key creation example](docs/APIKeysApi.md#create_api_key) or browse the endpoints below.

<a name="documentation-for-api-endpoints"></a>

## API v1 endpoints

All URIs are relative to *https://zernio.com/api*

Class | Method | HTTP request | Description
------------ | ------------- | ------------- | -------------
*Zernio::APIKeysApi* | [**create_api_key**](docs/APIKeysApi.md#create_api_key) | **POST** /v1/api-keys | Create key
*Zernio::APIKeysApi* | [**delete_api_key**](docs/APIKeysApi.md#delete_api_key) | **DELETE** /v1/api-keys/{keyId} | Delete key
*Zernio::APIKeysApi* | [**list_api_keys**](docs/APIKeysApi.md#list_api_keys) | **GET** /v1/api-keys | List keys
*Zernio::APIKeysApi* | [**verify_credential**](docs/APIKeysApi.md#verify_credential) | **GET** /v1/auth/verify | Verify credential
*Zernio::AccountGroupsApi* | [**create_account_group**](docs/AccountGroupsApi.md#create_account_group) | **POST** /v1/account-groups | Create group
*Zernio::AccountGroupsApi* | [**delete_account_group**](docs/AccountGroupsApi.md#delete_account_group) | **DELETE** /v1/account-groups/{groupId} | Delete group
*Zernio::AccountGroupsApi* | [**list_account_groups**](docs/AccountGroupsApi.md#list_account_groups) | **GET** /v1/account-groups | List groups
*Zernio::AccountGroupsApi* | [**update_account_group**](docs/AccountGroupsApi.md#update_account_group) | **PUT** /v1/account-groups/{groupId} | Update group
*Zernio::AccountSettingsApi* | [**block_facebook_user**](docs/AccountSettingsApi.md#block_facebook_user) | **POST** /v1/accounts/{accountId}/facebook-blocked-users | Block a person on a Facebook Page
*Zernio::AccountSettingsApi* | [**delete_instagram_ice_breakers**](docs/AccountSettingsApi.md#delete_instagram_ice_breakers) | **DELETE** /v1/accounts/{accountId}/instagram-ice-breakers | Delete IG ice breakers
*Zernio::AccountSettingsApi* | [**delete_messenger_get_started**](docs/AccountSettingsApi.md#delete_messenger_get_started) | **DELETE** /v1/accounts/{accountId}/messenger-get-started | Delete FB Get Started button
*Zernio::AccountSettingsApi* | [**delete_messenger_greeting**](docs/AccountSettingsApi.md#delete_messenger_greeting) | **DELETE** /v1/accounts/{accountId}/messenger-greeting | Delete FB greeting text
*Zernio::AccountSettingsApi* | [**delete_messenger_ice_breakers**](docs/AccountSettingsApi.md#delete_messenger_ice_breakers) | **DELETE** /v1/accounts/{accountId}/messenger-ice-breakers | Delete FB ice breakers
*Zernio::AccountSettingsApi* | [**delete_messenger_menu**](docs/AccountSettingsApi.md#delete_messenger_menu) | **DELETE** /v1/accounts/{accountId}/messenger-menu | Delete persistent menu
*Zernio::AccountSettingsApi* | [**delete_telegram_commands**](docs/AccountSettingsApi.md#delete_telegram_commands) | **DELETE** /v1/accounts/{accountId}/telegram-commands | Delete TG bot commands
*Zernio::AccountSettingsApi* | [**get_facebook_page_images**](docs/AccountSettingsApi.md#get_facebook_page_images) | **GET** /v1/accounts/{accountId}/facebook-page-images | Get a Facebook Page's profile picture and cover
*Zernio::AccountSettingsApi* | [**get_facebook_page_info**](docs/AccountSettingsApi.md#get_facebook_page_info) | **GET** /v1/accounts/{accountId}/facebook-page-info | Get a Facebook Page's public info
*Zernio::AccountSettingsApi* | [**get_instagram_ice_breakers**](docs/AccountSettingsApi.md#get_instagram_ice_breakers) | **GET** /v1/accounts/{accountId}/instagram-ice-breakers | Get IG ice breakers
*Zernio::AccountSettingsApi* | [**get_messenger_get_started**](docs/AccountSettingsApi.md#get_messenger_get_started) | **GET** /v1/accounts/{accountId}/messenger-get-started | Get FB Get Started button
*Zernio::AccountSettingsApi* | [**get_messenger_greeting**](docs/AccountSettingsApi.md#get_messenger_greeting) | **GET** /v1/accounts/{accountId}/messenger-greeting | Get FB greeting text
*Zernio::AccountSettingsApi* | [**get_messenger_ice_breakers**](docs/AccountSettingsApi.md#get_messenger_ice_breakers) | **GET** /v1/accounts/{accountId}/messenger-ice-breakers | Get FB ice breakers
*Zernio::AccountSettingsApi* | [**get_messenger_menu**](docs/AccountSettingsApi.md#get_messenger_menu) | **GET** /v1/accounts/{accountId}/messenger-menu | Get persistent menu
*Zernio::AccountSettingsApi* | [**get_telegram_commands**](docs/AccountSettingsApi.md#get_telegram_commands) | **GET** /v1/accounts/{accountId}/telegram-commands | Get TG bot commands
*Zernio::AccountSettingsApi* | [**get_wechat_server_config**](docs/AccountSettingsApi.md#get_wechat_server_config) | **GET** /v1/accounts/{accountId}/wechat-server-config | Get WeChat server config
*Zernio::AccountSettingsApi* | [**list_facebook_albums**](docs/AccountSettingsApi.md#list_facebook_albums) | **GET** /v1/accounts/{accountId}/facebook-albums | List a Facebook Page's photo albums
*Zernio::AccountSettingsApi* | [**list_facebook_blocked_users**](docs/AccountSettingsApi.md#list_facebook_blocked_users) | **GET** /v1/accounts/{accountId}/facebook-blocked-users | List the people blocked on a Facebook Page
*Zernio::AccountSettingsApi* | [**set_instagram_ice_breakers**](docs/AccountSettingsApi.md#set_instagram_ice_breakers) | **PUT** /v1/accounts/{accountId}/instagram-ice-breakers | Set IG ice breakers
*Zernio::AccountSettingsApi* | [**set_messenger_get_started**](docs/AccountSettingsApi.md#set_messenger_get_started) | **PUT** /v1/accounts/{accountId}/messenger-get-started | Set FB Get Started button
*Zernio::AccountSettingsApi* | [**set_messenger_greeting**](docs/AccountSettingsApi.md#set_messenger_greeting) | **PUT** /v1/accounts/{accountId}/messenger-greeting | Set FB greeting text
*Zernio::AccountSettingsApi* | [**set_messenger_ice_breakers**](docs/AccountSettingsApi.md#set_messenger_ice_breakers) | **PUT** /v1/accounts/{accountId}/messenger-ice-breakers | Set FB ice breakers
*Zernio::AccountSettingsApi* | [**set_messenger_menu**](docs/AccountSettingsApi.md#set_messenger_menu) | **PUT** /v1/accounts/{accountId}/messenger-menu | Set persistent menu
*Zernio::AccountSettingsApi* | [**set_telegram_commands**](docs/AccountSettingsApi.md#set_telegram_commands) | **PUT** /v1/accounts/{accountId}/telegram-commands | Set TG bot commands
*Zernio::AccountSettingsApi* | [**unblock_facebook_user**](docs/AccountSettingsApi.md#unblock_facebook_user) | **DELETE** /v1/accounts/{accountId}/facebook-blocked-users | Unblock a person on a Facebook Page
*Zernio::AccountSettingsApi* | [**update_facebook_page_images**](docs/AccountSettingsApi.md#update_facebook_page_images) | **PATCH** /v1/accounts/{accountId}/facebook-page-images | Set a Facebook Page's profile picture or cover
*Zernio::AccountSettingsApi* | [**update_facebook_page_info**](docs/AccountSettingsApi.md#update_facebook_page_info) | **PATCH** /v1/accounts/{accountId}/facebook-page-info | Update a Facebook Page's public info
*Zernio::AccountsApi* | [**delete_account**](docs/AccountsApi.md#delete_account) | **DELETE** /v1/accounts/{accountId} | Disconnect account
*Zernio::AccountsApi* | [**get_account**](docs/AccountsApi.md#get_account) | **GET** /v1/accounts/{accountId} | Get account
*Zernio::AccountsApi* | [**get_account_health**](docs/AccountsApi.md#get_account_health) | **GET** /v1/accounts/{accountId}/health | Check account health
*Zernio::AccountsApi* | [**get_account_posts**](docs/AccountsApi.md#get_account_posts) | **GET** /v1/accounts/{accountId}/posts | List posts published on the platform
*Zernio::AccountsApi* | [**get_all_accounts_health**](docs/AccountsApi.md#get_all_accounts_health) | **GET** /v1/accounts/health | Check accounts health
*Zernio::AccountsApi* | [**get_bluesky_settings**](docs/AccountsApi.md#get_bluesky_settings) | **GET** /v1/accounts/{accountId}/bluesky-settings | Get Bluesky account settings
*Zernio::AccountsApi* | [**get_chargebee_settings**](docs/AccountsApi.md#get_chargebee_settings) | **GET** /v1/accounts/{accountId}/chargebee-settings | Get Chargebee sales settings
*Zernio::AccountsApi* | [**get_follower_stats**](docs/AccountsApi.md#get_follower_stats) | **GET** /v1/accounts/follower-stats | Get follower stats
*Zernio::AccountsApi* | [**get_gohighlevel_funnel_tracking**](docs/AccountsApi.md#get_gohighlevel_funnel_tracking) | **GET** /v1/accounts/{accountId}/gohighlevel-funnel-tracking | Get LeadConnector funnel tracking
*Zernio::AccountsApi* | [**get_gohighlevel_settings**](docs/AccountsApi.md#get_gohighlevel_settings) | **GET** /v1/accounts/{accountId}/gohighlevel-settings | Get LeadConnector account settings
*Zernio::AccountsApi* | [**get_hub_spot_settings**](docs/AccountsApi.md#get_hub_spot_settings) | **GET** /v1/accounts/{accountId}/hubspot-settings | Get HubSpot account settings
*Zernio::AccountsApi* | [**get_instagram_follow_status**](docs/AccountsApi.md#get_instagram_follow_status) | **GET** /v1/accounts/{accountId}/follow-status/{userId} | Check whether an Instagram user follows the account
*Zernio::AccountsApi* | [**get_paddle_settings**](docs/AccountsApi.md#get_paddle_settings) | **GET** /v1/accounts/{accountId}/paddle-settings | Get Paddle sales settings
*Zernio::AccountsApi* | [**get_salesforce_settings**](docs/AccountsApi.md#get_salesforce_settings) | **GET** /v1/accounts/{accountId}/salesforce-settings | Get Salesforce account settings
*Zernio::AccountsApi* | [**get_slack_settings**](docs/AccountsApi.md#get_slack_settings) | **GET** /v1/accounts/{accountId}/slack-settings | Get Slack account settings
*Zernio::AccountsApi* | [**get_store_settings**](docs/AccountsApi.md#get_store_settings) | **GET** /v1/accounts/{accountId}/store-settings | Get Shopify or WooCommerce store settings
*Zernio::AccountsApi* | [**get_stripe_settings**](docs/AccountsApi.md#get_stripe_settings) | **GET** /v1/accounts/{accountId}/stripe-settings | Get Stripe account settings
*Zernio::AccountsApi* | [**get_tik_tok_creator_info**](docs/AccountsApi.md#get_tik_tok_creator_info) | **GET** /v1/accounts/{accountId}/tiktok/creator-info | Get TikTok creator info
*Zernio::AccountsApi* | [**get_whop_settings**](docs/AccountsApi.md#get_whop_settings) | **GET** /v1/accounts/{accountId}/whop-settings | Get Whop sales settings
*Zernio::AccountsApi* | [**grant_business_partner**](docs/AccountsApi.md#grant_business_partner) | **POST** /v1/accounts/{accountId}/business-partners | Share the Page with a partner business
*Zernio::AccountsApi* | [**list_accounts**](docs/AccountsApi.md#list_accounts) | **GET** /v1/accounts | List accounts
*Zernio::AccountsApi* | [**list_business_partners**](docs/AccountsApi.md#list_business_partners) | **GET** /v1/accounts/{accountId}/business-partners | List partner businesses of the Page
*Zernio::AccountsApi* | [**list_gohighlevel_audience_syncs**](docs/AccountsApi.md#list_gohighlevel_audience_syncs) | **GET** /v1/accounts/{accountId}/gohighlevel-audiences | List LeadConnector tag audience syncs
*Zernio::AccountsApi* | [**list_hub_spot_contact_properties**](docs/AccountsApi.md#list_hub_spot_contact_properties) | **GET** /v1/accounts/{accountId}/hubspot-settings/contact-properties | List HubSpot contact properties
*Zernio::AccountsApi* | [**list_tik_tok_commercial_music**](docs/AccountsApi.md#list_tik_tok_commercial_music) | **GET** /v1/accounts/{accountId}/tiktok/commercial-music | List trending commercial music
*Zernio::AccountsApi* | [**move_account_to_profile**](docs/AccountsApi.md#move_account_to_profile) | **PATCH** /v1/accounts/{accountId} | Move account to another profile
*Zernio::AccountsApi* | [**revoke_business_partner**](docs/AccountsApi.md#revoke_business_partner) | **DELETE** /v1/accounts/{accountId}/business-partners | Revoke a partner business from the Page
*Zernio::AccountsApi* | [**search_tik_tok_locations**](docs/AccountsApi.md#search_tik_tok_locations) | **GET** /v1/accounts/{accountId}/tiktok/locations | Search TikTok location tags
*Zernio::AccountsApi* | [**send_gohighlevel_past_won_deals**](docs/AccountsApi.md#send_gohighlevel_past_won_deals) | **POST** /v1/accounts/{accountId}/gohighlevel-won-deals-backfill | Send past LeadConnector won deals as conversions
*Zernio::AccountsApi* | [**start_gohighlevel_audience_sync**](docs/AccountsApi.md#start_gohighlevel_audience_sync) | **POST** /v1/accounts/{accountId}/gohighlevel-audiences | Sync a LeadConnector tag to ad audiences
*Zernio::AccountsApi* | [**stop_gohighlevel_audience_sync**](docs/AccountsApi.md#stop_gohighlevel_audience_sync) | **DELETE** /v1/accounts/{accountId}/gohighlevel-audiences/{syncId} | Stop a LeadConnector tag audience sync
*Zernio::AccountsApi* | [**update_account**](docs/AccountsApi.md#update_account) | **PUT** /v1/accounts/{accountId} | Update account
*Zernio::AccountsApi* | [**update_bluesky_settings**](docs/AccountsApi.md#update_bluesky_settings) | **PATCH** /v1/accounts/{accountId}/bluesky-settings | Update Bluesky account settings
*Zernio::AccountsApi* | [**update_chargebee_settings**](docs/AccountsApi.md#update_chargebee_settings) | **PATCH** /v1/accounts/{accountId}/chargebee-settings | Update Chargebee sales settings
*Zernio::AccountsApi* | [**update_gohighlevel_settings**](docs/AccountsApi.md#update_gohighlevel_settings) | **PATCH** /v1/accounts/{accountId}/gohighlevel-settings | Update LeadConnector account settings
*Zernio::AccountsApi* | [**update_hub_spot_settings**](docs/AccountsApi.md#update_hub_spot_settings) | **PATCH** /v1/accounts/{accountId}/hubspot-settings | Update HubSpot account settings
*Zernio::AccountsApi* | [**update_paddle_settings**](docs/AccountsApi.md#update_paddle_settings) | **PATCH** /v1/accounts/{accountId}/paddle-settings | Update Paddle sales settings
*Zernio::AccountsApi* | [**update_salesforce_settings**](docs/AccountsApi.md#update_salesforce_settings) | **PATCH** /v1/accounts/{accountId}/salesforce-settings | Update Salesforce account settings
*Zernio::AccountsApi* | [**update_slack_settings**](docs/AccountsApi.md#update_slack_settings) | **PATCH** /v1/accounts/{accountId}/slack-settings | Update Slack account settings
*Zernio::AccountsApi* | [**update_store_settings**](docs/AccountsApi.md#update_store_settings) | **PATCH** /v1/accounts/{accountId}/store-settings | Update Shopify or WooCommerce store settings
*Zernio::AccountsApi* | [**update_stripe_settings**](docs/AccountsApi.md#update_stripe_settings) | **PATCH** /v1/accounts/{accountId}/stripe-settings | Update Stripe account settings
*Zernio::AccountsApi* | [**update_whop_settings**](docs/AccountsApi.md#update_whop_settings) | **PATCH** /v1/accounts/{accountId}/whop-settings | Update Whop sales settings
*Zernio::AccountsApi* | [**verify_gohighlevel_funnel_tracking**](docs/AccountsApi.md#verify_gohighlevel_funnel_tracking) | **POST** /v1/accounts/{accountId}/gohighlevel-funnel-tracking/verify | Check the Zernio tag on a LeadConnector funnel page
*Zernio::AdAccountsApi* | [**add_account_call_assets**](docs/AdAccountsApi.md#add_account_call_assets) | **POST** /v1/ads/accounts/call-assets | Add account call assets
*Zernio::AdAccountsApi* | [**add_account_callouts**](docs/AdAccountsApi.md#add_account_callouts) | **POST** /v1/ads/accounts/callouts | Add account callouts
*Zernio::AdAccountsApi* | [**add_account_sitelinks**](docs/AdAccountsApi.md#add_account_sitelinks) | **POST** /v1/ads/accounts/sitelinks | Add account sitelinks
*Zernio::AdAccountsApi* | [**add_account_structured_snippets**](docs/AdAccountsApi.md#add_account_structured_snippets) | **POST** /v1/ads/accounts/structured-snippets | Add account snippets
*Zernio::AdAccountsApi* | [**answer_managed_ads_info_request**](docs/AdAccountsApi.md#answer_managed_ads_info_request) | **POST** /v1/ads/managed/enrollment/info-answer | Answer the review's request for a detail
*Zernio::AdAccountsApi* | [**ask_managed_ads_owner**](docs/AdAccountsApi.md#ask_managed_ads_owner) | **POST** /v1/ads/managed/enrollment/ask-owner | Ask an owner to finish the application
*Zernio::AdAccountsApi* | [**assign_ad_account_user**](docs/AdAccountsApi.md#assign_ad_account_user) | **POST** /v1/ads/accounts/users | Assign a user to an ad account
*Zernio::AdAccountsApi* | [**assign_page_user**](docs/AdAccountsApi.md#assign_page_user) | **POST** /v1/ads/page-users | Assign a user to a Page
*Zernio::AdAccountsApi* | [**attach_ad_label**](docs/AdAccountsApi.md#attach_ad_label) | **POST** /v1/ads/labels/{labelId}/assignments | Attach a Google Ads label
*Zernio::AdAccountsApi* | [**change_managed_ads_contact_email**](docs/AdAccountsApi.md#change_managed_ads_contact_email) | **POST** /v1/ads/managed/enrollment/contact-email | Deprecated; update a pending application's contact email without sending a code
*Zernio::AdAccountsApi* | [**check_managed_ad_account_page**](docs/AdAccountsApi.md#check_managed_ad_account_page) | **POST** /v1/connect/{platform}/zernio-managed/{managedAdAccountId}/page/check | Re-check the Page step now
*Zernio::AdAccountsApi* | [**check_managed_merchant_center**](docs/AdAccountsApi.md#check_managed_merchant_center) | **POST** /v1/connect/{platform}/zernio-managed/{managedAdAccountId}/merchant-center/check | Check the Merchant Center website now
*Zernio::AdAccountsApi* | [**close_managed_ad_account**](docs/AdAccountsApi.md#close_managed_ad_account) | **POST** /v1/ads/accounts/{accountId}/close | Close an ad account by Zernio
*Zernio::AdAccountsApi* | [**connect_managed_ad_account_conversions**](docs/AdAccountsApi.md#connect_managed_ad_account_conversions) | **POST** /v1/connect/{platform}/zernio-managed/{managedAdAccountId}/conversions | Connect conversion tracking to an ad account by Zernio
*Zernio::AdAccountsApi* | [**connect_managed_ad_account_page**](docs/AdAccountsApi.md#connect_managed_ad_account_page) | **POST** /v1/connect/{platform}/zernio-managed/{managedAdAccountId}/page | Connect a Page to a Meta ad account by Zernio
*Zernio::AdAccountsApi* | [**create_ad_account**](docs/AdAccountsApi.md#create_ad_account) | **POST** /v1/ads/accounts | Create ad account
*Zernio::AdAccountsApi* | [**create_ad_label**](docs/AdAccountsApi.md#create_ad_label) | **POST** /v1/ads/labels | Create a Google Ads label
*Zernio::AdAccountsApi* | [**create_ad_negative_keyword_list**](docs/AdAccountsApi.md#create_ad_negative_keyword_list) | **POST** /v1/ads/accounts/negative-keyword-lists | Create a negative keyword list
*Zernio::AdAccountsApi* | [**create_custom_conversion**](docs/AdAccountsApi.md#create_custom_conversion) | **POST** /v1/accounts/{accountId}/custom-conversions | Create custom conversion
*Zernio::AdAccountsApi* | [**create_high_demand_period**](docs/AdAccountsApi.md#create_high_demand_period) | **POST** /v1/ads/high-demand-periods | Schedule a budget increase
*Zernio::AdAccountsApi* | [**create_managed_ad_account_page_portfolio**](docs/AdAccountsApi.md#create_managed_ad_account_page_portfolio) | **POST** /v1/connect/{platform}/zernio-managed/{managedAdAccountId}/page/portfolio | Create a business portfolio for the Page
*Zernio::AdAccountsApi* | [**create_managed_ads_document_upload**](docs/AdAccountsApi.md#create_managed_ads_document_upload) | **POST** /v1/ads/managed/enrollment/document | Get an upload link for a verification document
*Zernio::AdAccountsApi* | [**create_managed_ads_enrollment**](docs/AdAccountsApi.md#create_managed_ads_enrollment) | **POST** /v1/ads/managed/enrollment | Apply for ad accounts by Zernio
*Zernio::AdAccountsApi* | [**create_value_rule_set**](docs/AdAccountsApi.md#create_value_rule_set) | **POST** /v1/ads/value-rule-sets | Create a value rule set
*Zernio::AdAccountsApi* | [**create_zernio_managed_ad_account**](docs/AdAccountsApi.md#create_zernio_managed_ad_account) | **POST** /v1/connect/{platform}/zernio-managed | Open an ad account by Zernio
*Zernio::AdAccountsApi* | [**delete_ad_comment**](docs/AdAccountsApi.md#delete_ad_comment) | **DELETE** /v1/ads/{adId}/comments/{commentId} | Delete an ad comment
*Zernio::AdAccountsApi* | [**delete_ad_negative_keyword_list**](docs/AdAccountsApi.md#delete_ad_negative_keyword_list) | **DELETE** /v1/ads/accounts/negative-keyword-lists/{listId} | Delete a negative keyword list
*Zernio::AdAccountsApi* | [**delete_value_rule_set**](docs/AdAccountsApi.md#delete_value_rule_set) | **DELETE** /v1/ads/value-rule-sets/{valueRuleSetId} | Delete a value rule set
*Zernio::AdAccountsApi* | [**detach_ad_label**](docs/AdAccountsApi.md#detach_ad_label) | **DELETE** /v1/ads/labels/{labelId}/assignments | Detach a Google Ads label
*Zernio::AdAccountsApi* | [**dispute_managed_ad_review**](docs/AdAccountsApi.md#dispute_managed_ad_review) | **POST** /v1/ads/managed/reviews/{adId}/dispute | Ask a person to review an ad
*Zernio::AdAccountsApi* | [**edit_ad_negative_keyword_list_keywords**](docs/AdAccountsApi.md#edit_ad_negative_keyword_list_keywords) | **PATCH** /v1/ads/accounts/negative-keyword-lists/{listId}/keywords | Add or remove negative list keywords
*Zernio::AdAccountsApi* | [**get_ad_account_billing**](docs/AdAccountsApi.md#get_ad_account_billing) | **GET** /v1/ads/accounts/billing | Get ad account billing
*Zernio::AdAccountsApi* | [**get_ad_account_finance**](docs/AdAccountsApi.md#get_ad_account_finance) | **GET** /v1/ads/accounts/finance | Ad account finances
*Zernio::AdAccountsApi* | [**get_ad_account_health**](docs/AdAccountsApi.md#get_ad_account_health) | **GET** /v1/ads/accounts/health | Check an ad account before creating ads
*Zernio::AdAccountsApi* | [**get_ad_account_hierarchy**](docs/AdAccountsApi.md#get_ad_account_hierarchy) | **GET** /v1/ads/accounts/hierarchy | Get manager account hierarchy
*Zernio::AdAccountsApi* | [**get_ad_account_live_entities**](docs/AdAccountsApi.md#get_ad_account_live_entities) | **GET** /v1/ads/accounts/live | Read an ad account's campaigns and ad sets live
*Zernio::AdAccountsApi* | [**get_ad_budget**](docs/AdAccountsApi.md#get_ad_budget) | **GET** /v1/ads/budget | Get the ad budget of ad accounts by Zernio
*Zernio::AdAccountsApi* | [**get_ad_comments**](docs/AdAccountsApi.md#get_ad_comments) | **GET** /v1/ads/{adId}/comments | List comments on an ad
*Zernio::AdAccountsApi* | [**get_ad_negative_keyword_list**](docs/AdAccountsApi.md#get_ad_negative_keyword_list) | **GET** /v1/ads/accounts/negative-keyword-lists/{listId} | Get a negative keyword list
*Zernio::AdAccountsApi* | [**get_ad_spend_statement**](docs/AdAccountsApi.md#get_ad_spend_statement) | **GET** /v1/ads/spend-statement | Get the ad spend statement
*Zernio::AdAccountsApi* | [**get_ads_activity_log**](docs/AdAccountsApi.md#get_ads_activity_log) | **GET** /v1/ads/activity | Ad account change / audit log
*Zernio::AdAccountsApi* | [**get_dsa_defaults**](docs/AdAccountsApi.md#get_dsa_defaults) | **GET** /v1/ads/dsa-defaults | Get ad account DSA defaults
*Zernio::AdAccountsApi* | [**get_dsa_recommendations**](docs/AdAccountsApi.md#get_dsa_recommendations) | **GET** /v1/ads/dsa-recommendations | Get DSA recommendations
*Zernio::AdAccountsApi* | [**get_ios_fourteen_campaign_limits**](docs/AdAccountsApi.md#get_ios_fourteen_campaign_limits) | **GET** /v1/ads/ios-fourteen-campaign-limits | Get iOS 14 campaign limits
*Zernio::AdAccountsApi* | [**get_managed_ad_account_page**](docs/AdAccountsApi.md#get_managed_ad_account_page) | **GET** /v1/connect/{platform}/zernio-managed/{managedAdAccountId}/page | Get the Page step of a Meta ad account by Zernio
*Zernio::AdAccountsApi* | [**get_managed_ads_capabilities**](docs/AdAccountsApi.md#get_managed_ads_capabilities) | **GET** /v1/ads/managed/capabilities | What ad accounts by Zernio cannot run
*Zernio::AdAccountsApi* | [**get_managed_ads_enrollment**](docs/AdAccountsApi.md#get_managed_ads_enrollment) | **GET** /v1/ads/managed/enrollment | Get the application for ad accounts by Zernio
*Zernio::AdAccountsApi* | [**get_managed_app_authorization**](docs/AdAccountsApi.md#get_managed_app_authorization) | **GET** /v1/ads/managed/app-authorization | Check a Meta app's authorization of an ad account by Zernio
*Zernio::AdAccountsApi* | [**get_managed_merchant_center**](docs/AdAccountsApi.md#get_managed_merchant_center) | **GET** /v1/connect/{platform}/zernio-managed/{managedAdAccountId}/merchant-center | Get the Merchant Center of a Google ad account by Zernio
*Zernio::AdAccountsApi* | [**get_value_rule_set**](docs/AdAccountsApi.md#get_value_rule_set) | **GET** /v1/ads/value-rule-sets/{valueRuleSetId} | Read a value rule set
*Zernio::AdAccountsApi* | [**hide_ad_comment**](docs/AdAccountsApi.md#hide_ad_comment) | **POST** /v1/ads/{adId}/comments/{commentId}/hide | Hide or unhide an ad comment
*Zernio::AdAccountsApi* | [**invite_ad_account_to_manager**](docs/AdAccountsApi.md#invite_ad_account_to_manager) | **POST** /v1/ads/accounts/manager-links | Invite a client account to a manager
*Zernio::AdAccountsApi* | [**invite_ad_account_user**](docs/AdAccountsApi.md#invite_ad_account_user) | **POST** /v1/ads/accounts/user-invitations | Invite a user to an ad account by email
*Zernio::AdAccountsApi* | [**keep_managed_ad_account**](docs/AdAccountsApi.md#keep_managed_ad_account) | **POST** /v1/ads/accounts/{accountId}/keep | Keep an unused ad account by Zernio
*Zernio::AdAccountsApi* | [**list_account_call_assets**](docs/AdAccountsApi.md#list_account_call_assets) | **GET** /v1/ads/accounts/call-assets | List account call assets
*Zernio::AdAccountsApi* | [**list_account_callouts**](docs/AdAccountsApi.md#list_account_callouts) | **GET** /v1/ads/accounts/callouts | List account callouts
*Zernio::AdAccountsApi* | [**list_account_sitelinks**](docs/AdAccountsApi.md#list_account_sitelinks) | **GET** /v1/ads/accounts/sitelinks | List account sitelinks
*Zernio::AdAccountsApi* | [**list_account_structured_snippets**](docs/AdAccountsApi.md#list_account_structured_snippets) | **GET** /v1/ads/accounts/structured-snippets | List account snippets
*Zernio::AdAccountsApi* | [**list_ad_account_user_invitation_approvals**](docs/AdAccountsApi.md#list_ad_account_user_invitation_approvals) | **GET** /v1/ads/accounts/user-invitations/pending-approvals | List invitations awaiting multi-party approval
*Zernio::AdAccountsApi* | [**list_ad_account_user_invitations**](docs/AdAccountsApi.md#list_ad_account_user_invitations) | **GET** /v1/ads/accounts/user-invitations | List user access invitations
*Zernio::AdAccountsApi* | [**list_ad_account_users**](docs/AdAccountsApi.md#list_ad_account_users) | **GET** /v1/ads/accounts/users | Ad account users
*Zernio::AdAccountsApi* | [**list_ad_accounts**](docs/AdAccountsApi.md#list_ad_accounts) | **GET** /v1/ads/accounts | List ad accounts
*Zernio::AdAccountsApi* | [**list_ad_labels**](docs/AdAccountsApi.md#list_ad_labels) | **GET** /v1/ads/labels | List ad labels
*Zernio::AdAccountsApi* | [**list_ad_negative_keyword_lists**](docs/AdAccountsApi.md#list_ad_negative_keyword_lists) | **GET** /v1/ads/accounts/negative-keyword-lists | List negative keyword lists
*Zernio::AdAccountsApi* | [**list_ad_studies**](docs/AdAccountsApi.md#list_ad_studies) | **GET** /v1/ads/studies | A/B tests and lift studies
*Zernio::AdAccountsApi* | [**list_ads_business_centers**](docs/AdAccountsApi.md#list_ads_business_centers) | **GET** /v1/ads/business-centers | List TikTok Business Centers
*Zernio::AdAccountsApi* | [**list_ads_instagram_accounts**](docs/AdAccountsApi.md#list_ads_instagram_accounts) | **GET** /v1/ads/instagram-accounts | List Instagram ad identities
*Zernio::AdAccountsApi* | [**list_ads_instagram_posts**](docs/AdAccountsApi.md#list_ads_instagram_posts) | **GET** /v1/ads/instagram-posts | List Instagram posts to boost
*Zernio::AdAccountsApi* | [**list_advertisable_applications**](docs/AdAccountsApi.md#list_advertisable_applications) | **GET** /v1/ads/advertisable-applications | List advertisable apps
*Zernio::AdAccountsApi* | [**list_custom_conversions**](docs/AdAccountsApi.md#list_custom_conversions) | **GET** /v1/accounts/{accountId}/custom-conversions | List custom conversions
*Zernio::AdAccountsApi* | [**list_high_demand_periods**](docs/AdAccountsApi.md#list_high_demand_periods) | **GET** /v1/ads/high-demand-periods | List high-demand periods
*Zernio::AdAccountsApi* | [**list_managed_ad_reviews**](docs/AdAccountsApi.md#list_managed_ad_reviews) | **GET** /v1/ads/managed/reviews | List the Zernio check of ads
*Zernio::AdAccountsApi* | [**list_meta_business_users**](docs/AdAccountsApi.md#list_meta_business_users) | **GET** /v1/ads/businesses/users | Business users
*Zernio::AdAccountsApi* | [**list_meta_businesses**](docs/AdAccountsApi.md#list_meta_businesses) | **GET** /v1/ads/businesses | Businesses list
*Zernio::AdAccountsApi* | [**list_page_users**](docs/AdAccountsApi.md#list_page_users) | **GET** /v1/ads/page-users | Page users of a business
*Zernio::AdAccountsApi* | [**list_tik_tok_ad_pixels**](docs/AdAccountsApi.md#list_tik_tok_ad_pixels) | **GET** /v1/ads/pixels | List TikTok ad pixels
*Zernio::AdAccountsApi* | [**list_value_rule_sets**](docs/AdAccountsApi.md#list_value_rule_sets) | **GET** /v1/ads/value-rule-sets | List value rule sets
*Zernio::AdAccountsApi* | [**pause_managed_ad_account**](docs/AdAccountsApi.md#pause_managed_ad_account) | **POST** /v1/ads/accounts/{accountId}/pause | Pause an ad account by Zernio
*Zernio::AdAccountsApi* | [**prefill_managed_ads_enrollment**](docs/AdAccountsApi.md#prefill_managed_ads_enrollment) | **POST** /v1/ads/managed/enrollment/prefill | Look up the business in a public registry
*Zernio::AdAccountsApi* | [**recheck_managed_ad_review**](docs/AdAccountsApi.md#recheck_managed_ad_review) | **POST** /v1/ads/managed/reviews/{adId}/recheck | Ask for a recheck of a paused ad
*Zernio::AdAccountsApi* | [**remove_account_call_asset**](docs/AdAccountsApi.md#remove_account_call_asset) | **DELETE** /v1/ads/accounts/call-assets | Remove account call asset
*Zernio::AdAccountsApi* | [**remove_account_callout**](docs/AdAccountsApi.md#remove_account_callout) | **DELETE** /v1/ads/accounts/callouts | Remove account callout
*Zernio::AdAccountsApi* | [**remove_account_sitelink**](docs/AdAccountsApi.md#remove_account_sitelink) | **DELETE** /v1/ads/accounts/sitelinks | Remove account sitelink
*Zernio::AdAccountsApi* | [**remove_account_structured_snippet**](docs/AdAccountsApi.md#remove_account_structured_snippet) | **DELETE** /v1/ads/accounts/structured-snippets | Remove account snippet
*Zernio::AdAccountsApi* | [**remove_ad_account_user**](docs/AdAccountsApi.md#remove_ad_account_user) | **DELETE** /v1/ads/accounts/users | Remove a user from an ad account
*Zernio::AdAccountsApi* | [**remove_ad_label**](docs/AdAccountsApi.md#remove_ad_label) | **DELETE** /v1/ads/labels/{labelId} | Remove a Google Ads label
*Zernio::AdAccountsApi* | [**remove_page_user**](docs/AdAccountsApi.md#remove_page_user) | **DELETE** /v1/ads/page-users | Remove a user from a Page
*Zernio::AdAccountsApi* | [**replace_ad_negative_keyword_list_keywords**](docs/AdAccountsApi.md#replace_ad_negative_keyword_list_keywords) | **PUT** /v1/ads/accounts/negative-keyword-lists/{listId}/keywords | Replace negative list keywords
*Zernio::AdAccountsApi* | [**reply_to_ad_comment**](docs/AdAccountsApi.md#reply_to_ad_comment) | **POST** /v1/ads/{adId}/comments/{commentId}/reply | Reply to an ad comment
*Zernio::AdAccountsApi* | [**resend_managed_ads_verification**](docs/AdAccountsApi.md#resend_managed_ads_verification) | **POST** /v1/ads/managed/enrollment/resend-verification | Deprecated no-op; email verification codes are no longer sent
*Zernio::AdAccountsApi* | [**resume_managed_ad_account**](docs/AdAccountsApi.md#resume_managed_ad_account) | **POST** /v1/ads/accounts/{accountId}/resume | Resume an ad account by Zernio
*Zernio::AdAccountsApi* | [**revoke_ad_account_user_invitation**](docs/AdAccountsApi.md#revoke_ad_account_user_invitation) | **DELETE** /v1/ads/accounts/user-invitations | Revoke a user access invitation
*Zernio::AdAccountsApi* | [**set_managed_ad_account_monthly_cap**](docs/AdAccountsApi.md#set_managed_ad_account_monthly_cap) | **PUT** /v1/ads/accounts/{accountId}/monthly-cap | Set the monthly cap of an ad account by Zernio
*Zernio::AdAccountsApi* | [**set_up_ad_account_billing**](docs/AdAccountsApi.md#set_up_ad_account_billing) | **POST** /v1/ads/accounts/billing | Set up ad account billing (monthly invoicing)
*Zernio::AdAccountsApi* | [**start_managed_merchant_center**](docs/AdAccountsApi.md#start_managed_merchant_center) | **POST** /v1/connect/{platform}/zernio-managed/{managedAdAccountId}/merchant-center | Set up Merchant Center for a Google ad account by Zernio
*Zernio::AdAccountsApi* | [**stop_managed_ad_account_spend**](docs/AdAccountsApi.md#stop_managed_ad_account_spend) | **POST** /v1/ads/accounts/{accountId}/stop-spend | Stop all ad spend on an ad account by Zernio
*Zernio::AdAccountsApi* | [**update_account_call_assets**](docs/AdAccountsApi.md#update_account_call_assets) | **PUT** /v1/ads/accounts/call-assets | Update account call assets
*Zernio::AdAccountsApi* | [**update_account_callouts**](docs/AdAccountsApi.md#update_account_callouts) | **PUT** /v1/ads/accounts/callouts | Update account callouts
*Zernio::AdAccountsApi* | [**update_account_sitelinks**](docs/AdAccountsApi.md#update_account_sitelinks) | **PUT** /v1/ads/accounts/sitelinks | Update account sitelinks
*Zernio::AdAccountsApi* | [**update_account_structured_snippets**](docs/AdAccountsApi.md#update_account_structured_snippets) | **PUT** /v1/ads/accounts/structured-snippets | Update account snippets
*Zernio::AdAccountsApi* | [**update_ad_account**](docs/AdAccountsApi.md#update_ad_account) | **PATCH** /v1/ads/accounts | Update ad account settings
*Zernio::AdAccountsApi* | [**update_ad_account_manager_link**](docs/AdAccountsApi.md#update_ad_account_manager_link) | **PATCH** /v1/ads/accounts/manager-links | Accept, decline, cancel or end a manager link
*Zernio::AdAccountsApi* | [**update_ad_label**](docs/AdAccountsApi.md#update_ad_label) | **PATCH** /v1/ads/labels/{labelId} | Update a Google Ads label
*Zernio::AdAccountsApi* | [**update_ad_negative_keyword_list**](docs/AdAccountsApi.md#update_ad_negative_keyword_list) | **PUT** /v1/ads/accounts/negative-keyword-lists/{listId} | Rename a negative keyword list
*Zernio::AdAccountsApi* | [**update_managed_ads_enrollment**](docs/AdAccountsApi.md#update_managed_ads_enrollment) | **PATCH** /v1/ads/managed/enrollment | Add verification details to the application
*Zernio::AdAccountsApi* | [**update_value_rule_set**](docs/AdAccountsApi.md#update_value_rule_set) | **PUT** /v1/ads/value-rule-sets/{valueRuleSetId} | Replace a value rule set
*Zernio::AdAccountsApi* | [**verify_managed_ads_contact_email**](docs/AdAccountsApi.md#verify_managed_ads_contact_email) | **POST** /v1/ads/managed/enrollment/verify-email | Deprecated no-op; email verification codes are no longer required
*Zernio::AdAccountsApi* | [**withdraw_ad_account_user_invitation_approval**](docs/AdAccountsApi.md#withdraw_ad_account_user_invitation_approval) | **DELETE** /v1/ads/accounts/user-invitations/pending-approvals | Withdraw an invitation awaiting multi-party approval
*Zernio::AdAudiencesApi* | [**add_users_to_ad_audience**](docs/AdAudiencesApi.md#add_users_to_ad_audience) | **POST** /v1/ads/audiences/{audienceId}/users | Add users to audience
*Zernio::AdAudiencesApi* | [**create_ad_audience**](docs/AdAudiencesApi.md#create_ad_audience) | **POST** /v1/ads/audiences | Create custom audience
*Zernio::AdAudiencesApi* | [**delete_ad_audience**](docs/AdAudiencesApi.md#delete_ad_audience) | **DELETE** /v1/ads/audiences/{audienceId} | Delete custom audience
*Zernio::AdAudiencesApi* | [**get_ad_audience**](docs/AdAudiencesApi.md#get_ad_audience) | **GET** /v1/ads/audiences/{audienceId} | Get audience details
*Zernio::AdAudiencesApi* | [**get_meta_saved_audience**](docs/AdAudiencesApi.md#get_meta_saved_audience) | **GET** /v1/ads/saved-audiences/{savedAudienceId} | Read a Meta saved audience
*Zernio::AdAudiencesApi* | [**list_ad_audiences**](docs/AdAudiencesApi.md#list_ad_audiences) | **GET** /v1/ads/audiences | List custom audiences
*Zernio::AdAudiencesApi* | [**list_meta_saved_audiences**](docs/AdAudiencesApi.md#list_meta_saved_audiences) | **GET** /v1/ads/saved-audiences | List Meta saved audiences
*Zernio::AdAudiencesApi* | [**remove_users_from_ad_audience**](docs/AdAudiencesApi.md#remove_users_from_ad_audience) | **DELETE** /v1/ads/audiences/{audienceId}/users | Remove users from audience
*Zernio::AdAudiencesApi* | [**replace_ad_audience_companies**](docs/AdAudiencesApi.md#replace_ad_audience_companies) | **POST** /v1/ads/audiences/{audienceId}/companies | Replace audience companies
*Zernio::AdAudiencesApi* | [**update_ad_audience**](docs/AdAudiencesApi.md#update_ad_audience) | **PUT** /v1/ads/audiences/{audienceId} | Update an audience
*Zernio::AdCampaignResultsApi* | [**delete_campaign_result_metric**](docs/AdCampaignResultsApi.md#delete_campaign_result_metric) | **DELETE** /v1/ads/campaign-results/metrics/{key} | Delete a formula
*Zernio::AdCampaignResultsApi* | [**get_campaign_result_events**](docs/AdCampaignResultsApi.md#get_campaign_result_events) | **GET** /v1/ads/campaign-results/events | List the events that count as campaign results
*Zernio::AdCampaignResultsApi* | [**get_campaign_result_profit**](docs/AdCampaignResultsApi.md#get_campaign_result_profit) | **GET** /v1/ads/campaign-results/profit | Get your profit setting
*Zernio::AdCampaignResultsApi* | [**get_campaign_results_totals**](docs/AdCampaignResultsApi.md#get_campaign_results_totals) | **GET** /v1/ads/campaign-results/totals | Get your results totals
*Zernio::AdCampaignResultsApi* | [**get_campaign_results_upload**](docs/AdCampaignResultsApi.md#get_campaign_results_upload) | **GET** /v1/ads/campaign-results/uploads/{uploadId} | Check a results upload
*Zernio::AdCampaignResultsApi* | [**get_tag_new_ads**](docs/AdCampaignResultsApi.md#get_tag_new_ads) | **GET** /v1/ads/campaign-results/tag-new-ads | Get the Tag new ads setting
*Zernio::AdCampaignResultsApi* | [**list_campaign_result_conversion_actions**](docs/AdCampaignResultsApi.md#list_campaign_result_conversion_actions) | **GET** /v1/ads/campaign-results/conversion-actions | List Google conversion actions for formulas
*Zernio::AdCampaignResultsApi* | [**list_campaign_result_metrics**](docs/AdCampaignResultsApi.md#list_campaign_result_metrics) | **GET** /v1/ads/campaign-results/metrics | List your result metrics
*Zernio::AdCampaignResultsApi* | [**list_campaign_results**](docs/AdCampaignResultsApi.md#list_campaign_results) | **GET** /v1/ads/campaign-results | List your results per campaign
*Zernio::AdCampaignResultsApi* | [**set_campaign_result_events**](docs/AdCampaignResultsApi.md#set_campaign_result_events) | **PUT** /v1/ads/campaign-results/events | Choose the events that count as campaign results
*Zernio::AdCampaignResultsApi* | [**set_campaign_result_metric**](docs/AdCampaignResultsApi.md#set_campaign_result_metric) | **PUT** /v1/ads/campaign-results/metrics/{key} | Name a result metric or define a formula
*Zernio::AdCampaignResultsApi* | [**set_campaign_result_profit**](docs/AdCampaignResultsApi.md#set_campaign_result_profit) | **PUT** /v1/ads/campaign-results/profit | Set your margin and cost per order
*Zernio::AdCampaignResultsApi* | [**set_tag_new_ads**](docs/AdCampaignResultsApi.md#set_tag_new_ads) | **PUT** /v1/ads/campaign-results/tag-new-ads | Turn Tag new ads on or off
*Zernio::AdCampaignResultsApi* | [**upload_campaign_results**](docs/AdCampaignResultsApi.md#upload_campaign_results) | **POST** /v1/ads/campaign-results | Upload your results per campaign
*Zernio::AdCampaignsApi* | [**add_ad_keywords**](docs/AdCampaignsApi.md#add_ad_keywords) | **POST** /v1/ads/keywords | Add Search ad-group keywords
*Zernio::AdCampaignsApi* | [**apply_google_recommendations**](docs/AdCampaignsApi.md#apply_google_recommendations) | **POST** /v1/ads/recommendations/apply | Apply Google Ads recommendations
*Zernio::AdCampaignsApi* | [**attach_ad_group_assets**](docs/AdCampaignsApi.md#attach_ad_group_assets) | **POST** /v1/ads/ad-sets/{adSetId}/assets | Attach ad-group assets
*Zernio::AdCampaignsApi* | [**attach_campaign_assets**](docs/AdCampaignsApi.md#attach_campaign_assets) | **POST** /v1/ads/campaigns/{campaignId}/assets | Attach campaign assets
*Zernio::AdCampaignsApi* | [**boost_post**](docs/AdCampaignsApi.md#boost_post) | **POST** /v1/ads/boost | Boost post as ad
*Zernio::AdCampaignsApi* | [**bulk_update_ad_campaign_status**](docs/AdCampaignsApi.md#bulk_update_ad_campaign_status) | **POST** /v1/ads/campaigns/bulk-status | Pause or resume many campaigns
*Zernio::AdCampaignsApi* | [**create_ad_campaign**](docs/AdCampaignsApi.md#create_ad_campaign) | **POST** /v1/ads/campaigns | Create a standalone campaign
*Zernio::AdCampaignsApi* | [**create_ad_set**](docs/AdCampaignsApi.md#create_ad_set) | **POST** /v1/ads/ad-sets | Create a standalone ad group
*Zernio::AdCampaignsApi* | [**create_bid_strategy**](docs/AdCampaignsApi.md#create_bid_strategy) | **POST** /v1/ads/bid-strategies | Create portfolio bid strategy
*Zernio::AdCampaignsApi* | [**create_google_asset_group**](docs/AdCampaignsApi.md#create_google_asset_group) | **POST** /v1/ads/campaigns/{campaignId}/asset-groups | Create a Performance Max asset group
*Zernio::AdCampaignsApi* | [**create_shared_budget**](docs/AdCampaignsApi.md#create_shared_budget) | **POST** /v1/ads/shared-budgets | Create a shared budget
*Zernio::AdCampaignsApi* | [**create_standalone_ad**](docs/AdCampaignsApi.md#create_standalone_ad) | **POST** /v1/ads/create | Create standalone ad
*Zernio::AdCampaignsApi* | [**delete_ad**](docs/AdCampaignsApi.md#delete_ad) | **DELETE** /v1/ads/{adId} | Cancel an ad
*Zernio::AdCampaignsApi* | [**delete_ad_campaign**](docs/AdCampaignsApi.md#delete_ad_campaign) | **DELETE** /v1/ads/campaigns/{campaignId} | Delete a campaign
*Zernio::AdCampaignsApi* | [**delete_ad_set**](docs/AdCampaignsApi.md#delete_ad_set) | **DELETE** /v1/ads/ad-sets/{adSetId} | Delete an ad set
*Zernio::AdCampaignsApi* | [**dismiss_ads_alert**](docs/AdCampaignsApi.md#dismiss_ads_alert) | **POST** /v1/ads/alerts/{alertId}/dismiss | Dismiss an ads alert
*Zernio::AdCampaignsApi* | [**dismiss_google_recommendations**](docs/AdCampaignsApi.md#dismiss_google_recommendations) | **POST** /v1/ads/recommendations/dismiss | Dismiss Google Ads recommendations
*Zernio::AdCampaignsApi* | [**duplicate_ad**](docs/AdCampaignsApi.md#duplicate_ad) | **POST** /v1/ads/{adId}/duplicate | Duplicate an ad
*Zernio::AdCampaignsApi* | [**duplicate_ad_campaign**](docs/AdCampaignsApi.md#duplicate_ad_campaign) | **POST** /v1/ads/campaigns/{campaignId}/duplicate | Duplicate a campaign
*Zernio::AdCampaignsApi* | [**duplicate_ad_set**](docs/AdCampaignsApi.md#duplicate_ad_set) | **POST** /v1/ads/ad-sets/{adSetId}/duplicate | Duplicate an ad set
*Zernio::AdCampaignsApi* | [**edit_campaign_negative_keyword_lists**](docs/AdCampaignsApi.md#edit_campaign_negative_keyword_lists) | **PATCH** /v1/ads/campaigns/{campaignId}/negative-keyword-lists | Attach or detach campaign negative lists
*Zernio::AdCampaignsApi* | [**edit_campaign_negative_keywords**](docs/AdCampaignsApi.md#edit_campaign_negative_keywords) | **PATCH** /v1/ads/campaigns/{campaignId}/negative-keywords | Add or remove campaign-level negative keywords
*Zernio::AdCampaignsApi* | [**edit_google_asset_group_assets**](docs/AdCampaignsApi.md#edit_google_asset_group_assets) | **POST** /v1/ads/campaigns/{campaignId}/asset-groups/{assetGroupId}/assets | Link or unlink asset group assets
*Zernio::AdCampaignsApi* | [**get_ad**](docs/AdCampaignsApi.md#get_ad) | **GET** /v1/ads/{adId} | Get ad details
*Zernio::AdCampaignsApi* | [**get_ad_campaign_details**](docs/AdCampaignsApi.md#get_ad_campaign_details) | **GET** /v1/ads/campaigns/{campaignId} | Get live campaign details
*Zernio::AdCampaignsApi* | [**get_ad_review**](docs/AdCampaignsApi.md#get_ad_review) | **GET** /v1/ads/{adId}/review | Read the platform's review verdict for an ad
*Zernio::AdCampaignsApi* | [**get_ad_set_details**](docs/AdCampaignsApi.md#get_ad_set_details) | **GET** /v1/ads/ad-sets/{adSetId} | Get live ad-set details
*Zernio::AdCampaignsApi* | [**get_ad_set_targeting**](docs/AdCampaignsApi.md#get_ad_set_targeting) | **GET** /v1/ads/ad-sets/{adSetId}/targeting | Read an ad group's targeting and schedule
*Zernio::AdCampaignsApi* | [**get_ad_tree**](docs/AdCampaignsApi.md#get_ad_tree) | **GET** /v1/ads/tree | Get campaign tree
*Zernio::AdCampaignsApi* | [**get_ads_timeline**](docs/AdCampaignsApi.md#get_ads_timeline) | **GET** /v1/ads/timeline | Get daily account metrics
*Zernio::AdCampaignsApi* | [**get_campaign_ad_schedule**](docs/AdCampaignsApi.md#get_campaign_ad_schedule) | **GET** /v1/ads/campaigns/{campaignId}/ad-schedule | Read a campaign's ad schedule (dayparting)
*Zernio::AdCampaignsApi* | [**get_campaign_bidding**](docs/AdCampaignsApi.md#get_campaign_bidding) | **GET** /v1/ads/campaigns/{campaignId}/bidding | Read a campaign's current bidding
*Zernio::AdCampaignsApi* | [**get_campaign_conversion_goals**](docs/AdCampaignsApi.md#get_campaign_conversion_goals) | **GET** /v1/ads/campaigns/{campaignId}/conversion-goals | Get campaign conversion goals
*Zernio::AdCampaignsApi* | [**get_campaign_targeting**](docs/AdCampaignsApi.md#get_campaign_targeting) | **GET** /v1/ads/campaigns/{campaignId}/targeting | Read a Google campaign's device, location, excluded location, language, and user list targeting
*Zernio::AdCampaignsApi* | [**get_google_asset_group**](docs/AdCampaignsApi.md#get_google_asset_group) | **GET** /v1/ads/campaigns/{campaignId}/asset-groups/{assetGroupId} | Get a Performance Max asset group
*Zernio::AdCampaignsApi* | [**get_tik_tok_smart_plus_ad_review**](docs/AdCampaignsApi.md#get_tik_tok_smart_plus_ad_review) | **GET** /v1/ads/{adId}/tiktok-smart-plus-review | Review status of each creative in a TikTok Smart+ ad
*Zernio::AdCampaignsApi* | [**list_ad_campaigns**](docs/AdCampaignsApi.md#list_ad_campaigns) | **GET** /v1/ads/campaigns | List campaigns
*Zernio::AdCampaignsApi* | [**list_ad_group_assets**](docs/AdCampaignsApi.md#list_ad_group_assets) | **GET** /v1/ads/ad-sets/{adSetId}/assets | List ad-group assets
*Zernio::AdCampaignsApi* | [**list_ad_keywords**](docs/AdCampaignsApi.md#list_ad_keywords) | **GET** /v1/ads/keywords | List Search keywords
*Zernio::AdCampaignsApi* | [**list_ad_sets**](docs/AdCampaignsApi.md#list_ad_sets) | **GET** /v1/ads/ad-sets | List ad sets
*Zernio::AdCampaignsApi* | [**list_ads**](docs/AdCampaignsApi.md#list_ads) | **GET** /v1/ads | List ads
*Zernio::AdCampaignsApi* | [**list_ads_alerts**](docs/AdCampaignsApi.md#list_ads_alerts) | **GET** /v1/ads/alerts | List ads that need attention
*Zernio::AdCampaignsApi* | [**list_ads_by_performance**](docs/AdCampaignsApi.md#list_ads_by_performance) | **GET** /v1/ads/performance | Rank ads by performance
*Zernio::AdCampaignsApi* | [**list_bid_strategies**](docs/AdCampaignsApi.md#list_bid_strategies) | **GET** /v1/ads/bid-strategies | List portfolio bid strategies
*Zernio::AdCampaignsApi* | [**list_campaign_assets**](docs/AdCampaignsApi.md#list_campaign_assets) | **GET** /v1/ads/campaigns/{campaignId}/assets | List campaign assets
*Zernio::AdCampaignsApi* | [**list_campaign_negative_keyword_lists**](docs/AdCampaignsApi.md#list_campaign_negative_keyword_lists) | **GET** /v1/ads/campaigns/{campaignId}/negative-keyword-lists | List campaign negative lists
*Zernio::AdCampaignsApi* | [**list_campaign_negative_keywords**](docs/AdCampaignsApi.md#list_campaign_negative_keywords) | **GET** /v1/ads/campaigns/{campaignId}/negative-keywords | List campaign-level negative keywords
*Zernio::AdCampaignsApi* | [**list_google_asset_groups**](docs/AdCampaignsApi.md#list_google_asset_groups) | **GET** /v1/ads/campaigns/{campaignId}/asset-groups | List Performance Max asset groups
*Zernio::AdCampaignsApi* | [**list_google_recommendations**](docs/AdCampaignsApi.md#list_google_recommendations) | **GET** /v1/ads/recommendations | List Google Ads recommendations
*Zernio::AdCampaignsApi* | [**list_shared_budgets**](docs/AdCampaignsApi.md#list_shared_budgets) | **GET** /v1/ads/shared-budgets | List shared budgets
*Zernio::AdCampaignsApi* | [**list_tik_tok_smart_plus_reviews**](docs/AdCampaignsApi.md#list_tik_tok_smart_plus_reviews) | **GET** /v1/ads/tiktok-smart-plus-reviews | Review status of every TikTok Smart+ ad of an advertiser
*Zernio::AdCampaignsApi* | [**remove_ad_group_assets**](docs/AdCampaignsApi.md#remove_ad_group_assets) | **DELETE** /v1/ads/ad-sets/{adSetId}/assets | Remove ad-group assets
*Zernio::AdCampaignsApi* | [**remove_ad_keyword**](docs/AdCampaignsApi.md#remove_ad_keyword) | **DELETE** /v1/ads/keywords/{keywordId} | Remove a Search keyword
*Zernio::AdCampaignsApi* | [**remove_campaign_assets**](docs/AdCampaignsApi.md#remove_campaign_assets) | **DELETE** /v1/ads/campaigns/{campaignId}/assets | Remove campaign assets
*Zernio::AdCampaignsApi* | [**remove_google_asset_group**](docs/AdCampaignsApi.md#remove_google_asset_group) | **DELETE** /v1/ads/campaigns/{campaignId}/asset-groups/{assetGroupId} | Remove a Performance Max asset group
*Zernio::AdCampaignsApi* | [**replace_campaign_negative_keyword_lists**](docs/AdCampaignsApi.md#replace_campaign_negative_keyword_lists) | **PUT** /v1/ads/campaigns/{campaignId}/negative-keyword-lists | Replace campaign negative lists
*Zernio::AdCampaignsApi* | [**replace_campaign_negative_keywords**](docs/AdCampaignsApi.md#replace_campaign_negative_keywords) | **PUT** /v1/ads/campaigns/{campaignId}/negative-keywords | Replace campaign-level negative keywords
*Zernio::AdCampaignsApi* | [**replace_google_listing_group_filters**](docs/AdCampaignsApi.md#replace_google_listing_group_filters) | **PUT** /v1/ads/campaigns/{campaignId}/asset-groups/{assetGroupId}/listing-group-filters | Replace an asset group's listing-group tree
*Zernio::AdCampaignsApi* | [**update_ad**](docs/AdCampaignsApi.md#update_ad) | **PUT** /v1/ads/{adId} | Update ad
*Zernio::AdCampaignsApi* | [**update_ad_campaign**](docs/AdCampaignsApi.md#update_ad_campaign) | **PUT** /v1/ads/campaigns/{campaignId} | Update a campaign
*Zernio::AdCampaignsApi* | [**update_ad_campaign_status**](docs/AdCampaignsApi.md#update_ad_campaign_status) | **PUT** /v1/ads/campaigns/{campaignId}/status | Pause or resume a campaign
*Zernio::AdCampaignsApi* | [**update_ad_group_assets**](docs/AdCampaignsApi.md#update_ad_group_assets) | **PUT** /v1/ads/ad-sets/{adSetId}/assets | Update ad-group assets
*Zernio::AdCampaignsApi* | [**update_ad_keyword**](docs/AdCampaignsApi.md#update_ad_keyword) | **PATCH** /v1/ads/keywords/{keywordId} | Update a Search keyword
*Zernio::AdCampaignsApi* | [**update_ad_set**](docs/AdCampaignsApi.md#update_ad_set) | **PUT** /v1/ads/ad-sets/{adSetId} | Update an ad set
*Zernio::AdCampaignsApi* | [**update_ad_set_status**](docs/AdCampaignsApi.md#update_ad_set_status) | **PUT** /v1/ads/ad-sets/{adSetId}/status | Pause or resume a single ad set
*Zernio::AdCampaignsApi* | [**update_ad_status**](docs/AdCampaignsApi.md#update_ad_status) | **PUT** /v1/ads/{adId}/status | Pause or resume a single ad
*Zernio::AdCampaignsApi* | [**update_bid_strategy**](docs/AdCampaignsApi.md#update_bid_strategy) | **PATCH** /v1/ads/bid-strategies/{strategyId} | Update portfolio bid strategy
*Zernio::AdCampaignsApi* | [**update_campaign_ad_schedule**](docs/AdCampaignsApi.md#update_campaign_ad_schedule) | **PUT** /v1/ads/campaigns/{campaignId}/ad-schedule | Replace a campaign's ad schedule (dayparting)
*Zernio::AdCampaignsApi* | [**update_campaign_assets**](docs/AdCampaignsApi.md#update_campaign_assets) | **PUT** /v1/ads/campaigns/{campaignId}/assets | Update campaign assets
*Zernio::AdCampaignsApi* | [**update_campaign_conversion_goals**](docs/AdCampaignsApi.md#update_campaign_conversion_goals) | **PATCH** /v1/ads/campaigns/{campaignId}/conversion-goals | Update campaign conversion goals
*Zernio::AdCampaignsApi* | [**update_campaign_targeting**](docs/AdCampaignsApi.md#update_campaign_targeting) | **PUT** /v1/ads/campaigns/{campaignId}/targeting | Edit a Google campaign's device, location, excluded location, language, user list, or audience mode targeting
*Zernio::AdCampaignsApi* | [**update_google_asset_group**](docs/AdCampaignsApi.md#update_google_asset_group) | **PATCH** /v1/ads/campaigns/{campaignId}/asset-groups/{assetGroupId} | Update a Performance Max asset group
*Zernio::AdChangesApi* | [**confirm_ad_change**](docs/AdChangesApi.md#confirm_ad_change) | **POST** /v1/ads/changes/{changeId}/confirm | Confirm a staged ad change
*Zernio::AdChangesApi* | [**discard_ad_change**](docs/AdChangesApi.md#discard_ad_change) | **DELETE** /v1/ads/changes/{changeId} | Discard a staged ad change
*Zernio::AdChangesApi* | [**get_ad_change**](docs/AdChangesApi.md#get_ad_change) | **GET** /v1/ads/changes/{changeId} | Get a staged ad change
*Zernio::AdChangesApi* | [**list_ad_changes**](docs/AdChangesApi.md#list_ad_changes) | **GET** /v1/ads/changes | List staged ad changes
*Zernio::AdChangesApi* | [**restage_ad_change**](docs/AdChangesApi.md#restage_ad_change) | **POST** /v1/ads/changes/{changeId}/restage | Stage a failed ad change again
*Zernio::AdChangesApi* | [**update_ad_change**](docs/AdChangesApi.md#update_ad_change) | **PATCH** /v1/ads/changes/{changeId} | Edit or refresh a staged ad change
*Zernio::AdCreativesApi* | [**approve_partnership_creator**](docs/AdCreativesApi.md#approve_partnership_creator) | **POST** /v1/ads/partnership-approved-creators | Approve a creator
*Zernio::AdCreativesApi* | [**check_partnership_approved_creators**](docs/AdCreativesApi.md#check_partnership_approved_creators) | **GET** /v1/ads/partnership-approved-creators | Check approved creators
*Zernio::AdCreativesApi* | [**create_ad_creative**](docs/AdCreativesApi.md#create_ad_creative) | **POST** /v1/ads/creatives | Create a standalone creative
*Zernio::AdCreativesApi* | [**create_partnership_ad_code**](docs/AdCreativesApi.md#create_partnership_ad_code) | **POST** /v1/ads/partnership-ad-codes | Create a partnership ad code
*Zernio::AdCreativesApi* | [**delete_ad_creative**](docs/AdCreativesApi.md#delete_ad_creative) | **DELETE** /v1/ads/creatives/{creativeId} | Delete a creative
*Zernio::AdCreativesApi* | [**delete_ad_video**](docs/AdCreativesApi.md#delete_ad_video) | **DELETE** /v1/ads/videos/{videoId} | Delete an ad video
*Zernio::AdCreativesApi* | [**delete_partnership_ad_code**](docs/AdCreativesApi.md#delete_partnership_ad_code) | **DELETE** /v1/ads/partnership-ad-codes | Delete a partnership ad code
*Zernio::AdCreativesApi* | [**generate_ad_previews**](docs/AdCreativesApi.md#generate_ad_previews) | **POST** /v1/ads/preview | Render pre-create ad previews
*Zernio::AdCreativesApi* | [**get_ad_creative**](docs/AdCreativesApi.md#get_ad_creative) | **GET** /v1/ads/creatives/{creativeId} | Creative details
*Zernio::AdCreativesApi* | [**get_ad_media**](docs/AdCreativesApi.md#get_ad_media) | **GET** /v1/ads/{adId}/media | Direct video and image URLs for an ad
*Zernio::AdCreativesApi* | [**get_ad_previews**](docs/AdCreativesApi.md#get_ad_previews) | **GET** /v1/ads/{adId}/preview | Render previews of an existing ad
*Zernio::AdCreativesApi* | [**get_ad_video_status**](docs/AdCreativesApi.md#get_ad_video_status) | **GET** /v1/ads/videos/{videoId} | Get ad video processing status
*Zernio::AdCreativesApi* | [**list_ad_creatives**](docs/AdCreativesApi.md#list_ad_creatives) | **GET** /v1/ads/creatives | Creative library
*Zernio::AdCreativesApi* | [**list_ad_images**](docs/AdCreativesApi.md#list_ad_images) | **GET** /v1/ads/images | Ad image library
*Zernio::AdCreativesApi* | [**list_ad_videos**](docs/AdCreativesApi.md#list_ad_videos) | **GET** /v1/ads/videos | Ad video library
*Zernio::AdCreativesApi* | [**list_ads_tik_tok_identities**](docs/AdCreativesApi.md#list_ads_tik_tok_identities) | **GET** /v1/ads/tiktok-identities | List TikTok ad identities
*Zernio::AdCreativesApi* | [**list_partnership_ad_content**](docs/AdCreativesApi.md#list_partnership_ad_content) | **GET** /v1/ads/partnership-content | List partnership ad content
*Zernio::AdCreativesApi* | [**list_partnership_ad_permissions**](docs/AdCreativesApi.md#list_partnership_ad_permissions) | **GET** /v1/ads/partnership-permissions | List partnership permissions
*Zernio::AdCreativesApi* | [**list_partnership_boost_access**](docs/AdCreativesApi.md#list_partnership_boost_access) | **GET** /v1/ads/partnership-boost-access | List brands allowed to boost a post
*Zernio::AdCreativesApi* | [**list_partnership_creator_posts**](docs/AdCreativesApi.md#list_partnership_creator_posts) | **GET** /v1/ads/partnership-creator-posts | List creator posts
*Zernio::AdCreativesApi* | [**remove_partnership_approved_creator**](docs/AdCreativesApi.md#remove_partnership_approved_creator) | **DELETE** /v1/ads/partnership-approved-creators | Remove an approved creator
*Zernio::AdCreativesApi* | [**set_partnership_ad_permission**](docs/AdCreativesApi.md#set_partnership_ad_permission) | **POST** /v1/ads/partnership-permissions | Set partnership permission
*Zernio::AdCreativesApi* | [**set_partnership_boost_access**](docs/AdCreativesApi.md#set_partnership_boost_access) | **POST** /v1/ads/partnership-boost-access | Allow or stop a brand boosting a post
*Zernio::AdCreativesApi* | [**update_ad_creative**](docs/AdCreativesApi.md#update_ad_creative) | **PUT** /v1/ads/creatives/{creativeId} | Rename a creative
*Zernio::AdCreativesApi* | [**upload_ad_image**](docs/AdCreativesApi.md#upload_ad_image) | **POST** /v1/ads/images | Upload an ad image from base64
*Zernio::AdCreativesApi* | [**upload_ad_video**](docs/AdCreativesApi.md#upload_ad_video) | **POST** /v1/ads/videos | Upload an ad video
*Zernio::AdInsightsApi* | [**create_ad_insights_report**](docs/AdInsightsApi.md#create_ad_insights_report) | **POST** /v1/ads/insights/reports | Submit async insights report
*Zernio::AdInsightsApi* | [**generate_keyword_historical_metrics**](docs/AdInsightsApi.md#generate_keyword_historical_metrics) | **POST** /v1/ads/keywords/historical-metrics | Get historical keyword metrics
*Zernio::AdInsightsApi* | [**generate_keyword_ideas**](docs/AdInsightsApi.md#generate_keyword_ideas) | **POST** /v1/ads/keywords/ideas | Generate keyword ideas
*Zernio::AdInsightsApi* | [**get_ad_analytics**](docs/AdInsightsApi.md#get_ad_analytics) | **GET** /v1/ads/{adId}/analytics | Get ad analytics
*Zernio::AdInsightsApi* | [**get_ad_insights_report**](docs/AdInsightsApi.md#get_ad_insights_report) | **GET** /v1/ads/insights/reports/{reportRunId} | Poll an async insights report run
*Zernio::AdInsightsApi* | [**get_ads_search_terms**](docs/AdInsightsApi.md#get_ads_search_terms) | **GET** /v1/ads/search-terms | Search terms report
*Zernio::AdInsightsApi* | [**get_campaign_analytics**](docs/AdInsightsApi.md#get_campaign_analytics) | **GET** /v1/ads/campaigns/{campaignId}/analytics | Get campaign analytics
*Zernio::AdInsightsApi* | [**get_tik_tok_smart_plus_material_report**](docs/AdInsightsApi.md#get_tik_tok_smart_plus_material_report) | **GET** /v1/ads/tiktok-smart-plus-materials | Per-creative performance inside TikTok Smart+ ads
*Zernio::AdInsightsApi* | [**list_local_services_lead_conversations**](docs/AdInsightsApi.md#list_local_services_lead_conversations) | **GET** /v1/ads/local-services/leads/{leadId}/conversations | List lead conversations
*Zernio::AdInsightsApi* | [**list_local_services_leads**](docs/AdInsightsApi.md#list_local_services_leads) | **GET** /v1/ads/local-services/leads | Google Local Services Ads leads
*Zernio::AdInsightsApi* | [**query_ad_insights**](docs/AdInsightsApi.md#query_ad_insights) | **GET** /v1/ads/insights | Flexible live insights query
*Zernio::AdLibraryApi* | [**search_ad_library**](docs/AdLibraryApi.md#search_ad_library) | **GET** /v1/ads/library | Search the public Ad Library
*Zernio::AdRulesApi* | [**create_ad_rule**](docs/AdRulesApi.md#create_ad_rule) | **POST** /v1/ads/rules | Create an ad rule
*Zernio::AdRulesApi* | [**delete_ad_rule**](docs/AdRulesApi.md#delete_ad_rule) | **DELETE** /v1/ads/rules/{ruleId} | Delete an ad rule
*Zernio::AdRulesApi* | [**get_ad_rule**](docs/AdRulesApi.md#get_ad_rule) | **GET** /v1/ads/rules/{ruleId} | Get an ad rule
*Zernio::AdRulesApi* | [**get_ad_rule_hourly_windows**](docs/AdRulesApi.md#get_ad_rule_hourly_windows) | **GET** /v1/ads/rules/hourly-windows | Check whether an ad account has hourly windows
*Zernio::AdRulesApi* | [**list_ad_account_rule_alerts**](docs/AdRulesApi.md#list_ad_account_rule_alerts) | **GET** /v1/ads/rules/alerts | List an ad account's open alerts
*Zernio::AdRulesApi* | [**list_ad_rule_activity**](docs/AdRulesApi.md#list_ad_rule_activity) | **GET** /v1/ads/rules/activity | List every change ad rules made
*Zernio::AdRulesApi* | [**list_ad_rule_alerts**](docs/AdRulesApi.md#list_ad_rule_alerts) | **GET** /v1/ads/rules/{ruleId}/alerts | List a rule's alerts
*Zernio::AdRulesApi* | [**list_ad_rule_runs**](docs/AdRulesApi.md#list_ad_rule_runs) | **GET** /v1/ads/rules/{ruleId}/runs | List an ad rule's runs
*Zernio::AdRulesApi* | [**list_ad_rule_templates**](docs/AdRulesApi.md#list_ad_rule_templates) | **GET** /v1/ads/rules/templates | List ready-made ad rules
*Zernio::AdRulesApi* | [**list_ad_rules**](docs/AdRulesApi.md#list_ad_rules) | **GET** /v1/ads/rules | List ad rules
*Zernio::AdRulesApi* | [**preview_ad_rule**](docs/AdRulesApi.md#preview_ad_rule) | **POST** /v1/ads/rules/{ruleId}/preview | Preview an ad rule
*Zernio::AdRulesApi* | [**undo_ad_rule_activity**](docs/AdRulesApi.md#undo_ad_rule_activity) | **POST** /v1/ads/rules/activity/{activityId}/undo | Undo a change an ad rule made
*Zernio::AdRulesApi* | [**update_ad_rule**](docs/AdRulesApi.md#update_ad_rule) | **PATCH** /v1/ads/rules/{ruleId} | Update an ad rule
*Zernio::AdTargetingApi* | [**browse_ad_targeting**](docs/AdTargetingApi.md#browse_ad_targeting) | **GET** /v1/ads/targeting/browse | Browse targeting categories
*Zernio::AdTargetingApi* | [**estimate_ad_reach**](docs/AdTargetingApi.md#estimate_ad_reach) | **POST** /v1/ads/targeting/reach-estimate | Estimate audience reach
*Zernio::AdTargetingApi* | [**get_linked_in_bid_pricing**](docs/AdTargetingApi.md#get_linked_in_bid_pricing) | **POST** /v1/ads/targeting/bid-pricing | Suggested bid and budget bounds
*Zernio::AdTargetingApi* | [**get_linked_in_supply_forecast**](docs/AdTargetingApi.md#get_linked_in_supply_forecast) | **POST** /v1/ads/targeting/supply-forecast | Forecast ad delivery
*Zernio::AdTargetingApi* | [**search_ad_interests**](docs/AdTargetingApi.md#search_ad_interests) | **GET** /v1/ads/interests | Search targeting interests
*Zernio::AdTargetingApi* | [**search_ad_targeting**](docs/AdTargetingApi.md#search_ad_targeting) | **GET** /v1/ads/targeting/search | Search targeting options
*Zernio::AnalyticsApi* | [**cancel_tracking_window**](docs/AnalyticsApi.md#cancel_tracking_window) | **DELETE** /v1/analytics/tracking/{windowId} | Cancel a tracking window
*Zernio::AnalyticsApi* | [**get_analytics**](docs/AnalyticsApi.md#get_analytics) | **GET** /v1/analytics | Get post analytics
*Zernio::AnalyticsApi* | [**get_analytics_dashboard**](docs/AnalyticsApi.md#get_analytics_dashboard) | **GET** /v1/analytics/dashboard | Get an analytics dashboard
*Zernio::AnalyticsApi* | [**get_analytics_delta**](docs/AnalyticsApi.md#get_analytics_delta) | **GET** /v1/analytics/delta | Analytics changed since a cursor
*Zernio::AnalyticsApi* | [**get_analytics_share_card**](docs/AnalyticsApi.md#get_analytics_share_card) | **GET** /v1/analytics/share-card | Get a period's shareable stats
*Zernio::AnalyticsApi* | [**get_analytics_share_card_image**](docs/AnalyticsApi.md#get_analytics_share_card_image) | **GET** /v1/analytics/share-card/image | Get a period's share card image
*Zernio::AnalyticsApi* | [**get_best_time_to_post**](docs/AnalyticsApi.md#get_best_time_to_post) | **GET** /v1/analytics/best-time | Get best times to post
*Zernio::AnalyticsApi* | [**get_campaign_manager_floodlight_report**](docs/AnalyticsApi.md#get_campaign_manager_floodlight_report) | **GET** /v1/analytics/campaignmanager360/reports/floodlight | Get a Campaign Manager 360 Floodlight report
*Zernio::AnalyticsApi* | [**get_campaign_manager_standard_report**](docs/AnalyticsApi.md#get_campaign_manager_standard_report) | **GET** /v1/analytics/campaignmanager360/reports/standard | Get a Campaign Manager 360 standard report
*Zernio::AnalyticsApi* | [**get_content_decay**](docs/AnalyticsApi.md#get_content_decay) | **GET** /v1/analytics/content-decay | Get content performance decay
*Zernio::AnalyticsApi* | [**get_content_format_breakdown**](docs/AnalyticsApi.md#get_content_format_breakdown) | **GET** /v1/analytics/format-breakdown | Get performance by content format
*Zernio::AnalyticsApi* | [**get_daily_metrics**](docs/AnalyticsApi.md#get_daily_metrics) | **GET** /v1/analytics/daily-metrics | Get daily aggregated metrics
*Zernio::AnalyticsApi* | [**get_facebook_demographics**](docs/AnalyticsApi.md#get_facebook_demographics) | **GET** /v1/analytics/facebook/demographics | Get Facebook Page demographics
*Zernio::AnalyticsApi* | [**get_facebook_page_insights**](docs/AnalyticsApi.md#get_facebook_page_insights) | **GET** /v1/analytics/facebook/page-insights | Get Facebook Page insights
*Zernio::AnalyticsApi* | [**get_facebook_post_earnings**](docs/AnalyticsApi.md#get_facebook_post_earnings) | **GET** /v1/analytics/facebook/post-earnings | Get Facebook post monetization earnings
*Zernio::AnalyticsApi* | [**get_facebook_post_reactions**](docs/AnalyticsApi.md#get_facebook_post_reactions) | **GET** /v1/accounts/{accountId}/facebook-post-reactions | Get Facebook post reactions
*Zernio::AnalyticsApi* | [**get_follower_stats**](docs/AnalyticsApi.md#get_follower_stats) | **GET** /v1/accounts/follower-stats | Get follower stats
*Zernio::AnalyticsApi* | [**get_google_analytics_metadata**](docs/AnalyticsApi.md#get_google_analytics_metadata) | **GET** /v1/analytics/googleanalytics/metadata | List Google Analytics (GA4) dimensions and metrics
*Zernio::AnalyticsApi* | [**get_google_business_performance**](docs/AnalyticsApi.md#get_google_business_performance) | **GET** /v1/analytics/googlebusiness/performance | Get Google Business Profile performance metrics
*Zernio::AnalyticsApi* | [**get_google_business_search_keywords**](docs/AnalyticsApi.md#get_google_business_search_keywords) | **GET** /v1/analytics/googlebusiness/search-keywords | Get Google Business Profile search keywords
*Zernio::AnalyticsApi* | [**get_instagram_account_insights**](docs/AnalyticsApi.md#get_instagram_account_insights) | **GET** /v1/analytics/instagram/account-insights | Get Instagram insights
*Zernio::AnalyticsApi* | [**get_instagram_demographics**](docs/AnalyticsApi.md#get_instagram_demographics) | **GET** /v1/analytics/instagram/demographics | Get Instagram demographics
*Zernio::AnalyticsApi* | [**get_instagram_follower_history**](docs/AnalyticsApi.md#get_instagram_follower_history) | **GET** /v1/analytics/instagram/follower-history | Get Instagram follower history
*Zernio::AnalyticsApi* | [**get_instagram_online_followers**](docs/AnalyticsApi.md#get_instagram_online_followers) | **GET** /v1/analytics/instagram/online-followers | Get Instagram online followers
*Zernio::AnalyticsApi* | [**get_linked_in_aggregate_analytics**](docs/AnalyticsApi.md#get_linked_in_aggregate_analytics) | **GET** /v1/accounts/{accountId}/linkedin-aggregate-analytics | Get LinkedIn aggregate stats
*Zernio::AnalyticsApi* | [**get_linked_in_demographics**](docs/AnalyticsApi.md#get_linked_in_demographics) | **GET** /v1/analytics/linkedin/demographics | Get LinkedIn organization follower demographics
*Zernio::AnalyticsApi* | [**get_linked_in_org_aggregate_analytics**](docs/AnalyticsApi.md#get_linked_in_org_aggregate_analytics) | **GET** /v1/analytics/linkedin/org-aggregate-analytics | Get LinkedIn org analytics
*Zernio::AnalyticsApi* | [**get_linked_in_post_analytics**](docs/AnalyticsApi.md#get_linked_in_post_analytics) | **GET** /v1/accounts/{accountId}/linkedin-post-analytics | Get LinkedIn post stats
*Zernio::AnalyticsApi* | [**get_linked_in_post_reactions**](docs/AnalyticsApi.md#get_linked_in_post_reactions) | **GET** /v1/accounts/{accountId}/linkedin-post-reactions | Get LinkedIn post reactions
*Zernio::AnalyticsApi* | [**get_pinterest_account_insights**](docs/AnalyticsApi.md#get_pinterest_account_insights) | **GET** /v1/analytics/pinterest/account-insights | Get Pinterest account-level insights
*Zernio::AnalyticsApi* | [**get_post_authenticity**](docs/AnalyticsApi.md#get_post_authenticity) | **GET** /v1/posts/{postId}/authenticity | Get a post's authenticity score
*Zernio::AnalyticsApi* | [**get_post_samples**](docs/AnalyticsApi.md#get_post_samples) | **GET** /v1/analytics/samples | Get post samples
*Zernio::AnalyticsApi* | [**get_post_timeline**](docs/AnalyticsApi.md#get_post_timeline) | **GET** /v1/analytics/post-timeline | Get post analytics timeline
*Zernio::AnalyticsApi* | [**get_posting_frequency**](docs/AnalyticsApi.md#get_posting_frequency) | **GET** /v1/analytics/posting-frequency | Get frequency vs engagement
*Zernio::AnalyticsApi* | [**get_tik_tok_account_insights**](docs/AnalyticsApi.md#get_tik_tok_account_insights) | **GET** /v1/analytics/tiktok/account-insights | Get TikTok account-level insights
*Zernio::AnalyticsApi* | [**get_tik_tok_demographics**](docs/AnalyticsApi.md#get_tik_tok_demographics) | **GET** /v1/analytics/tiktok/demographics | Get TikTok follower demographics
*Zernio::AnalyticsApi* | [**get_tracking_window**](docs/AnalyticsApi.md#get_tracking_window) | **GET** /v1/analytics/tracking/{windowId} | Get a tracking window
*Zernio::AnalyticsApi* | [**get_you_tube_channel_insights**](docs/AnalyticsApi.md#get_you_tube_channel_insights) | **GET** /v1/analytics/youtube/channel-insights | Get YouTube channel insights
*Zernio::AnalyticsApi* | [**get_you_tube_daily_views**](docs/AnalyticsApi.md#get_you_tube_daily_views) | **GET** /v1/analytics/youtube/daily-views | Get YouTube daily views
*Zernio::AnalyticsApi* | [**get_you_tube_demographics**](docs/AnalyticsApi.md#get_you_tube_demographics) | **GET** /v1/analytics/youtube/demographics | Get YouTube demographics
*Zernio::AnalyticsApi* | [**get_you_tube_video_retention**](docs/AnalyticsApi.md#get_you_tube_video_retention) | **GET** /v1/analytics/youtube/video-retention | Get YouTube video retention curve
*Zernio::AnalyticsApi* | [**inspect_google_search_console_url**](docs/AnalyticsApi.md#inspect_google_search_console_url) | **POST** /v1/analytics/googlesearchconsole/url-inspection | Inspect a URL in Google Search Console
*Zernio::AnalyticsApi* | [**list_external_posts**](docs/AnalyticsApi.md#list_external_posts) | **GET** /v1/external-posts | List an account's synced posts
*Zernio::AnalyticsApi* | [**list_facebook_tagged_posts**](docs/AnalyticsApi.md#list_facebook_tagged_posts) | **GET** /v1/accounts/{accountId}/facebook-tagged-posts | List the posts a Facebook Page is tagged in
*Zernio::AnalyticsApi* | [**list_facebook_visitor_posts**](docs/AnalyticsApi.md#list_facebook_visitor_posts) | **GET** /v1/accounts/{accountId}/facebook-visitor-posts | List visitor posts on a Facebook Page
*Zernio::AnalyticsApi* | [**list_google_search_console_sitemaps**](docs/AnalyticsApi.md#list_google_search_console_sitemaps) | **GET** /v1/analytics/googlesearchconsole/sitemaps | List Google Search Console sitemaps
*Zernio::AnalyticsApi* | [**list_post_authenticity**](docs/AnalyticsApi.md#list_post_authenticity) | **GET** /v1/analytics/authenticity | List authenticity scores
*Zernio::AnalyticsApi* | [**list_tracking_windows**](docs/AnalyticsApi.md#list_tracking_windows) | **GET** /v1/analytics/tracking | List tracking windows
*Zernio::AnalyticsApi* | [**open_tracking_window**](docs/AnalyticsApi.md#open_tracking_window) | **POST** /v1/analytics/tracking | Open a tracking window
*Zernio::AnalyticsApi* | [**query_google_search_console_search_analytics**](docs/AnalyticsApi.md#query_google_search_console_search_analytics) | **POST** /v1/analytics/googlesearchconsole/search-analytics | Query Google Search Console search analytics
*Zernio::AnalyticsApi* | [**run_google_analytics_realtime_report**](docs/AnalyticsApi.md#run_google_analytics_realtime_report) | **POST** /v1/analytics/googleanalytics/realtime | Run a Google Analytics (GA4) realtime report
*Zernio::AnalyticsApi* | [**run_google_analytics_report**](docs/AnalyticsApi.md#run_google_analytics_report) | **POST** /v1/analytics/googleanalytics/report | Run a Google Analytics (GA4) report
*Zernio::AnalyticsApi* | [**sync_external_posts**](docs/AnalyticsApi.md#sync_external_posts) | **POST** /v1/posts/sync-external | Sync an external post
*Zernio::AutomationsApi* | [**activate_automation**](docs/AutomationsApi.md#activate_automation) | **POST** /v1/automations/{automationId}/activate | Turn an automation on
*Zernio::AutomationsApi* | [**approve_automation_approval**](docs/AutomationsApi.md#approve_automation_approval) | **POST** /v1/automations/{automationId}/approvals/{approvalId}/approve | Approve an approval request
*Zernio::AutomationsApi* | [**backtest_automation**](docs/AutomationsApi.md#backtest_automation) | **POST** /v1/automations/{automationId}/backtest | Backtest a saved automation
*Zernio::AutomationsApi* | [**backtest_automation_draft**](docs/AutomationsApi.md#backtest_automation_draft) | **POST** /v1/automations/backtest | Backtest an unsaved automation
*Zernio::AutomationsApi* | [**create_automation**](docs/AutomationsApi.md#create_automation) | **POST** /v1/automations | Create an automation
*Zernio::AutomationsApi* | [**create_automation_template**](docs/AutomationsApi.md#create_automation_template) | **POST** /v1/automations/templates | Create an automation template
*Zernio::AutomationsApi* | [**delete_ai_provider_key**](docs/AutomationsApi.md#delete_ai_provider_key) | **DELETE** /v1/me/ai-providers/{provider} | Remove an AI provider key
*Zernio::AutomationsApi* | [**delete_automation**](docs/AutomationsApi.md#delete_automation) | **DELETE** /v1/automations/{automationId} | Delete an automation
*Zernio::AutomationsApi* | [**delete_automation_template**](docs/AutomationsApi.md#delete_automation_template) | **DELETE** /v1/automations/templates/{templateId} | Delete an automation template
*Zernio::AutomationsApi* | [**get_automation**](docs/AutomationsApi.md#get_automation) | **GET** /v1/automations/{automationId} | Get an automation
*Zernio::AutomationsApi* | [**get_automation_approval**](docs/AutomationsApi.md#get_automation_approval) | **GET** /v1/automations/{automationId}/approvals/{approvalId} | Get an approval request
*Zernio::AutomationsApi* | [**get_automation_catalog**](docs/AutomationsApi.md#get_automation_catalog) | **GET** /v1/automations/catalog | Get the automations catalog
*Zernio::AutomationsApi* | [**get_automation_controls**](docs/AutomationsApi.md#get_automation_controls) | **GET** /v1/automations/controls | Get automation controls
*Zernio::AutomationsApi* | [**get_automation_run**](docs/AutomationsApi.md#get_automation_run) | **GET** /v1/automations/{automationId}/runs/{runId} | Get one run of an automation
*Zernio::AutomationsApi* | [**get_automation_template**](docs/AutomationsApi.md#get_automation_template) | **GET** /v1/automations/templates/{templateId} | Get an automation template
*Zernio::AutomationsApi* | [**get_automation_test_sample**](docs/AutomationsApi.md#get_automation_test_sample) | **GET** /v1/automations/{automationId}/test/sample | Get a sample test body for an automation
*Zernio::AutomationsApi* | [**get_shared_automation_template**](docs/AutomationsApi.md#get_shared_automation_template) | **GET** /v1/automations/templates/shared/{shareToken} | Get a shared automation template
*Zernio::AutomationsApi* | [**get_zernio_automation_template**](docs/AutomationsApi.md#get_zernio_automation_template) | **GET** /v1/automations/templates/zernio/{templateId} | Get a Zernio automation template
*Zernio::AutomationsApi* | [**install_automation_template**](docs/AutomationsApi.md#install_automation_template) | **POST** /v1/automations/templates/{templateId}/install | Install an automation template
*Zernio::AutomationsApi* | [**install_shared_automation_template**](docs/AutomationsApi.md#install_shared_automation_template) | **POST** /v1/automations/templates/shared/{shareToken}/install | Install a shared automation template
*Zernio::AutomationsApi* | [**install_zernio_automation_template**](docs/AutomationsApi.md#install_zernio_automation_template) | **POST** /v1/automations/templates/zernio/{templateId}/install | Install a Zernio automation template
*Zernio::AutomationsApi* | [**list_ai_provider_keys**](docs/AutomationsApi.md#list_ai_provider_keys) | **GET** /v1/me/ai-providers | List AI provider keys
*Zernio::AutomationsApi* | [**list_automation_actions**](docs/AutomationsApi.md#list_automation_actions) | **GET** /v1/automations/actions | List automation actions
*Zernio::AutomationsApi* | [**list_automation_approvals**](docs/AutomationsApi.md#list_automation_approvals) | **GET** /v1/automations/{automationId}/approvals | List an automation's approval requests
*Zernio::AutomationsApi* | [**list_automation_checks**](docs/AutomationsApi.md#list_automation_checks) | **GET** /v1/automations/{automationId}/checks | List an automation's checks
*Zernio::AutomationsApi* | [**list_automation_runs**](docs/AutomationsApi.md#list_automation_runs) | **GET** /v1/automations/{automationId}/runs | List an automation's runs
*Zernio::AutomationsApi* | [**list_automation_templates**](docs/AutomationsApi.md#list_automation_templates) | **GET** /v1/automations/templates | List automation templates
*Zernio::AutomationsApi* | [**list_automations**](docs/AutomationsApi.md#list_automations) | **GET** /v1/automations | List automations
*Zernio::AutomationsApi* | [**pause_automation**](docs/AutomationsApi.md#pause_automation) | **POST** /v1/automations/{automationId}/pause | Turn an automation off
*Zernio::AutomationsApi* | [**preview_automation**](docs/AutomationsApi.md#preview_automation) | **POST** /v1/automations/{automationId}/preview | Preview a saved automation
*Zernio::AutomationsApi* | [**preview_automation_draft**](docs/AutomationsApi.md#preview_automation_draft) | **POST** /v1/automations/preview | Preview an unsaved automation
*Zernio::AutomationsApi* | [**reject_automation_approval**](docs/AutomationsApi.md#reject_automation_approval) | **POST** /v1/automations/{automationId}/approvals/{approvalId}/reject | Reject an approval request
*Zernio::AutomationsApi* | [**set_ai_provider_key**](docs/AutomationsApi.md#set_ai_provider_key) | **PUT** /v1/me/ai-providers/{provider} | Set an AI provider key
*Zernio::AutomationsApi* | [**take_over_automation**](docs/AutomationsApi.md#take_over_automation) | **POST** /v1/automations/{automationId}/take-over | Take over an automation
*Zernio::AutomationsApi* | [**test_automation**](docs/AutomationsApi.md#test_automation) | **POST** /v1/automations/{automationId}/test | Test an automation on a sample event
*Zernio::AutomationsApi* | [**update_ai_provider_fallback**](docs/AutomationsApi.md#update_ai_provider_fallback) | **PATCH** /v1/me/ai-providers | Let members use the workspace's AI keys
*Zernio::AutomationsApi* | [**update_automation**](docs/AutomationsApi.md#update_automation) | **PATCH** /v1/automations/{automationId} | Edit an automation
*Zernio::AutomationsApi* | [**update_automation_ad_account_controls**](docs/AutomationsApi.md#update_automation_ad_account_controls) | **PATCH** /v1/automations/controls/ad-accounts | Update one ad account's controls
*Zernio::AutomationsApi* | [**update_automation_controls**](docs/AutomationsApi.md#update_automation_controls) | **PATCH** /v1/automations/controls | Turn every ad automation off or on
*Zernio::AutomationsApi* | [**update_automation_template**](docs/AutomationsApi.md#update_automation_template) | **PATCH** /v1/automations/templates/{templateId} | Update an automation template
*Zernio::BlogsApi* | [**create_blog**](docs/BlogsApi.md#create_blog) | **POST** /v1/accounts/{accountId}/blogs | Create a blog
*Zernio::BlogsApi* | [**create_blog_article**](docs/BlogsApi.md#create_blog_article) | **POST** /v1/accounts/{accountId}/blogs/{blogId}/articles | Create a blog article
*Zernio::BlogsApi* | [**delete_blog**](docs/BlogsApi.md#delete_blog) | **DELETE** /v1/accounts/{accountId}/blogs/{blogId} | Delete a blog
*Zernio::BlogsApi* | [**delete_blog_article**](docs/BlogsApi.md#delete_blog_article) | **DELETE** /v1/accounts/{accountId}/blogs/{blogId}/articles/{articleId} | Delete a blog article
*Zernio::BlogsApi* | [**get_blog**](docs/BlogsApi.md#get_blog) | **GET** /v1/accounts/{accountId}/blogs/{blogId} | Get a blog
*Zernio::BlogsApi* | [**get_blog_article**](docs/BlogsApi.md#get_blog_article) | **GET** /v1/accounts/{accountId}/blogs/{blogId}/articles/{articleId} | Get a blog article
*Zernio::BlogsApi* | [**list_blog_articles**](docs/BlogsApi.md#list_blog_articles) | **GET** /v1/accounts/{accountId}/blogs/{blogId}/articles | List blog articles
*Zernio::BlogsApi* | [**list_blogs**](docs/BlogsApi.md#list_blogs) | **GET** /v1/accounts/{accountId}/blogs | List blogs
*Zernio::BlogsApi* | [**update_blog**](docs/BlogsApi.md#update_blog) | **PATCH** /v1/accounts/{accountId}/blogs/{blogId} | Update a blog
*Zernio::BlogsApi* | [**update_blog_article**](docs/BlogsApi.md#update_blog_article) | **PATCH** /v1/accounts/{accountId}/blogs/{blogId}/articles/{articleId} | Update a blog article
*Zernio::BrandedCallingApi* | [**attach_branded_calling_numbers**](docs/BrandedCallingApi.md#attach_branded_calling_numbers) | **POST** /v1/branded-calling/identities/{id}/numbers | Attach numbers to a verified identity
*Zernio::BrandedCallingApi* | [**confirm_branded_calling_authorizer_email**](docs/BrandedCallingApi.md#confirm_branded_calling_authorizer_email) | **POST** /v1/branded-calling/identities/{id}/verify-email/confirm | Confirm the authorizer's code
*Zernio::BrandedCallingApi* | [**create_branded_calling_enterprise**](docs/BrandedCallingApi.md#create_branded_calling_enterprise) | **POST** /v1/branded-calling/enterprises | Register a business for Branded Calling
*Zernio::BrandedCallingApi* | [**create_branded_calling_identity**](docs/BrandedCallingApi.md#create_branded_calling_identity) | **POST** /v1/branded-calling/identities | Create a caller identity
*Zernio::BrandedCallingApi* | [**delete_branded_calling_enterprise**](docs/BrandedCallingApi.md#delete_branded_calling_enterprise) | **DELETE** /v1/branded-calling/enterprises/{id} | Delete a registered business
*Zernio::BrandedCallingApi* | [**delete_branded_calling_identity**](docs/BrandedCallingApi.md#delete_branded_calling_identity) | **DELETE** /v1/branded-calling/identities/{id} | Delete a caller identity
*Zernio::BrandedCallingApi* | [**detach_branded_calling_numbers**](docs/BrandedCallingApi.md#detach_branded_calling_numbers) | **DELETE** /v1/branded-calling/identities/{id}/numbers | Detach numbers from an identity
*Zernio::BrandedCallingApi* | [**get_branded_calling_enterprise**](docs/BrandedCallingApi.md#get_branded_calling_enterprise) | **GET** /v1/branded-calling/enterprises/{id} | Get a registered business
*Zernio::BrandedCallingApi* | [**get_branded_calling_identity**](docs/BrandedCallingApi.md#get_branded_calling_identity) | **GET** /v1/branded-calling/identities/{id} | Get a caller identity
*Zernio::BrandedCallingApi* | [**list_branded_calling_call_reasons**](docs/BrandedCallingApi.md#list_branded_calling_call_reasons) | **GET** /v1/branded-calling/call-reasons | List pre-approved call reasons
*Zernio::BrandedCallingApi* | [**list_branded_calling_enterprises**](docs/BrandedCallingApi.md#list_branded_calling_enterprises) | **GET** /v1/branded-calling/enterprises | List registered businesses
*Zernio::BrandedCallingApi* | [**list_branded_calling_identities**](docs/BrandedCallingApi.md#list_branded_calling_identities) | **GET** /v1/branded-calling/identities | List caller identities
*Zernio::BrandedCallingApi* | [**list_branded_calling_identity_numbers**](docs/BrandedCallingApi.md#list_branded_calling_identity_numbers) | **GET** /v1/branded-calling/identities/{id}/numbers | List the numbers on a caller identity
*Zernio::BrandedCallingApi* | [**preflight_branded_calling_identity**](docs/BrandedCallingApi.md#preflight_branded_calling_identity) | **POST** /v1/branded-calling/identities/preflight | Dry-run a caller identity before creating it
*Zernio::BrandedCallingApi* | [**resend_branded_calling_authorizer_code**](docs/BrandedCallingApi.md#resend_branded_calling_authorizer_code) | **POST** /v1/branded-calling/identities/{id}/verify-email | Resend the authorizer's code
*Zernio::BrandedCallingApi* | [**share_branded_calling_identity_form**](docs/BrandedCallingApi.md#share_branded_calling_identity_form) | **POST** /v1/branded-calling/share | Create a caller identity share link
*Zernio::BrandedCallingApi* | [**update_branded_calling_identity**](docs/BrandedCallingApi.md#update_branded_calling_identity) | **PATCH** /v1/branded-calling/identities/{id} | Edit or resubmit a caller identity
*Zernio::BroadcastsApi* | [**add_broadcast_recipients**](docs/BroadcastsApi.md#add_broadcast_recipients) | **POST** /v1/broadcasts/{broadcastId}/recipients | Add recipients to a broadcast
*Zernio::BroadcastsApi* | [**cancel_broadcast**](docs/BroadcastsApi.md#cancel_broadcast) | **POST** /v1/broadcasts/{broadcastId}/cancel | Cancel broadcast
*Zernio::BroadcastsApi* | [**create_broadcast**](docs/BroadcastsApi.md#create_broadcast) | **POST** /v1/broadcasts | Create broadcast draft
*Zernio::BroadcastsApi* | [**delete_broadcast**](docs/BroadcastsApi.md#delete_broadcast) | **DELETE** /v1/broadcasts/{broadcastId} | Delete broadcast
*Zernio::BroadcastsApi* | [**get_broadcast**](docs/BroadcastsApi.md#get_broadcast) | **GET** /v1/broadcasts/{broadcastId} | Get broadcast details
*Zernio::BroadcastsApi* | [**list_broadcast_recipients**](docs/BroadcastsApi.md#list_broadcast_recipients) | **GET** /v1/broadcasts/{broadcastId}/recipients | List broadcast recipients
*Zernio::BroadcastsApi* | [**list_broadcasts**](docs/BroadcastsApi.md#list_broadcasts) | **GET** /v1/broadcasts | List broadcasts
*Zernio::BroadcastsApi* | [**schedule_broadcast**](docs/BroadcastsApi.md#schedule_broadcast) | **POST** /v1/broadcasts/{broadcastId}/schedule | Schedule broadcast for later
*Zernio::BroadcastsApi* | [**send_broadcast**](docs/BroadcastsApi.md#send_broadcast) | **POST** /v1/broadcasts/{broadcastId}/send | Send broadcast now
*Zernio::BroadcastsApi* | [**update_broadcast**](docs/BroadcastsApi.md#update_broadcast) | **PATCH** /v1/broadcasts/{broadcastId} | Update broadcast
*Zernio::BusinessAgentApi* | [**add_business_agent_allowlist_entry**](docs/BusinessAgentApi.md#add_business_agent_allowlist_entry) | **POST** /v1/accounts/{accountId}/business-agent/allowlist | Allowlist a consumer
*Zernio::BusinessAgentApi* | [**add_business_agent_website**](docs/BusinessAgentApi.md#add_business_agent_website) | **POST** /v1/accounts/{accountId}/business-agent/websites | Add a website to crawl
*Zernio::BusinessAgentApi* | [**create_business_agent_connector**](docs/BusinessAgentApi.md#create_business_agent_connector) | **POST** /v1/accounts/{accountId}/business-agent/connectors | Create a connector
*Zernio::BusinessAgentApi* | [**create_business_agent_connector_tool**](docs/BusinessAgentApi.md#create_business_agent_connector_tool) | **POST** /v1/accounts/{accountId}/business-agent/connectors/{connectorId}/tools | Create a connector tool
*Zernio::BusinessAgentApi* | [**create_business_agent_faq**](docs/BusinessAgentApi.md#create_business_agent_faq) | **POST** /v1/accounts/{accountId}/business-agent/faqs | Create a FAQ
*Zernio::BusinessAgentApi* | [**create_business_agent_skill**](docs/BusinessAgentApi.md#create_business_agent_skill) | **POST** /v1/accounts/{accountId}/business-agent/skills | Create a skill
*Zernio::BusinessAgentApi* | [**create_business_agent_ui_skill**](docs/BusinessAgentApi.md#create_business_agent_ui_skill) | **POST** /v1/accounts/{accountId}/business-agent/ui-skills | Create a UI skill
*Zernio::BusinessAgentApi* | [**delete_business_agent_connector**](docs/BusinessAgentApi.md#delete_business_agent_connector) | **DELETE** /v1/accounts/{accountId}/business-agent/connectors/{connectorId} | Delete a connector
*Zernio::BusinessAgentApi* | [**delete_business_agent_connector_tool**](docs/BusinessAgentApi.md#delete_business_agent_connector_tool) | **DELETE** /v1/accounts/{accountId}/business-agent/connectors/{connectorId}/tools/{toolId} | Delete a connector tool
*Zernio::BusinessAgentApi* | [**delete_business_agent_faq**](docs/BusinessAgentApi.md#delete_business_agent_faq) | **DELETE** /v1/accounts/{accountId}/business-agent/faqs/{faqId} | Delete a FAQ
*Zernio::BusinessAgentApi* | [**delete_business_agent_file**](docs/BusinessAgentApi.md#delete_business_agent_file) | **DELETE** /v1/accounts/{accountId}/business-agent/files/{fileId} | Delete a knowledge file
*Zernio::BusinessAgentApi* | [**delete_business_agent_skill**](docs/BusinessAgentApi.md#delete_business_agent_skill) | **DELETE** /v1/accounts/{accountId}/business-agent/skills/{skillId} | Delete a skill
*Zernio::BusinessAgentApi* | [**delete_business_agent_ui_skill**](docs/BusinessAgentApi.md#delete_business_agent_ui_skill) | **DELETE** /v1/accounts/{accountId}/business-agent/ui-skills/{uiSkillId} | Delete a UI skill
*Zernio::BusinessAgentApi* | [**delete_business_agent_website**](docs/BusinessAgentApi.md#delete_business_agent_website) | **DELETE** /v1/accounts/{accountId}/business-agent/websites/{websiteId} | Remove a crawled website
*Zernio::BusinessAgentApi* | [**get_business_agent_budget**](docs/BusinessAgentApi.md#get_business_agent_budget) | **GET** /v1/accounts/{accountId}/business-agent/budget | Get usage budgets
*Zernio::BusinessAgentApi* | [**get_business_agent_business_information**](docs/BusinessAgentApi.md#get_business_agent_business_information) | **GET** /v1/accounts/{accountId}/business-agent/business-information | Get business information
*Zernio::BusinessAgentApi* | [**get_business_agent_connector**](docs/BusinessAgentApi.md#get_business_agent_connector) | **GET** /v1/accounts/{accountId}/business-agent/connectors/{connectorId} | Get a connector
*Zernio::BusinessAgentApi* | [**get_business_agent_connector_logs**](docs/BusinessAgentApi.md#get_business_agent_connector_logs) | **GET** /v1/accounts/{accountId}/business-agent/connectors/{connectorId}/logs | Get connector failure logs
*Zernio::BusinessAgentApi* | [**get_business_agent_connector_tool**](docs/BusinessAgentApi.md#get_business_agent_connector_tool) | **GET** /v1/accounts/{accountId}/business-agent/connectors/{connectorId}/tools/{toolId} | Get a connector tool
*Zernio::BusinessAgentApi* | [**get_business_agent_event**](docs/BusinessAgentApi.md#get_business_agent_event) | **GET** /v1/accounts/{accountId}/business-agent/events/{eventId} | Get a business event status
*Zernio::BusinessAgentApi* | [**get_business_agent_faq**](docs/BusinessAgentApi.md#get_business_agent_faq) | **GET** /v1/accounts/{accountId}/business-agent/faqs/{faqId} | Get a FAQ
*Zernio::BusinessAgentApi* | [**get_business_agent_file**](docs/BusinessAgentApi.md#get_business_agent_file) | **GET** /v1/accounts/{accountId}/business-agent/files/{fileId} | Get a knowledge file
*Zernio::BusinessAgentApi* | [**get_business_agent_skill**](docs/BusinessAgentApi.md#get_business_agent_skill) | **GET** /v1/accounts/{accountId}/business-agent/skills/{skillId} | Get a skill
*Zernio::BusinessAgentApi* | [**get_business_agent_status**](docs/BusinessAgentApi.md#get_business_agent_status) | **GET** /v1/accounts/{accountId}/business-agent | Get agent setup status
*Zernio::BusinessAgentApi* | [**get_business_agent_ui_skill**](docs/BusinessAgentApi.md#get_business_agent_ui_skill) | **GET** /v1/accounts/{accountId}/business-agent/ui-skills/{uiSkillId} | Get a UI skill
*Zernio::BusinessAgentApi* | [**get_business_agent_website**](docs/BusinessAgentApi.md#get_business_agent_website) | **GET** /v1/accounts/{accountId}/business-agent/websites/{websiteId} | Get a crawled website
*Zernio::BusinessAgentApi* | [**list_business_agent_allowlist**](docs/BusinessAgentApi.md#list_business_agent_allowlist) | **GET** /v1/accounts/{accountId}/business-agent/allowlist | List allowlisted consumers
*Zernio::BusinessAgentApi* | [**list_business_agent_connector_tools**](docs/BusinessAgentApi.md#list_business_agent_connector_tools) | **GET** /v1/accounts/{accountId}/business-agent/connectors/{connectorId}/tools | List connector tools
*Zernio::BusinessAgentApi* | [**list_business_agent_connectors**](docs/BusinessAgentApi.md#list_business_agent_connectors) | **GET** /v1/accounts/{accountId}/business-agent/connectors | List connectors
*Zernio::BusinessAgentApi* | [**list_business_agent_faqs**](docs/BusinessAgentApi.md#list_business_agent_faqs) | **GET** /v1/accounts/{accountId}/business-agent/faqs | List FAQs
*Zernio::BusinessAgentApi* | [**list_business_agent_files**](docs/BusinessAgentApi.md#list_business_agent_files) | **GET** /v1/accounts/{accountId}/business-agent/files | List knowledge files
*Zernio::BusinessAgentApi* | [**list_business_agent_settings**](docs/BusinessAgentApi.md#list_business_agent_settings) | **GET** /v1/accounts/{accountId}/business-agent/settings | List agent settings
*Zernio::BusinessAgentApi* | [**list_business_agent_skills**](docs/BusinessAgentApi.md#list_business_agent_skills) | **GET** /v1/accounts/{accountId}/business-agent/skills | List skills
*Zernio::BusinessAgentApi* | [**list_business_agent_ui_skills**](docs/BusinessAgentApi.md#list_business_agent_ui_skills) | **GET** /v1/accounts/{accountId}/business-agent/ui-skills | List UI skills
*Zernio::BusinessAgentApi* | [**list_business_agent_websites**](docs/BusinessAgentApi.md#list_business_agent_websites) | **GET** /v1/accounts/{accountId}/business-agent/websites | List crawled websites
*Zernio::BusinessAgentApi* | [**onboard_business_agent**](docs/BusinessAgentApi.md#onboard_business_agent) | **POST** /v1/accounts/{accountId}/business-agent/onboard | Create the agent
*Zernio::BusinessAgentApi* | [**read_business_agent_evals**](docs/BusinessAgentApi.md#read_business_agent_evals) | **GET** /v1/accounts/{accountId}/business-agent/evals | Read evaluation data
*Zernio::BusinessAgentApi* | [**refresh_business_agent_connector_tools**](docs/BusinessAgentApi.md#refresh_business_agent_connector_tools) | **POST** /v1/accounts/{accountId}/business-agent/connectors/{connectorId}/refresh-tools | Refresh MCP connector tools
*Zernio::BusinessAgentApi* | [**remove_business_agent_allowlist_entry**](docs/BusinessAgentApi.md#remove_business_agent_allowlist_entry) | **DELETE** /v1/accounts/{accountId}/business-agent/allowlist/{entryId} | Remove an allowlisted consumer
*Zernio::BusinessAgentApi* | [**replace_business_agent_budget**](docs/BusinessAgentApi.md#replace_business_agent_budget) | **PUT** /v1/accounts/{accountId}/business-agent/budget | Replace usage budgets
*Zernio::BusinessAgentApi* | [**replace_business_agent_business_information**](docs/BusinessAgentApi.md#replace_business_agent_business_information) | **PUT** /v1/accounts/{accountId}/business-agent/business-information | Replace business information
*Zernio::BusinessAgentApi* | [**reset_business_agent_business_information**](docs/BusinessAgentApi.md#reset_business_agent_business_information) | **DELETE** /v1/accounts/{accountId}/business-agent/business-information | Reset business information
*Zernio::BusinessAgentApi* | [**run_business_agent_connector_tool**](docs/BusinessAgentApi.md#run_business_agent_connector_tool) | **POST** /v1/accounts/{accountId}/business-agent/connectors/{connectorId}/tools/{toolId}/run | Run a connector tool once
*Zernio::BusinessAgentApi* | [**send_business_agent_event**](docs/BusinessAgentApi.md#send_business_agent_event) | **POST** /v1/accounts/{accountId}/business-agent/events | Send a business event
*Zernio::BusinessAgentApi* | [**send_business_agent_test_message**](docs/BusinessAgentApi.md#send_business_agent_test_message) | **POST** /v1/accounts/{accountId}/business-agent/test-messages | Send a test message
*Zernio::BusinessAgentApi* | [**set_business_agent_connector_credentials**](docs/BusinessAgentApi.md#set_business_agent_connector_credentials) | **POST** /v1/accounts/{accountId}/business-agent/connectors/{connectorId}/credentials | Set connector credentials
*Zernio::BusinessAgentApi* | [**start_business_agent_eval_run**](docs/BusinessAgentApi.md#start_business_agent_eval_run) | **POST** /v1/accounts/{accountId}/business-agent/evals | Start an evaluation run
*Zernio::BusinessAgentApi* | [**update_business_agent_connector**](docs/BusinessAgentApi.md#update_business_agent_connector) | **PUT** /v1/accounts/{accountId}/business-agent/connectors/{connectorId} | Update a connector
*Zernio::BusinessAgentApi* | [**update_business_agent_connector_tool**](docs/BusinessAgentApi.md#update_business_agent_connector_tool) | **PUT** /v1/accounts/{accountId}/business-agent/connectors/{connectorId}/tools/{toolId} | Update a connector tool
*Zernio::BusinessAgentApi* | [**update_business_agent_faq**](docs/BusinessAgentApi.md#update_business_agent_faq) | **PUT** /v1/accounts/{accountId}/business-agent/faqs/{faqId} | Update a FAQ
*Zernio::BusinessAgentApi* | [**update_business_agent_settings**](docs/BusinessAgentApi.md#update_business_agent_settings) | **PATCH** /v1/accounts/{accountId}/business-agent/settings | Update agent settings
*Zernio::BusinessAgentApi* | [**update_business_agent_skill**](docs/BusinessAgentApi.md#update_business_agent_skill) | **PUT** /v1/accounts/{accountId}/business-agent/skills/{skillId} | Update a skill
*Zernio::BusinessAgentApi* | [**update_business_agent_ui_skill**](docs/BusinessAgentApi.md#update_business_agent_ui_skill) | **PUT** /v1/accounts/{accountId}/business-agent/ui-skills/{uiSkillId} | Update a UI skill
*Zernio::BusinessAgentApi* | [**update_business_agent_website**](docs/BusinessAgentApi.md#update_business_agent_website) | **PUT** /v1/accounts/{accountId}/business-agent/websites/{websiteId} | Update a crawled website
*Zernio::BusinessAgentApi* | [**upload_business_agent_file**](docs/BusinessAgentApi.md#upload_business_agent_file) | **POST** /v1/accounts/{accountId}/business-agent/files | Upload a knowledge file
*Zernio::CRMApi* | [**create_crm_activity**](docs/CRMApi.md#create_crm_activity) | **POST** /v1/crm/{accountId}/contacts/{contactId}/activities | Log a CRM activity
*Zernio::CRMApi* | [**create_crm_contact**](docs/CRMApi.md#create_crm_contact) | **POST** /v1/crm/{accountId}/contacts | Create a CRM contact
*Zernio::CRMApi* | [**get_crm_contact**](docs/CRMApi.md#get_crm_contact) | **GET** /v1/crm/{accountId}/contacts/{contactId} | Get a CRM contact
*Zernio::CRMApi* | [**get_crm_deal**](docs/CRMApi.md#get_crm_deal) | **GET** /v1/crm/{accountId}/deals/{dealId} | Get a CRM deal
*Zernio::CRMApi* | [**list_crm_deals**](docs/CRMApi.md#list_crm_deals) | **GET** /v1/crm/{accountId}/deals | List CRM deals
*Zernio::CRMApi* | [**list_crm_owners**](docs/CRMApi.md#list_crm_owners) | **GET** /v1/crm/{accountId}/owners | List CRM owners
*Zernio::CRMApi* | [**search_crm_contacts**](docs/CRMApi.md#search_crm_contacts) | **GET** /v1/crm/{accountId}/contacts/search | Search CRM contacts
*Zernio::CRMApi* | [**update_crm_contact**](docs/CRMApi.md#update_crm_contact) | **PATCH** /v1/crm/{accountId}/contacts/{contactId} | Update a CRM contact
*Zernio::CRMApi* | [**update_crm_deal**](docs/CRMApi.md#update_crm_deal) | **PATCH** /v1/crm/{accountId}/deals/{dealId} | Update a CRM deal
*Zernio::CalendarApi* | [**calendar_availability**](docs/CalendarApi.md#calendar_availability) | **POST** /v1/calendar/availability | Find meeting slots across accounts
*Zernio::CalendarApi* | [**calendar_free_busy**](docs/CalendarApi.md#calendar_free_busy) | **POST** /v1/calendar/free-busy | Busy blocks for one or more accounts
*Zernio::CalendarApi* | [**create_calendar_event**](docs/CalendarApi.md#create_calendar_event) | **POST** /v1/calendar/events | Create an event
*Zernio::CalendarApi* | [**delete_calendar_event**](docs/CalendarApi.md#delete_calendar_event) | **DELETE** /v1/calendar/events/{eventId} | Delete an event
*Zernio::CalendarApi* | [**get_calendar_event**](docs/CalendarApi.md#get_calendar_event) | **GET** /v1/calendar/events/{eventId} | Get an event
*Zernio::CalendarApi* | [**list_calendar_event_instances**](docs/CalendarApi.md#list_calendar_event_instances) | **GET** /v1/calendar/events/{eventId}/instances | List the occurrences of a recurring event
*Zernio::CalendarApi* | [**list_calendar_events**](docs/CalendarApi.md#list_calendar_events) | **GET** /v1/calendar/events | List events in a window
*Zernio::CalendarApi* | [**list_calendars**](docs/CalendarApi.md#list_calendars) | **GET** /v1/calendar/calendars | List calendars
*Zernio::CalendarApi* | [**rsvp_calendar_event**](docs/CalendarApi.md#rsvp_calendar_event) | **POST** /v1/calendar/events/{eventId}/rsvp | Respond to an invitation
*Zernio::CalendarApi* | [**update_calendar_event**](docs/CalendarApi.md#update_calendar_event) | **PATCH** /v1/calendar/events/{eventId} | Update an event
*Zernio::CallsApi* | [**get_call**](docs/CallsApi.md#get_call) | **GET** /v1/calls/{id} | Get a call (any channel)
*Zernio::CallsApi* | [**get_call_recording**](docs/CallsApi.md#get_call_recording) | **GET** /v1/calls/{id}/recording | Get a call recording
*Zernio::CallsApi* | [**list_calls**](docs/CallsApi.md#list_calls) | **GET** /v1/calls | List all calls (unified history)
*Zernio::ChangelogApi* | [**list_changelog**](docs/ChangelogApi.md#list_changelog) | **GET** /v1/changelog | List API changelog entries
*Zernio::CommentAutomationsApi* | [**create_comment_automation**](docs/CommentAutomationsApi.md#create_comment_automation) | **POST** /v1/comment-automations | Create comment-to-DM automation
*Zernio::CommentAutomationsApi* | [**delete_comment_automation**](docs/CommentAutomationsApi.md#delete_comment_automation) | **DELETE** /v1/comment-automations/{automationId} | Delete automation
*Zernio::CommentAutomationsApi* | [**get_comment_automation**](docs/CommentAutomationsApi.md#get_comment_automation) | **GET** /v1/comment-automations/{automationId} | Get automation details
*Zernio::CommentAutomationsApi* | [**get_comment_link_tracking**](docs/CommentAutomationsApi.md#get_comment_link_tracking) | **GET** /v1/user/comment-link-tracking | Get comment-to-DM link tracking
*Zernio::CommentAutomationsApi* | [**list_comment_automation_logs**](docs/CommentAutomationsApi.md#list_comment_automation_logs) | **GET** /v1/comment-automations/{automationId}/logs | List automation logs
*Zernio::CommentAutomationsApi* | [**list_comment_automations**](docs/CommentAutomationsApi.md#list_comment_automations) | **GET** /v1/comment-automations | List comment-to-DM automations
*Zernio::CommentAutomationsApi* | [**update_comment_automation**](docs/CommentAutomationsApi.md#update_comment_automation) | **PATCH** /v1/comment-automations/{automationId} | Update automation settings
*Zernio::CommentAutomationsApi* | [**update_comment_link_tracking**](docs/CommentAutomationsApi.md#update_comment_link_tracking) | **PATCH** /v1/user/comment-link-tracking | Turn comment-to-DM link tracking on or off
*Zernio::CommentsApi* | [**delete_inbox_comment**](docs/CommentsApi.md#delete_inbox_comment) | **DELETE** /v1/inbox/comments/{postId} | Delete comment
*Zernio::CommentsApi* | [**edit_inbox_comment**](docs/CommentsApi.md#edit_inbox_comment) | **PATCH** /v1/inbox/comments/{postId}/{commentId} | Edit comment
*Zernio::CommentsApi* | [**get_inbox_post_comments**](docs/CommentsApi.md#get_inbox_post_comments) | **GET** /v1/inbox/comments/{postId} | Get post comments
*Zernio::CommentsApi* | [**hide_inbox_comment**](docs/CommentsApi.md#hide_inbox_comment) | **POST** /v1/inbox/comments/{postId}/{commentId}/hide | Hide comment
*Zernio::CommentsApi* | [**like_inbox_comment**](docs/CommentsApi.md#like_inbox_comment) | **POST** /v1/inbox/comments/{postId}/{commentId}/like | Like comment
*Zernio::CommentsApi* | [**like_post**](docs/CommentsApi.md#like_post) | **POST** /v1/inbox/posts/{postId}/like | Like post
*Zernio::CommentsApi* | [**list_inbox_comments**](docs/CommentsApi.md#list_inbox_comments) | **GET** /v1/inbox/comments | List commented posts
*Zernio::CommentsApi* | [**pin_inbox_comment**](docs/CommentsApi.md#pin_inbox_comment) | **POST** /v1/inbox/comments/{postId}/{commentId}/pin | Pin comment
*Zernio::CommentsApi* | [**reply_to_inbox_post**](docs/CommentsApi.md#reply_to_inbox_post) | **POST** /v1/inbox/comments/{postId} | Reply to comment
*Zernio::CommentsApi* | [**send_private_reply_to_comment**](docs/CommentsApi.md#send_private_reply_to_comment) | **POST** /v1/inbox/comments/{postId}/{commentId}/private-reply | Send private reply
*Zernio::CommentsApi* | [**set_comment_moderation**](docs/CommentsApi.md#set_comment_moderation) | **POST** /v1/inbox/comments/{postId}/{commentId}/moderation | Set comment moderation status
*Zernio::CommentsApi* | [**unhide_inbox_comment**](docs/CommentsApi.md#unhide_inbox_comment) | **DELETE** /v1/inbox/comments/{postId}/{commentId}/hide | Unhide comment
*Zernio::CommentsApi* | [**unlike_inbox_comment**](docs/CommentsApi.md#unlike_inbox_comment) | **DELETE** /v1/inbox/comments/{postId}/{commentId}/like | Unlike comment
*Zernio::CommentsApi* | [**unlike_post**](docs/CommentsApi.md#unlike_post) | **DELETE** /v1/inbox/posts/{postId}/like | Unlike post
*Zernio::CommentsApi* | [**unpin_inbox_comment**](docs/CommentsApi.md#unpin_inbox_comment) | **DELETE** /v1/inbox/comments/{postId}/{commentId}/pin | Unpin comment
*Zernio::CommerceApi* | [**add_commerce_discount_codes**](docs/CommerceApi.md#add_commerce_discount_codes) | **POST** /v1/commerce/discounts/{discountId}/codes | Add codes to a discount
*Zernio::CommerceApi* | [**add_commerce_marketing_engagement**](docs/CommerceApi.md#add_commerce_marketing_engagement) | **POST** /v1/commerce/marketing-activities/{remoteId}/engagements | Report daily engagement
*Zernio::CommerceApi* | [**add_commerce_product_images**](docs/CommerceApi.md#add_commerce_product_images) | **POST** /v1/commerce/products/{productId}/images | Add images
*Zernio::CommerceApi* | [**cancel_commerce_order**](docs/CommerceApi.md#cancel_commerce_order) | **POST** /v1/commerce/orders/{orderId}/cancel | Cancel an order
*Zernio::CommerceApi* | [**change_commerce_collection_channels**](docs/CommerceApi.md#change_commerce_collection_channels) | **POST** /v1/commerce/collections/{collectionId}/channels | Publish or unpublish a collection
*Zernio::CommerceApi* | [**change_commerce_collection_products**](docs/CommerceApi.md#change_commerce_collection_products) | **POST** /v1/commerce/collections/{collectionId}/products | Add or remove products in a collection
*Zernio::CommerceApi* | [**change_commerce_inventory**](docs/CommerceApi.md#change_commerce_inventory) | **POST** /v1/commerce/products/{productId}/inventory | Set or adjust stock
*Zernio::CommerceApi* | [**change_commerce_product_channels**](docs/CommerceApi.md#change_commerce_product_channels) | **POST** /v1/commerce/products/{productId}/channels | Publish or unpublish a product
*Zernio::CommerceApi* | [**change_commerce_product_state**](docs/CommerceApi.md#change_commerce_product_state) | **POST** /v1/commerce/products/state | Activate, deactivate, archive or delete products
*Zernio::CommerceApi* | [**change_commerce_product_tags**](docs/CommerceApi.md#change_commerce_product_tags) | **POST** /v1/commerce/products/tags | Add or remove tags in bulk
*Zernio::CommerceApi* | [**create_commerce_catalog_sync**](docs/CommerceApi.md#create_commerce_catalog_sync) | **POST** /v1/commerce/catalog-syncs | Sync a store into a Meta catalog
*Zernio::CommerceApi* | [**create_commerce_collection**](docs/CommerceApi.md#create_commerce_collection) | **POST** /v1/commerce/collections | Create a collection
*Zernio::CommerceApi* | [**create_commerce_discount**](docs/CommerceApi.md#create_commerce_discount) | **POST** /v1/commerce/discounts | Create a discount
*Zernio::CommerceApi* | [**create_commerce_draft_order**](docs/CommerceApi.md#create_commerce_draft_order) | **POST** /v1/commerce/draft-orders | Create a draft order
*Zernio::CommerceApi* | [**create_commerce_menu**](docs/CommerceApi.md#create_commerce_menu) | **POST** /v1/commerce/menus | Create a navigation menu
*Zernio::CommerceApi* | [**create_commerce_metaobject**](docs/CommerceApi.md#create_commerce_metaobject) | **POST** /v1/commerce/metaobjects | Create a metaobject
*Zernio::CommerceApi* | [**create_commerce_order_edit**](docs/CommerceApi.md#create_commerce_order_edit) | **POST** /v1/commerce/orders/{orderId}/edits | Edit an order
*Zernio::CommerceApi* | [**create_commerce_page**](docs/CommerceApi.md#create_commerce_page) | **POST** /v1/commerce/pages | Create a page
*Zernio::CommerceApi* | [**create_commerce_product**](docs/CommerceApi.md#create_commerce_product) | **POST** /v1/commerce/products | Create a product
*Zernio::CommerceApi* | [**create_commerce_product_options**](docs/CommerceApi.md#create_commerce_product_options) | **POST** /v1/commerce/products/{productId}/options | Add options
*Zernio::CommerceApi* | [**create_commerce_product_variants**](docs/CommerceApi.md#create_commerce_product_variants) | **POST** /v1/commerce/products/{productId}/variants | Add variants
*Zernio::CommerceApi* | [**create_commerce_redirect**](docs/CommerceApi.md#create_commerce_redirect) | **POST** /v1/commerce/redirects | Create a URL redirect
*Zernio::CommerceApi* | [**create_commerce_refund**](docs/CommerceApi.md#create_commerce_refund) | **POST** /v1/commerce/orders/{orderId}/refunds | Refund an order
*Zernio::CommerceApi* | [**delete_commerce_catalog_sync**](docs/CommerceApi.md#delete_commerce_catalog_sync) | **DELETE** /v1/commerce/catalog-syncs/{syncId} | Stop a catalog sync
*Zernio::CommerceApi* | [**delete_commerce_collection**](docs/CommerceApi.md#delete_commerce_collection) | **DELETE** /v1/commerce/collections/{collectionId} | Delete a collection
*Zernio::CommerceApi* | [**delete_commerce_collection_metafields**](docs/CommerceApi.md#delete_commerce_collection_metafields) | **DELETE** /v1/commerce/collections/{collectionId}/metafields | Delete collection metafields
*Zernio::CommerceApi* | [**delete_commerce_discount**](docs/CommerceApi.md#delete_commerce_discount) | **DELETE** /v1/commerce/discounts/{discountId} | Delete a discount
*Zernio::CommerceApi* | [**delete_commerce_marketing_activity**](docs/CommerceApi.md#delete_commerce_marketing_activity) | **DELETE** /v1/commerce/marketing-activities/{remoteId} | Delete a marketing activity
*Zernio::CommerceApi* | [**delete_commerce_menu**](docs/CommerceApi.md#delete_commerce_menu) | **DELETE** /v1/commerce/menus/{menuId} | Delete a navigation menu
*Zernio::CommerceApi* | [**delete_commerce_metaobject**](docs/CommerceApi.md#delete_commerce_metaobject) | **DELETE** /v1/commerce/metaobjects/{metaobjectId} | Delete a metaobject
*Zernio::CommerceApi* | [**delete_commerce_page**](docs/CommerceApi.md#delete_commerce_page) | **DELETE** /v1/commerce/pages/{pageId} | Delete a page
*Zernio::CommerceApi* | [**delete_commerce_price_list_prices**](docs/CommerceApi.md#delete_commerce_price_list_prices) | **DELETE** /v1/commerce/price-lists/{priceListId}/prices | Remove fixed prices
*Zernio::CommerceApi* | [**delete_commerce_product_metafields**](docs/CommerceApi.md#delete_commerce_product_metafields) | **DELETE** /v1/commerce/products/{productId}/metafields | Delete product metafields
*Zernio::CommerceApi* | [**delete_commerce_product_options**](docs/CommerceApi.md#delete_commerce_product_options) | **DELETE** /v1/commerce/products/{productId}/options | Delete options
*Zernio::CommerceApi* | [**delete_commerce_product_variants**](docs/CommerceApi.md#delete_commerce_product_variants) | **DELETE** /v1/commerce/products/{productId}/variants | Delete variants
*Zernio::CommerceApi* | [**delete_commerce_redirect**](docs/CommerceApi.md#delete_commerce_redirect) | **DELETE** /v1/commerce/redirects/{redirectId} | Delete a URL redirect
*Zernio::CommerceApi* | [**duplicate_commerce_product**](docs/CommerceApi.md#duplicate_commerce_product) | **POST** /v1/commerce/products/{productId}/duplicate | Duplicate a product
*Zernio::CommerceApi* | [**get_commerce_catalog_sync**](docs/CommerceApi.md#get_commerce_catalog_sync) | **GET** /v1/commerce/catalog-syncs/{syncId} | Get a catalog sync
*Zernio::CommerceApi* | [**get_commerce_collection**](docs/CommerceApi.md#get_commerce_collection) | **GET** /v1/commerce/collections/{collectionId} | Get a collection
*Zernio::CommerceApi* | [**get_commerce_customer**](docs/CommerceApi.md#get_commerce_customer) | **GET** /v1/commerce/customers/{customerId} | Get a customer
*Zernio::CommerceApi* | [**get_commerce_discount**](docs/CommerceApi.md#get_commerce_discount) | **GET** /v1/commerce/discounts/{discountId} | Get a discount
*Zernio::CommerceApi* | [**get_commerce_draft_order**](docs/CommerceApi.md#get_commerce_draft_order) | **GET** /v1/commerce/draft-orders/{draftOrderId} | Get a draft order
*Zernio::CommerceApi* | [**get_commerce_menu**](docs/CommerceApi.md#get_commerce_menu) | **GET** /v1/commerce/menus/{menuId} | Get a navigation menu
*Zernio::CommerceApi* | [**get_commerce_metaobject**](docs/CommerceApi.md#get_commerce_metaobject) | **GET** /v1/commerce/metaobjects/{metaobjectId} | Get a metaobject
*Zernio::CommerceApi* | [**get_commerce_order**](docs/CommerceApi.md#get_commerce_order) | **GET** /v1/commerce/orders/{orderId} | Get an order
*Zernio::CommerceApi* | [**get_commerce_page**](docs/CommerceApi.md#get_commerce_page) | **GET** /v1/commerce/pages/{pageId} | Get a page
*Zernio::CommerceApi* | [**get_commerce_product**](docs/CommerceApi.md#get_commerce_product) | **GET** /v1/commerce/products/{productId} | Get a product
*Zernio::CommerceApi* | [**get_commerce_store**](docs/CommerceApi.md#get_commerce_store) | **GET** /v1/commerce/store | Get a store
*Zernio::CommerceApi* | [**list_commerce_catalog_syncs**](docs/CommerceApi.md#list_commerce_catalog_syncs) | **GET** /v1/commerce/catalog-syncs | List catalog syncs
*Zernio::CommerceApi* | [**list_commerce_channels**](docs/CommerceApi.md#list_commerce_channels) | **GET** /v1/commerce/channels | List sales channels
*Zernio::CommerceApi* | [**list_commerce_collection_metafields**](docs/CommerceApi.md#list_commerce_collection_metafields) | **GET** /v1/commerce/collections/{collectionId}/metafields | List collection metafields
*Zernio::CommerceApi* | [**list_commerce_collections**](docs/CommerceApi.md#list_commerce_collections) | **GET** /v1/commerce/collections | List collections
*Zernio::CommerceApi* | [**list_commerce_customers**](docs/CommerceApi.md#list_commerce_customers) | **GET** /v1/commerce/customers | List customers
*Zernio::CommerceApi* | [**list_commerce_discounts**](docs/CommerceApi.md#list_commerce_discounts) | **GET** /v1/commerce/discounts | List discounts
*Zernio::CommerceApi* | [**list_commerce_inventory**](docs/CommerceApi.md#list_commerce_inventory) | **GET** /v1/commerce/inventory | Get a product's stock
*Zernio::CommerceApi* | [**list_commerce_locations**](docs/CommerceApi.md#list_commerce_locations) | **GET** /v1/commerce/locations | List locations
*Zernio::CommerceApi* | [**list_commerce_markets**](docs/CommerceApi.md#list_commerce_markets) | **GET** /v1/commerce/markets | List markets
*Zernio::CommerceApi* | [**list_commerce_menus**](docs/CommerceApi.md#list_commerce_menus) | **GET** /v1/commerce/menus | List navigation menus
*Zernio::CommerceApi* | [**list_commerce_metaobject_definitions**](docs/CommerceApi.md#list_commerce_metaobject_definitions) | **GET** /v1/commerce/metaobject-definitions | List metaobject definitions
*Zernio::CommerceApi* | [**list_commerce_metaobjects**](docs/CommerceApi.md#list_commerce_metaobjects) | **GET** /v1/commerce/metaobjects | List metaobjects of a type
*Zernio::CommerceApi* | [**list_commerce_orders**](docs/CommerceApi.md#list_commerce_orders) | **GET** /v1/commerce/orders | List orders
*Zernio::CommerceApi* | [**list_commerce_pages**](docs/CommerceApi.md#list_commerce_pages) | **GET** /v1/commerce/pages | List pages
*Zernio::CommerceApi* | [**list_commerce_price_lists**](docs/CommerceApi.md#list_commerce_price_lists) | **GET** /v1/commerce/price-lists | List price lists
*Zernio::CommerceApi* | [**list_commerce_product_metafields**](docs/CommerceApi.md#list_commerce_product_metafields) | **GET** /v1/commerce/products/{productId}/metafields | List product metafields
*Zernio::CommerceApi* | [**list_commerce_products**](docs/CommerceApi.md#list_commerce_products) | **GET** /v1/commerce/products | List products
*Zernio::CommerceApi* | [**list_commerce_redirects**](docs/CommerceApi.md#list_commerce_redirects) | **GET** /v1/commerce/redirects | List URL redirects
*Zernio::CommerceApi* | [**remove_commerce_product_images**](docs/CommerceApi.md#remove_commerce_product_images) | **DELETE** /v1/commerce/products/{productId}/images | Remove images
*Zernio::CommerceApi* | [**reorder_commerce_collection_products**](docs/CommerceApi.md#reorder_commerce_collection_products) | **POST** /v1/commerce/collections/{collectionId}/reorder | Reorder products in a collection
*Zernio::CommerceApi* | [**reorder_commerce_product_images**](docs/CommerceApi.md#reorder_commerce_product_images) | **POST** /v1/commerce/products/{productId}/images/reorder | Reorder images
*Zernio::CommerceApi* | [**run_commerce_catalog_sync**](docs/CommerceApi.md#run_commerce_catalog_sync) | **POST** /v1/commerce/catalog-syncs/{syncId}/run | Run a catalog sync now
*Zernio::CommerceApi* | [**send_commerce_draft_order_invoice**](docs/CommerceApi.md#send_commerce_draft_order_invoice) | **POST** /v1/commerce/draft-orders/{draftOrderId}/invoice | Send a draft order invoice
*Zernio::CommerceApi* | [**set_commerce_collection_metafields**](docs/CommerceApi.md#set_commerce_collection_metafields) | **PUT** /v1/commerce/collections/{collectionId}/metafields | Set collection metafields
*Zernio::CommerceApi* | [**set_commerce_discount_active**](docs/CommerceApi.md#set_commerce_discount_active) | **POST** /v1/commerce/discounts/{discountId}/state | Activate or deactivate a discount
*Zernio::CommerceApi* | [**set_commerce_price_list_prices**](docs/CommerceApi.md#set_commerce_price_list_prices) | **PUT** /v1/commerce/price-lists/{priceListId}/prices | Set fixed prices
*Zernio::CommerceApi* | [**set_commerce_product_metafields**](docs/CommerceApi.md#set_commerce_product_metafields) | **PUT** /v1/commerce/products/{productId}/metafields | Set product metafields
*Zernio::CommerceApi* | [**update_commerce_collection**](docs/CommerceApi.md#update_commerce_collection) | **PATCH** /v1/commerce/collections/{collectionId} | Update a collection
*Zernio::CommerceApi* | [**update_commerce_discount**](docs/CommerceApi.md#update_commerce_discount) | **PATCH** /v1/commerce/discounts/{discountId} | Update a discount
*Zernio::CommerceApi* | [**update_commerce_menu**](docs/CommerceApi.md#update_commerce_menu) | **PUT** /v1/commerce/menus/{menuId} | Replace a navigation menu
*Zernio::CommerceApi* | [**update_commerce_metaobject**](docs/CommerceApi.md#update_commerce_metaobject) | **PATCH** /v1/commerce/metaobjects/{metaobjectId} | Update a metaobject
*Zernio::CommerceApi* | [**update_commerce_order**](docs/CommerceApi.md#update_commerce_order) | **PATCH** /v1/commerce/orders/{orderId} | Update an order's shipping address
*Zernio::CommerceApi* | [**update_commerce_page**](docs/CommerceApi.md#update_commerce_page) | **PATCH** /v1/commerce/pages/{pageId} | Update a page
*Zernio::CommerceApi* | [**update_commerce_product**](docs/CommerceApi.md#update_commerce_product) | **PATCH** /v1/commerce/products/{productId} | Update a product
*Zernio::CommerceApi* | [**update_commerce_product_prices**](docs/CommerceApi.md#update_commerce_product_prices) | **POST** /v1/commerce/products/{productId}/price | Update variant prices
*Zernio::CommerceApi* | [**update_commerce_redirect**](docs/CommerceApi.md#update_commerce_redirect) | **PATCH** /v1/commerce/redirects/{redirectId} | Update a URL redirect
*Zernio::CommerceApi* | [**upsert_commerce_marketing_activity**](docs/CommerceApi.md#upsert_commerce_marketing_activity) | **PUT** /v1/commerce/marketing-activities | Record a marketing activity
*Zernio::ConnectApi* | [**add_org_connection_mailbox**](docs/ConnectApi.md#add_org_connection_mailbox) | **POST** /v1/org-connections/{orgConnectionId}/mailboxes | Add a mailbox from an organization connection
*Zernio::ConnectApi* | [**assign_google_business_location**](docs/ConnectApi.md#assign_google_business_location) | **POST** /v1/accounts/{accountId}/gmb-locations/assign | Assign Google Business Profile location to another profile
*Zernio::ConnectApi* | [**complete_meta_ads_business_login**](docs/ConnectApi.md#complete_meta_ads_business_login) | **GET** /v1/connect/meta-ads/callback | Complete Meta business login
*Zernio::ConnectApi* | [**complete_telegram_connect**](docs/ConnectApi.md#complete_telegram_connect) | **PATCH** /v1/connect/telegram | Check Telegram status
*Zernio::ConnectApi* | [**complete_whats_app_phone_selection**](docs/ConnectApi.md#complete_whats_app_phone_selection) | **POST** /v1/connect/whatsapp/select-phone-number | Complete number selection
*Zernio::ConnectApi* | [**configure_tik_tok_ads_brand_identity**](docs/ConnectApi.md#configure_tik_tok_ads_brand_identity) | **PATCH** /v1/connect/tiktok-ads | Set TikTok brand identity
*Zernio::ConnectApi* | [**connect_ad_roll_ads_credentials**](docs/ConnectApi.md#connect_ad_roll_ads_credentials) | **POST** /v1/connect/adroll-ads/credentials | Connect AdRoll conversions
*Zernio::ConnectApi* | [**connect_ads**](docs/ConnectApi.md#connect_ads) | **GET** /v1/connect/{platform}/ads | Connect ads for a platform
*Zernio::ConnectApi* | [**connect_app_lovin_ads_credentials**](docs/ConnectApi.md#connect_app_lovin_ads_credentials) | **POST** /v1/connect/applovin-ads/credentials | Connect an AppLovin account (not available yet)
*Zernio::ConnectApi* | [**connect_attentive_credentials**](docs/ConnectApi.md#connect_attentive_credentials) | **POST** /v1/connect/attentive/credentials | Connect an Attentive company
*Zernio::ConnectApi* | [**connect_awin_credentials**](docs/ConnectApi.md#connect_awin_credentials) | **POST** /v1/connect/awin/credentials | Connect an Awin advertiser
*Zernio::ConnectApi* | [**connect_bluesky_credentials**](docs/ConnectApi.md#connect_bluesky_credentials) | **POST** /v1/connect/bluesky/credentials | Connect Bluesky account
*Zernio::ConnectApi* | [**connect_chargebee_credentials**](docs/ConnectApi.md#connect_chargebee_credentials) | **POST** /v1/connect/chargebee/credentials | Connect a Chargebee site
*Zernio::ConnectApi* | [**connect_criteo_ads_credentials**](docs/ConnectApi.md#connect_criteo_ads_credentials) | **POST** /v1/connect/criteo-ads/credentials | Connect a Criteo partner
*Zernio::ConnectApi* | [**connect_custom_endpoint_credentials**](docs/ConnectApi.md#connect_custom_endpoint_credentials) | **POST** /v1/connect/custom-endpoint/credentials | Connect a custom endpoint
*Zernio::ConnectApi* | [**connect_discord_channel**](docs/ConnectApi.md#connect_discord_channel) | **POST** /v1/connect/discord | Connect a Discord channel
*Zernio::ConnectApi* | [**connect_impact_credentials**](docs/ConnectApi.md#connect_impact_credentials) | **POST** /v1/connect/impact/credentials | Connect an Impact program
*Zernio::ConnectApi* | [**connect_klaviyo_credentials**](docs/ConnectApi.md#connect_klaviyo_credentials) | **POST** /v1/connect/klaviyo/credentials | Connect a Klaviyo account
*Zernio::ConnectApi* | [**connect_line_credentials**](docs/ConnectApi.md#connect_line_credentials) | **POST** /v1/connect/line/credentials | Connect LINE Official Account
*Zernio::ConnectApi* | [**connect_mailchimp_credentials**](docs/ConnectApi.md#connect_mailchimp_credentials) | **POST** /v1/connect/mailchimp/credentials | Connect a Mailchimp account
*Zernio::ConnectApi* | [**connect_nextdoor_ads_credentials**](docs/ConnectApi.md#connect_nextdoor_ads_credentials) | **POST** /v1/connect/nextdoor-ads/credentials | Connect Nextdoor Ads conversions
*Zernio::ConnectApi* | [**connect_open_ai_ads_credentials**](docs/ConnectApi.md#connect_open_ai_ads_credentials) | **POST** /v1/connect/openai-ads/credentials | Connect an OpenAI Ads account
*Zernio::ConnectApi* | [**connect_outbrain_ads_credentials**](docs/ConnectApi.md#connect_outbrain_ads_credentials) | **POST** /v1/connect/outbrain-ads/credentials | Connect an Outbrain marketer
*Zernio::ConnectApi* | [**connect_paddle_credentials**](docs/ConnectApi.md#connect_paddle_credentials) | **POST** /v1/connect/paddle/credentials | Connect a Paddle account
*Zernio::ConnectApi* | [**connect_quora_ads_credentials**](docs/ConnectApi.md#connect_quora_ads_credentials) | **POST** /v1/connect/quora-ads/credentials | Connect Quora Ads conversions
*Zernio::ConnectApi* | [**connect_shopify_with_token**](docs/ConnectApi.md#connect_shopify_with_token) | **POST** /v1/connect/shopify/token | Connect a Shopify store with a custom-app Admin token
*Zernio::ConnectApi* | [**connect_slack_channel**](docs/ConnectApi.md#connect_slack_channel) | **POST** /v1/connect/slack | Connect a Slack channel
*Zernio::ConnectApi* | [**connect_snapchat_ads_credentials**](docs/ConnectApi.md#connect_snapchat_ads_credentials) | **POST** /v1/connect/snapchat-ads/credentials | Connect a Snapchat Ads pixel
*Zernio::ConnectApi* | [**connect_spotify_ads_credentials**](docs/ConnectApi.md#connect_spotify_ads_credentials) | **POST** /v1/connect/spotify-ads/credentials | Connect Spotify Ads conversions
*Zernio::ConnectApi* | [**connect_taboola_ads_credentials**](docs/ConnectApi.md#connect_taboola_ads_credentials) | **POST** /v1/connect/taboola-ads/credentials | Connect a Taboola account
*Zernio::ConnectApi* | [**connect_trade_desk_ads_credentials**](docs/ConnectApi.md#connect_trade_desk_ads_credentials) | **POST** /v1/connect/tradedesk-ads/credentials | Connect a Trade Desk tracking tag
*Zernio::ConnectApi* | [**connect_trade_desk_ads_partner**](docs/ConnectApi.md#connect_trade_desk_ads_partner) | **POST** /v1/connect/tradedesk-ads/partner | Connect a Trade Desk partner for ads management
*Zernio::ConnectApi* | [**connect_webflow_with_site_token**](docs/ConnectApi.md#connect_webflow_with_site_token) | **POST** /v1/connect/webflow/token | Connect Webflow with a site API token
*Zernio::ConnectApi* | [**connect_wechat_credentials**](docs/ConnectApi.md#connect_wechat_credentials) | **POST** /v1/connect/wechat/credentials | Connect WeChat Official Account
*Zernio::ConnectApi* | [**connect_whats_app_credentials**](docs/ConnectApi.md#connect_whats_app_credentials) | **POST** /v1/connect/whatsapp/credentials | Connect WhatsApp via credentials
*Zernio::ConnectApi* | [**connect_whats_app_embedded_signup**](docs/ConnectApi.md#connect_whats_app_embedded_signup) | **POST** /v1/connect/whatsapp/embedded-signup | Connect WhatsApp from Embedded Signup
*Zernio::ConnectApi* | [**connect_whop_ads_credentials**](docs/ConnectApi.md#connect_whop_ads_credentials) | **POST** /v1/connect/whop-ads/credentials | Connect a Whop account
*Zernio::ConnectApi* | [**connect_word_press_with_application_password**](docs/ConnectApi.md#connect_word_press_with_application_password) | **POST** /v1/connect/wordpress/token | Connect self-hosted WordPress with an application password
*Zernio::ConnectApi* | [**create_connect_custom_domain**](docs/ConnectApi.md#create_connect_custom_domain) | **POST** /v1/connect/custom-domains | Add a custom domain
*Zernio::ConnectApi* | [**create_google_business_location**](docs/ConnectApi.md#create_google_business_location) | **POST** /v1/accounts/{accountId}/gmb-locations | Create Google Business Profile location
*Zernio::ConnectApi* | [**create_google_org_connection**](docs/ConnectApi.md#create_google_org_connection) | **POST** /v1/connect/google/org | Start a Google Workspace organization connection
*Zernio::ConnectApi* | [**create_microsoft_org_connection**](docs/ConnectApi.md#create_microsoft_org_connection) | **POST** /v1/connect/microsoft/org | Start a Microsoft 365 organization connection
*Zernio::ConnectApi* | [**create_o_auth_app**](docs/ConnectApi.md#create_o_auth_app) | **POST** /v1/connect/oauth-apps | Add an OAuth app
*Zernio::ConnectApi* | [**create_pinterest_board**](docs/ConnectApi.md#create_pinterest_board) | **POST** /v1/accounts/{accountId}/pinterest-boards | Create Pinterest board
*Zernio::ConnectApi* | [**create_platform_invite**](docs/ConnectApi.md#create_platform_invite) | **POST** /v1/platform-invites | Create a connect link
*Zernio::ConnectApi* | [**create_youtube_playlist**](docs/ConnectApi.md#create_youtube_playlist) | **POST** /v1/accounts/{accountId}/youtube-playlists | Create YouTube playlist
*Zernio::ConnectApi* | [**delete_connect_custom_domain**](docs/ConnectApi.md#delete_connect_custom_domain) | **DELETE** /v1/connect/custom-domains/{domainId} | Remove a custom domain
*Zernio::ConnectApi* | [**delete_o_auth_app**](docs/ConnectApi.md#delete_o_auth_app) | **DELETE** /v1/connect/oauth-apps/{appId} | Remove an OAuth app
*Zernio::ConnectApi* | [**delete_org_connection**](docs/ConnectApi.md#delete_org_connection) | **DELETE** /v1/org-connections/{orgConnectionId} | Delete an organization connection
*Zernio::ConnectApi* | [**get_amazon_ads_connect_url**](docs/ConnectApi.md#get_amazon_ads_connect_url) | **GET** /v1/connect/amazonads | Get Amazon Ads OAuth connect URL
*Zernio::ConnectApi* | [**get_campaign_manager_connect_url**](docs/ConnectApi.md#get_campaign_manager_connect_url) | **GET** /v1/connect/campaignmanager360 | Get Campaign Manager 360 OAuth connect URL
*Zernio::ConnectApi* | [**get_connect_custom_domain**](docs/ConnectApi.md#get_connect_custom_domain) | **GET** /v1/connect/custom-domains/{domainId} | Get a custom domain
*Zernio::ConnectApi* | [**get_connect_handoff**](docs/ConnectApi.md#get_connect_handoff) | **GET** /v1/connect/handoffs/{handoffId} | Get a phone handoff
*Zernio::ConnectApi* | [**get_connect_url**](docs/ConnectApi.md#get_connect_url) | **GET** /v1/connect/{platform} | Get OAuth connect URL
*Zernio::ConnectApi* | [**get_connect_welcome_screen**](docs/ConnectApi.md#get_connect_welcome_screen) | **GET** /v1/connect/welcome-screen | Get the saved welcome screen
*Zernio::ConnectApi* | [**get_email_connect_url**](docs/ConnectApi.md#get_email_connect_url) | **GET** /v1/connect/email | Get a hosted link to connect any mailbox
*Zernio::ConnectApi* | [**get_facebook_pages**](docs/ConnectApi.md#get_facebook_pages) | **GET** /v1/accounts/{accountId}/facebook-page | List Facebook pages
*Zernio::ConnectApi* | [**get_gmb_locations**](docs/ConnectApi.md#get_gmb_locations) | **GET** /v1/accounts/{accountId}/gmb-locations | List Google Business Profile locations
*Zernio::ConnectApi* | [**get_gohighlevel_connect_url**](docs/ConnectApi.md#get_gohighlevel_connect_url) | **GET** /v1/connect/gohighlevel | Get LeadConnector OAuth connect URL
*Zernio::ConnectApi* | [**get_google_analytics_connect_url**](docs/ConnectApi.md#get_google_analytics_connect_url) | **GET** /v1/connect/googleanalytics | Get Google Analytics OAuth connect URL
*Zernio::ConnectApi* | [**get_google_search_console_connect_url**](docs/ConnectApi.md#get_google_search_console_connect_url) | **GET** /v1/connect/googlesearchconsole | Get Google Search Console OAuth connect URL
*Zernio::ConnectApi* | [**get_hub_spot_connect_url**](docs/ConnectApi.md#get_hub_spot_connect_url) | **GET** /v1/connect/hubspot | Get HubSpot OAuth connect URL
*Zernio::ConnectApi* | [**get_linked_in_organizations**](docs/ConnectApi.md#get_linked_in_organizations) | **GET** /v1/accounts/{accountId}/linkedin-organizations | List LinkedIn orgs
*Zernio::ConnectApi* | [**get_o_auth_app**](docs/ConnectApi.md#get_o_auth_app) | **GET** /v1/connect/oauth-apps/{appId} | Get an OAuth app
*Zernio::ConnectApi* | [**get_org_connection**](docs/ConnectApi.md#get_org_connection) | **GET** /v1/org-connections/{orgConnectionId} | Get an organization connection
*Zernio::ConnectApi* | [**get_page_webhook_subscription**](docs/ConnectApi.md#get_page_webhook_subscription) | **GET** /v1/accounts/{accountId}/webhook-subscription | Read an account's webhook subscription
*Zernio::ConnectApi* | [**get_pending_o_auth_data**](docs/ConnectApi.md#get_pending_o_auth_data) | **GET** /v1/connect/pending-data | Get pending OAuth data
*Zernio::ConnectApi* | [**get_pinterest_boards**](docs/ConnectApi.md#get_pinterest_boards) | **GET** /v1/accounts/{accountId}/pinterest-boards | List Pinterest boards
*Zernio::ConnectApi* | [**get_reddit_flairs**](docs/ConnectApi.md#get_reddit_flairs) | **GET** /v1/accounts/{accountId}/reddit-flairs | List subreddit flairs
*Zernio::ConnectApi* | [**get_reddit_subreddits**](docs/ConnectApi.md#get_reddit_subreddits) | **GET** /v1/accounts/{accountId}/reddit-subreddits | List Reddit subreddits
*Zernio::ConnectApi* | [**get_salesforce_connect_url**](docs/ConnectApi.md#get_salesforce_connect_url) | **GET** /v1/connect/salesforce | Get Salesforce OAuth connect URL
*Zernio::ConnectApi* | [**get_shopify_connect_url**](docs/ConnectApi.md#get_shopify_connect_url) | **GET** /v1/connect/shopify | Get Shopify OAuth connect URL
*Zernio::ConnectApi* | [**get_stripe_connect_url**](docs/ConnectApi.md#get_stripe_connect_url) | **GET** /v1/connect/stripe | Get Stripe connect URL
*Zernio::ConnectApi* | [**get_subreddit_rules**](docs/ConnectApi.md#get_subreddit_rules) | **GET** /v1/accounts/{accountId}/reddit-subreddits/{subreddit}/rules | Get subreddit rules
*Zernio::ConnectApi* | [**get_telegram_connect_status**](docs/ConnectApi.md#get_telegram_connect_status) | **GET** /v1/connect/telegram | Generate Telegram code
*Zernio::ConnectApi* | [**get_webflow_connect_url**](docs/ConnectApi.md#get_webflow_connect_url) | **GET** /v1/connect/webflow | Get Webflow OAuth URL
*Zernio::ConnectApi* | [**get_wechat_connect_url**](docs/ConnectApi.md#get_wechat_connect_url) | **GET** /v1/connect/wechat | Get WeChat QR authorization URL
*Zernio::ConnectApi* | [**get_wechat_ip_whitelist**](docs/ConnectApi.md#get_wechat_ip_whitelist) | **GET** /v1/connect/wechat/ip-whitelist | Get WeChat IP whitelist
*Zernio::ConnectApi* | [**get_whats_app_sdk_config**](docs/ConnectApi.md#get_whats_app_sdk_config) | **GET** /v1/connect/whatsapp/sdk-config | Get Embedded Signup SDK config
*Zernio::ConnectApi* | [**get_wix_connect_url**](docs/ConnectApi.md#get_wix_connect_url) | **GET** /v1/connect/wix | Get Wix site install URL
*Zernio::ConnectApi* | [**get_word_press_auth_url**](docs/ConnectApi.md#get_word_press_auth_url) | **GET** /v1/connect/wordpress | Get WordPress.com OAuth connect URL
*Zernio::ConnectApi* | [**get_youtube_captions**](docs/ConnectApi.md#get_youtube_captions) | **GET** /v1/accounts/{accountId}/youtube-captions | Get a YouTube video transcript
*Zernio::ConnectApi* | [**get_youtube_playlists**](docs/ConnectApi.md#get_youtube_playlists) | **GET** /v1/accounts/{accountId}/youtube-playlists | List YouTube playlists
*Zernio::ConnectApi* | [**handle_o_auth_callback**](docs/ConnectApi.md#handle_o_auth_callback) | **POST** /v1/connect/{platform} | Complete OAuth callback
*Zernio::ConnectApi* | [**initiate_telegram_connect**](docs/ConnectApi.md#initiate_telegram_connect) | **POST** /v1/connect/telegram | Connect Telegram directly
*Zernio::ConnectApi* | [**list_campaign_manager_profiles**](docs/ConnectApi.md#list_campaign_manager_profiles) | **GET** /v1/connect/campaignmanager360/profiles | List Campaign Manager 360 profiles for a pending connect
*Zernio::ConnectApi* | [**list_connect_custom_domains**](docs/ConnectApi.md#list_connect_custom_domains) | **GET** /v1/connect/custom-domains | List the workspace's custom domains
*Zernio::ConnectApi* | [**list_facebook_pages**](docs/ConnectApi.md#list_facebook_pages) | **GET** /v1/connect/facebook/select-page | List Facebook pages
*Zernio::ConnectApi* | [**list_google_analytics_properties**](docs/ConnectApi.md#list_google_analytics_properties) | **GET** /v1/connect/googleanalytics/properties | List Google Analytics properties for a pending connect
*Zernio::ConnectApi* | [**list_google_business_categories**](docs/ConnectApi.md#list_google_business_categories) | **GET** /v1/accounts/{accountId}/gmb-categories | List Google Business Profile categories
*Zernio::ConnectApi* | [**list_google_business_locations**](docs/ConnectApi.md#list_google_business_locations) | **GET** /v1/connect/googlebusiness/locations | List Google Business Profile locations
*Zernio::ConnectApi* | [**list_google_search_console_sites**](docs/ConnectApi.md#list_google_search_console_sites) | **GET** /v1/connect/googlesearchconsole/sites | List Search Console sites for a pending connect
*Zernio::ConnectApi* | [**list_instagram_pages**](docs/ConnectApi.md#list_instagram_pages) | **GET** /v1/connect/instagram/select-account | List Pages with a linked Instagram account
*Zernio::ConnectApi* | [**list_linked_in_organizations**](docs/ConnectApi.md#list_linked_in_organizations) | **GET** /v1/connect/linkedin/organizations | List LinkedIn orgs
*Zernio::ConnectApi* | [**list_o_auth_apps**](docs/ConnectApi.md#list_o_auth_apps) | **GET** /v1/connect/oauth-apps | List your OAuth apps
*Zernio::ConnectApi* | [**list_org_connection_users**](docs/ConnectApi.md#list_org_connection_users) | **GET** /v1/org-connections/{orgConnectionId}/users | List an organization's users
*Zernio::ConnectApi* | [**list_org_connections**](docs/ConnectApi.md#list_org_connections) | **GET** /v1/org-connections | List organization connections
*Zernio::ConnectApi* | [**list_pinterest_boards_for_selection**](docs/ConnectApi.md#list_pinterest_boards_for_selection) | **GET** /v1/connect/pinterest/select-board | List Pinterest boards
*Zernio::ConnectApi* | [**list_slack_channels**](docs/ConnectApi.md#list_slack_channels) | **GET** /v1/connect/slack | List Slack channels for the channel picker
*Zernio::ConnectApi* | [**list_snapchat_profiles**](docs/ConnectApi.md#list_snapchat_profiles) | **GET** /v1/connect/snapchat/select-profile | List Snapchat profiles
*Zernio::ConnectApi* | [**list_whats_app_phone_numbers**](docs/ConnectApi.md#list_whats_app_phone_numbers) | **GET** /v1/connect/whatsapp/select-phone-number | List numbers for selection
*Zernio::ConnectApi* | [**resync_page_webhook_subscription**](docs/ConnectApi.md#resync_page_webhook_subscription) | **POST** /v1/accounts/{accountId}/webhook-subscription | Re-subscribe an account to Zernio's webhooks
*Zernio::ConnectApi* | [**search_google_business_locations**](docs/ConnectApi.md#search_google_business_locations) | **POST** /v1/accounts/{accountId}/gmb-locations/search | Search existing Google listings
*Zernio::ConnectApi* | [**select_campaign_manager_profile**](docs/ConnectApi.md#select_campaign_manager_profile) | **POST** /v1/connect/campaignmanager360/select-profile | Connect the chosen Campaign Manager 360 profile
*Zernio::ConnectApi* | [**select_facebook_page**](docs/ConnectApi.md#select_facebook_page) | **POST** /v1/connect/facebook/select-page | Select Facebook page
*Zernio::ConnectApi* | [**select_google_analytics_property**](docs/ConnectApi.md#select_google_analytics_property) | **POST** /v1/connect/googleanalytics/select-property | Connect the chosen Google Analytics property
*Zernio::ConnectApi* | [**select_google_business_location**](docs/ConnectApi.md#select_google_business_location) | **POST** /v1/connect/googlebusiness/select-location | Select Google Business Profile location
*Zernio::ConnectApi* | [**select_google_search_console_site**](docs/ConnectApi.md#select_google_search_console_site) | **POST** /v1/connect/googlesearchconsole/select-site | Connect the chosen Search Console site
*Zernio::ConnectApi* | [**select_instagram_account**](docs/ConnectApi.md#select_instagram_account) | **POST** /v1/connect/instagram/select-account | Select the Page whose Instagram account to connect
*Zernio::ConnectApi* | [**select_linked_in_organization**](docs/ConnectApi.md#select_linked_in_organization) | **POST** /v1/connect/linkedin/select-organization | Select LinkedIn org
*Zernio::ConnectApi* | [**select_pinterest_board**](docs/ConnectApi.md#select_pinterest_board) | **POST** /v1/connect/pinterest/select-board | Select Pinterest board
*Zernio::ConnectApi* | [**select_snapchat_profile**](docs/ConnectApi.md#select_snapchat_profile) | **POST** /v1/connect/snapchat/select-profile | Select Snapchat profile
*Zernio::ConnectApi* | [**set_reddit_post_flair**](docs/ConnectApi.md#set_reddit_post_flair) | **POST** /v1/accounts/{accountId}/reddit-flairs | Set Reddit post flair
*Zernio::ConnectApi* | [**start_microsoft_admin_consent**](docs/ConnectApi.md#start_microsoft_admin_consent) | **GET** /v1/connect/microsoft/admin-consent | Admin-consent link for a Microsoft tenant
*Zernio::ConnectApi* | [**test_o_auth_app**](docs/ConnectApi.md#test_o_auth_app) | **POST** /v1/connect/oauth-apps/{appId}/test | Check an OAuth app's keys
*Zernio::ConnectApi* | [**update_connect_custom_domain**](docs/ConnectApi.md#update_connect_custom_domain) | **PATCH** /v1/connect/custom-domains/{domainId} | Turn a custom domain on or off for connect
*Zernio::ConnectApi* | [**update_connect_welcome_screen**](docs/ConnectApi.md#update_connect_welcome_screen) | **PUT** /v1/connect/welcome-screen | Save the welcome screen
*Zernio::ConnectApi* | [**update_facebook_page**](docs/ConnectApi.md#update_facebook_page) | **PUT** /v1/accounts/{accountId}/facebook-page | Update Facebook page
*Zernio::ConnectApi* | [**update_gmb_location**](docs/ConnectApi.md#update_gmb_location) | **PUT** /v1/accounts/{accountId}/gmb-locations | Update Google Business Profile location
*Zernio::ConnectApi* | [**update_linked_in_organization**](docs/ConnectApi.md#update_linked_in_organization) | **PUT** /v1/accounts/{accountId}/linkedin-organization | Switch LinkedIn account type
*Zernio::ConnectApi* | [**update_o_auth_app**](docs/ConnectApi.md#update_o_auth_app) | **PATCH** /v1/connect/oauth-apps/{appId} | Update an OAuth app
*Zernio::ConnectApi* | [**update_org_connection**](docs/ConnectApi.md#update_org_connection) | **PATCH** /v1/org-connections/{orgConnectionId} | Update an organization connection
*Zernio::ConnectApi* | [**update_pinterest_boards**](docs/ConnectApi.md#update_pinterest_boards) | **PUT** /v1/accounts/{accountId}/pinterest-boards | Set default Pinterest board
*Zernio::ConnectApi* | [**update_reddit_subreddits**](docs/ConnectApi.md#update_reddit_subreddits) | **PUT** /v1/accounts/{accountId}/reddit-subreddits | Set default subreddit
*Zernio::ConnectApi* | [**update_youtube_default_playlist**](docs/ConnectApi.md#update_youtube_default_playlist) | **PUT** /v1/accounts/{accountId}/youtube-playlists | Set default YouTube playlist
*Zernio::ConnectApi* | [**verify_connect_custom_domain**](docs/ConnectApi.md#verify_connect_custom_domain) | **POST** /v1/connect/custom-domains/{domainId}/verify | Check a custom domain's DNS records now
*Zernio::ConnectApi* | [**verify_org_connection**](docs/ConnectApi.md#verify_org_connection) | **POST** /v1/org-connections/{orgConnectionId}/verify | Verify an organization connection
*Zernio::ConnectApi* | [**vote_reddit_thing**](docs/ConnectApi.md#vote_reddit_thing) | **POST** /v1/accounts/{accountId}/reddit-vote | Vote on a Reddit post or comment
*Zernio::ConnectedAppsApi* | [**list_connected_apps**](docs/ConnectedAppsApi.md#list_connected_apps) | **GET** /v1/me/connected-apps | List connected apps
*Zernio::ConnectedAppsApi* | [**revoke_connected_app**](docs/ConnectedAppsApi.md#revoke_connected_app) | **DELETE** /v1/me/connected-apps/{clientId} | Revoke connected app
*Zernio::ContactsApi* | [**autocomplete_contacts**](docs/ContactsApi.md#autocomplete_contacts) | **GET** /v1/contacts/autocomplete | Search people
*Zernio::ContactsApi* | [**bulk_create_contacts**](docs/ContactsApi.md#bulk_create_contacts) | **POST** /v1/contacts/bulk | Bulk create contacts
*Zernio::ContactsApi* | [**create_contact**](docs/ContactsApi.md#create_contact) | **POST** /v1/contacts | Create contact
*Zernio::ContactsApi* | [**delete_contact**](docs/ContactsApi.md#delete_contact) | **DELETE** /v1/contacts/{contactId} | Delete contact
*Zernio::ContactsApi* | [**get_contact**](docs/ContactsApi.md#get_contact) | **GET** /v1/contacts/{contactId} | Get contact
*Zernio::ContactsApi* | [**get_contact_channels**](docs/ContactsApi.md#get_contact_channels) | **GET** /v1/contacts/{contactId}/channels | List channels for a contact
*Zernio::ContactsApi* | [**list_contact_groups**](docs/ContactsApi.md#list_contact_groups) | **GET** /v1/contacts/groups | List contact groups
*Zernio::ContactsApi* | [**list_contacts**](docs/ContactsApi.md#list_contacts) | **GET** /v1/contacts | List contacts
*Zernio::ContactsApi* | [**update_contact**](docs/ContactsApi.md#update_contact) | **PATCH** /v1/contacts/{contactId} | Update contact
*Zernio::ContentRetentionApi* | [**get_content_retention**](docs/ContentRetentionApi.md#get_content_retention) | **GET** /v1/content-retention | Get content retention mode
*Zernio::ContentRetentionApi* | [**update_content_retention**](docs/ContentRetentionApi.md#update_content_retention) | **PUT** /v1/content-retention | Turn zero content retention on or off
*Zernio::ConversionAuditApi* | [**audit_conversion_tracking**](docs/ConversionAuditApi.md#audit_conversion_tracking) | **GET** /v1/conversion-audit | Audit a site's ad conversion tracking
*Zernio::ConversionAuditApi* | [**create_conversion_audit_monitor**](docs/ConversionAuditApi.md#create_conversion_audit_monitor) | **POST** /v1/conversion-audit/monitors | Watch a domain
*Zernio::ConversionAuditApi* | [**delete_conversion_audit_monitor**](docs/ConversionAuditApi.md#delete_conversion_audit_monitor) | **DELETE** /v1/conversion-audit/monitors/{monitorId} | Stop watching a domain
*Zernio::ConversionAuditApi* | [**get_latest_conversion_audit**](docs/ConversionAuditApi.md#get_latest_conversion_audit) | **GET** /v1/conversion-audit/latest | Get a host's latest stored conversion audit
*Zernio::ConversionAuditApi* | [**get_meta_conversion_audit**](docs/ConversionAuditApi.md#get_meta_conversion_audit) | **GET** /v1/conversion-audit/meta-audit | Audit a connected Meta pixel from inside Events Manager
*Zernio::ConversionAuditApi* | [**list_conversion_audit_monitors**](docs/ConversionAuditApi.md#list_conversion_audit_monitors) | **GET** /v1/conversion-audit/monitors | List watched domains
*Zernio::ConversionsApi* | [**add_ad_conversion_associations**](docs/ConversionsApi.md#add_ad_conversion_associations) | **POST** /v1/ads/conversions/destinations/{destinationId}/associations | Associate campaigns
*Zernio::ConversionsApi* | [**add_conversion_associations**](docs/ConversionsApi.md#add_conversion_associations) | **POST** /v1/accounts/{accountId}/conversion-destinations/{destinationId}/associations | Associate campaigns
*Zernio::ConversionsApi* | [**adjust_conversions**](docs/ConversionsApi.md#adjust_conversions) | **POST** /v1/ads/conversions/adjustments | Adjust uploaded conversions
*Zernio::ConversionsApi* | [**check_tracking_site_hostname**](docs/ConversionsApi.md#check_tracking_site_hostname) | **POST** /v1/tracking-sites/{siteId}/hostname-check | Check a tracking site's custom subdomain now
*Zernio::ConversionsApi* | [**check_tracking_site_proxy**](docs/ConversionsApi.md#check_tracking_site_proxy) | **POST** /v1/tracking-sites/{siteId}/proxy-check | Check a tracking site's own-domain path
*Zernio::ConversionsApi* | [**check_tracking_site_tag**](docs/ConversionsApi.md#check_tracking_site_tag) | **POST** /v1/tracking-sites/{siteId}/tag-check | Check the tag on a tracking site's homepage
*Zernio::ConversionsApi* | [**create_ad_conversion_destination**](docs/ConversionsApi.md#create_ad_conversion_destination) | **POST** /v1/ads/conversions/destinations | Create a conversion destination
*Zernio::ConversionsApi* | [**create_ad_custom_conversion**](docs/ConversionsApi.md#create_ad_custom_conversion) | **POST** /v1/ads/conversions/custom-conversions | Create custom conversion
*Zernio::ConversionsApi* | [**create_conversion_action**](docs/ConversionsApi.md#create_conversion_action) | **POST** /v1/ads/conversions/actions | Create conversion action
*Zernio::ConversionsApi* | [**create_conversion_destination**](docs/ConversionsApi.md#create_conversion_destination) | **POST** /v1/accounts/{accountId}/conversion-destinations | Create a conversion destination
*Zernio::ConversionsApi* | [**create_custom_conversion_goal**](docs/ConversionsApi.md#create_custom_conversion_goal) | **POST** /v1/ads/conversions/custom-goals | Create a custom conversion goal
*Zernio::ConversionsApi* | [**create_event_destination**](docs/ConversionsApi.md#create_event_destination) | **POST** /v1/events/destinations | Add an event destination
*Zernio::ConversionsApi* | [**create_facebook_dataset**](docs/ConversionsApi.md#create_facebook_dataset) | **POST** /v1/facebook/dataset | Get the Page dataset for Messenger events
*Zernio::ConversionsApi* | [**create_forwarding_rule**](docs/ConversionsApi.md#create_forwarding_rule) | **POST** /v1/events/forwarding-rules | Add a forwarding rule
*Zernio::ConversionsApi* | [**create_tracking_site**](docs/ConversionsApi.md#create_tracking_site) | **POST** /v1/tracking-sites | Turn on server-side tracking for a website
*Zernio::ConversionsApi* | [**delete_ad_conversion_destination**](docs/ConversionsApi.md#delete_ad_conversion_destination) | **DELETE** /v1/ads/conversions/destinations/{destinationId} | Delete a conversion destination
*Zernio::ConversionsApi* | [**delete_conversion_destination**](docs/ConversionsApi.md#delete_conversion_destination) | **DELETE** /v1/accounts/{accountId}/conversion-destinations/{destinationId} | Delete a conversion destination
*Zernio::ConversionsApi* | [**delete_event_destination**](docs/ConversionsApi.md#delete_event_destination) | **DELETE** /v1/events/destinations/{destinationId} | Remove an event destination
*Zernio::ConversionsApi* | [**delete_forwarding_rule**](docs/ConversionsApi.md#delete_forwarding_rule) | **DELETE** /v1/events/forwarding-rules/{ruleId} | Remove a forwarding rule
*Zernio::ConversionsApi* | [**delete_tracking_site**](docs/ConversionsApi.md#delete_tracking_site) | **DELETE** /v1/tracking-sites/{siteId} | Delete a tracking site
*Zernio::ConversionsApi* | [**get_ad_conversion_destination**](docs/ConversionsApi.md#get_ad_conversion_destination) | **GET** /v1/ads/conversions/destinations/{destinationId} | Get a conversion destination
*Zernio::ConversionsApi* | [**get_ad_conversion_metrics**](docs/ConversionsApi.md#get_ad_conversion_metrics) | **GET** /v1/ads/conversions/destinations/{destinationId}/metrics | Get attribution metrics
*Zernio::ConversionsApi* | [**get_conversion_destination**](docs/ConversionsApi.md#get_conversion_destination) | **GET** /v1/accounts/{accountId}/conversion-destinations/{destinationId} | Get a conversion destination
*Zernio::ConversionsApi* | [**get_conversion_metrics**](docs/ConversionsApi.md#get_conversion_metrics) | **GET** /v1/accounts/{accountId}/conversion-destinations/{destinationId}/metrics | Get attribution metrics
*Zernio::ConversionsApi* | [**get_conversion_paths**](docs/ConversionsApi.md#get_conversion_paths) | **GET** /v1/events/paths | List the touch paths that lead to conversions
*Zernio::ConversionsApi* | [**get_conversions_quality**](docs/ConversionsApi.md#get_conversions_quality) | **GET** /v1/ads/conversions/quality | Get Event Match Quality
*Zernio::ConversionsApi* | [**get_event**](docs/ConversionsApi.md#get_event) | **GET** /v1/events/{eventId} | Get one stored event and its deliveries
*Zernio::ConversionsApi* | [**get_events_accuracy**](docs/ConversionsApi.md#get_events_accuracy) | **GET** /v1/events/accuracy | Get delivery accuracy per destination
*Zernio::ConversionsApi* | [**get_events_overview**](docs/ConversionsApi.md#get_events_overview) | **GET** /v1/events/overview | Get today's tracking overview
*Zernio::ConversionsApi* | [**get_events_overview_daily**](docs/ConversionsApi.md#get_events_overview_daily) | **GET** /v1/events/overview/daily | Get daily tracking figures
*Zernio::ConversionsApi* | [**get_ltv_cohorts**](docs/ConversionsApi.md#get_ltv_cohorts) | **GET** /v1/events/ltv | Get buyer cohorts by first purchase month and first channel
*Zernio::ConversionsApi* | [**get_survey_answers**](docs/ConversionsApi.md#get_survey_answers) | **GET** /v1/events/survey | Get post-purchase survey answers
*Zernio::ConversionsApi* | [**get_tracking_site**](docs/ConversionsApi.md#get_tracking_site) | **GET** /v1/tracking-sites/{siteId} | Get a tracking site
*Zernio::ConversionsApi* | [**get_tracking_site_dns_setup**](docs/ConversionsApi.md#get_tracking_site_dns_setup) | **GET** /v1/tracking-sites/{siteId}/dns-setup | Get a one-click DNS setup link for a tracking site
*Zernio::ConversionsApi* | [**install_tracking_site_with_tag_manager**](docs/ConversionsApi.md#install_tracking_site_with_tag_manager) | **POST** /v1/tracking-sites/{siteId}/tag-manager | Install a tracking site's tag through Google Tag Manager
*Zernio::ConversionsApi* | [**link_tracking_site_ad_account**](docs/ConversionsApi.md#link_tracking_site_ad_account) | **POST** /v1/tracking-sites/ad-accounts/link | Send a profile's conversions to an ad account
*Zernio::ConversionsApi* | [**list_ad_conversion_associations**](docs/ConversionsApi.md#list_ad_conversion_associations) | **GET** /v1/ads/conversions/destinations/{destinationId}/associations | List associated campaigns
*Zernio::ConversionsApi* | [**list_ad_conversion_destinations**](docs/ConversionsApi.md#list_ad_conversion_destinations) | **GET** /v1/ads/conversions/destinations | List conversion destinations
*Zernio::ConversionsApi* | [**list_ad_conversion_goals**](docs/ConversionsApi.md#list_ad_conversion_goals) | **GET** /v1/ads/conversions/goals | List account conversion goals
*Zernio::ConversionsApi* | [**list_ad_custom_conversions**](docs/ConversionsApi.md#list_ad_custom_conversions) | **GET** /v1/ads/conversions/custom-conversions | List custom conversions
*Zernio::ConversionsApi* | [**list_conversion_actions**](docs/ConversionsApi.md#list_conversion_actions) | **GET** /v1/ads/conversions/actions | List conversion actions
*Zernio::ConversionsApi* | [**list_conversion_associations**](docs/ConversionsApi.md#list_conversion_associations) | **GET** /v1/accounts/{accountId}/conversion-destinations/{destinationId}/associations | List associated campaigns
*Zernio::ConversionsApi* | [**list_conversion_destinations**](docs/ConversionsApi.md#list_conversion_destinations) | **GET** /v1/accounts/{accountId}/conversion-destinations | List conversion destinations
*Zernio::ConversionsApi* | [**list_custom_conversion_goals**](docs/ConversionsApi.md#list_custom_conversion_goals) | **GET** /v1/ads/conversions/custom-goals | List custom conversion goals
*Zernio::ConversionsApi* | [**list_event_destinations**](docs/ConversionsApi.md#list_event_destinations) | **GET** /v1/events/destinations | List event destinations
*Zernio::ConversionsApi* | [**list_event_names**](docs/ConversionsApi.md#list_event_names) | **GET** /v1/events/names | List stored event names
*Zernio::ConversionsApi* | [**list_events**](docs/ConversionsApi.md#list_events) | **GET** /v1/events | List stored events
*Zernio::ConversionsApi* | [**list_forwarding_rules**](docs/ConversionsApi.md#list_forwarding_rules) | **GET** /v1/events/forwarding-rules | List forwarding rules
*Zernio::ConversionsApi* | [**list_tag_manager_containers**](docs/ConversionsApi.md#list_tag_manager_containers) | **GET** /v1/tracking-sites/tag-manager-containers | List Google Tag Manager containers
*Zernio::ConversionsApi* | [**list_tracking_site_ad_accounts**](docs/ConversionsApi.md#list_tracking_site_ad_accounts) | **GET** /v1/tracking-sites/ad-accounts | List a profile's ad accounts that can receive conversions
*Zernio::ConversionsApi* | [**list_tracking_site_ad_clicks**](docs/ConversionsApi.md#list_tracking_site_ad_clicks) | **GET** /v1/tracking-sites/{siteId}/ad-clicks | List a tracking site's ad clicks by platform
*Zernio::ConversionsApi* | [**list_tracking_site_recent_hits**](docs/ConversionsApi.md#list_tracking_site_recent_hits) | **GET** /v1/tracking-sites/{siteId}/recent-hits | List a tracking site's latest hits
*Zernio::ConversionsApi* | [**list_tracking_site_seen_events**](docs/ConversionsApi.md#list_tracking_site_seen_events) | **GET** /v1/tracking-sites/{siteId}/seen-events | List unmapped events seen on a tracking site
*Zernio::ConversionsApi* | [**list_tracking_sites**](docs/ConversionsApi.md#list_tracking_sites) | **GET** /v1/tracking-sites | List tracking sites
*Zernio::ConversionsApi* | [**remove_ad_conversion_associations**](docs/ConversionsApi.md#remove_ad_conversion_associations) | **DELETE** /v1/ads/conversions/destinations/{destinationId}/associations | Remove associated campaigns
*Zernio::ConversionsApi* | [**remove_conversion_associations**](docs/ConversionsApi.md#remove_conversion_associations) | **DELETE** /v1/accounts/{accountId}/conversion-destinations/{destinationId}/associations | Remove associated campaigns
*Zernio::ConversionsApi* | [**remove_custom_conversion_goal**](docs/ConversionsApi.md#remove_custom_conversion_goal) | **DELETE** /v1/ads/conversions/custom-goals/{goalId} | Remove a custom conversion goal
*Zernio::ConversionsApi* | [**restate_event**](docs/ConversionsApi.md#restate_event) | **PATCH** /v1/events/{eventId} | Change a stored event's value
*Zernio::ConversionsApi* | [**retract_event**](docs/ConversionsApi.md#retract_event) | **DELETE** /v1/events/{eventId} | Retract a stored event
*Zernio::ConversionsApi* | [**retry_tracking_site_install**](docs/ConversionsApi.md#retry_tracking_site_install) | **POST** /v1/tracking-sites/{siteId}/retry-install | Retry a tracking site's tag install
*Zernio::ConversionsApi* | [**rotate_tracking_site_key**](docs/ConversionsApi.md#rotate_tracking_site_key) | **POST** /v1/tracking-sites/{siteId}/rotate-key | Rotate a tracking site's key
*Zernio::ConversionsApi* | [**send_conversions**](docs/ConversionsApi.md#send_conversions) | **POST** /v1/ads/conversions | Send conversion events to one destination (legacy)
*Zernio::ConversionsApi* | [**send_events**](docs/ConversionsApi.md#send_events) | **POST** /v1/events | Send events to every destination
*Zernio::ConversionsApi* | [**send_tracking_site_install_email**](docs/ConversionsApi.md#send_tracking_site_install_email) | **POST** /v1/tracking-sites/{siteId}/install-email | Email a tracking site's install line
*Zernio::ConversionsApi* | [**test_custom_endpoint**](docs/ConversionsApi.md#test_custom_endpoint) | **POST** /v1/accounts/{accountId}/custom-endpoint/test | Send a test event to a custom endpoint
*Zernio::ConversionsApi* | [**update_ad_conversion_destination**](docs/ConversionsApi.md#update_ad_conversion_destination) | **PATCH** /v1/ads/conversions/destinations/{destinationId} | Update a conversion destination
*Zernio::ConversionsApi* | [**update_ad_conversion_goals**](docs/ConversionsApi.md#update_ad_conversion_goals) | **PATCH** /v1/ads/conversions/goals | Update account conversion goals
*Zernio::ConversionsApi* | [**update_conversion_action**](docs/ConversionsApi.md#update_conversion_action) | **PATCH** /v1/ads/conversions/actions/{actionId} | Update a conversion action's settings
*Zernio::ConversionsApi* | [**update_conversion_destination**](docs/ConversionsApi.md#update_conversion_destination) | **PATCH** /v1/accounts/{accountId}/conversion-destinations/{destinationId} | Update a conversion destination
*Zernio::ConversionsApi* | [**update_custom_conversion_goal**](docs/ConversionsApi.md#update_custom_conversion_goal) | **PATCH** /v1/ads/conversions/custom-goals/{goalId} | Update a custom conversion goal
*Zernio::ConversionsApi* | [**update_forwarding_rule**](docs/ConversionsApi.md#update_forwarding_rule) | **PATCH** /v1/events/forwarding-rules/{ruleId} | Update a forwarding rule
*Zernio::ConversionsApi* | [**update_tracking_site**](docs/ConversionsApi.md#update_tracking_site) | **PATCH** /v1/tracking-sites/{siteId} | Update a tracking site
*Zernio::CreatorCampaignsApi* | [**activate_creator_campaign**](docs/CreatorCampaignsApi.md#activate_creator_campaign) | **POST** /v1/creator-campaigns/{campaignId}/activate | Activate creator campaign
*Zernio::CreatorCampaignsApi* | [**approve_campaign_draft**](docs/CreatorCampaignsApi.md#approve_campaign_draft) | **POST** /v1/creator-campaigns/{campaignId}/drafts/{draftId}/approve | Approve campaign draft
*Zernio::CreatorCampaignsApi* | [**approve_campaign_participant**](docs/CreatorCampaignsApi.md#approve_campaign_participant) | **POST** /v1/creator-campaigns/{campaignId}/participants/{participantId}/approve | Approve pending campaign participant
*Zernio::CreatorCampaignsApi* | [**approve_campaign_sample**](docs/CreatorCampaignsApi.md#approve_campaign_sample) | **POST** /v1/creator-campaigns/{campaignId}/samples/{sampleId}/approve | Approve campaign sample request
*Zernio::CreatorCampaignsApi* | [**approve_campaign_submission**](docs/CreatorCampaignsApi.md#approve_campaign_submission) | **POST** /v1/creator-campaigns/{campaignId}/submissions/{submissionId}/approve | Approve campaign submission
*Zernio::CreatorCampaignsApi* | [**close_creator_campaign**](docs/CreatorCampaignsApi.md#close_creator_campaign) | **POST** /v1/creator-campaigns/{campaignId}/close | Close creator campaign
*Zernio::CreatorCampaignsApi* | [**create_campaign_adjustment**](docs/CreatorCampaignsApi.md#create_campaign_adjustment) | **POST** /v1/creator-campaigns/{campaignId}/adjustments | Create campaign adjustment
*Zernio::CreatorCampaignsApi* | [**create_campaign_invite_link**](docs/CreatorCampaignsApi.md#create_campaign_invite_link) | **POST** /v1/creator-campaigns/{campaignId}/invite-link | Create campaign invite link
*Zernio::CreatorCampaignsApi* | [**create_campaign_participant**](docs/CreatorCampaignsApi.md#create_campaign_participant) | **POST** /v1/creator-campaigns/{campaignId}/participants | Invite campaign participant
*Zernio::CreatorCampaignsApi* | [**create_campaign_payout_batch**](docs/CreatorCampaignsApi.md#create_campaign_payout_batch) | **POST** /v1/creator-campaigns/{campaignId}/payout-batches | Pay creators with one card payment
*Zernio::CreatorCampaignsApi* | [**create_creator_campaign**](docs/CreatorCampaignsApi.md#create_creator_campaign) | **POST** /v1/creator-campaigns | Create creator campaign
*Zernio::CreatorCampaignsApi* | [**decline_campaign_sample**](docs/CreatorCampaignsApi.md#decline_campaign_sample) | **POST** /v1/creator-campaigns/{campaignId}/samples/{sampleId}/decline | Decline campaign sample request
*Zernio::CreatorCampaignsApi* | [**deny_campaign_participant**](docs/CreatorCampaignsApi.md#deny_campaign_participant) | **POST** /v1/creator-campaigns/{campaignId}/participants/{participantId}/deny | Deny pending campaign participant
*Zernio::CreatorCampaignsApi* | [**get_campaign_ad_results**](docs/CreatorCampaignsApi.md#get_campaign_ad_results) | **GET** /v1/creator-campaigns/{campaignId}/ad-results | Get campaign ad results
*Zernio::CreatorCampaignsApi* | [**get_campaign_draft**](docs/CreatorCampaignsApi.md#get_campaign_draft) | **GET** /v1/creator-campaigns/{campaignId}/drafts/{draftId} | Get campaign draft
*Zernio::CreatorCampaignsApi* | [**get_campaign_participant**](docs/CreatorCampaignsApi.md#get_campaign_participant) | **GET** /v1/creator-campaigns/{campaignId}/participants/{participantId} | Get campaign participant
*Zernio::CreatorCampaignsApi* | [**get_campaign_report**](docs/CreatorCampaignsApi.md#get_campaign_report) | **GET** /v1/creator-campaigns/{campaignId}/report | Get campaign report
*Zernio::CreatorCampaignsApi* | [**get_campaign_submission**](docs/CreatorCampaignsApi.md#get_campaign_submission) | **GET** /v1/creator-campaigns/{campaignId}/submissions/{submissionId} | Get campaign submission
*Zernio::CreatorCampaignsApi* | [**get_creator_campaign**](docs/CreatorCampaignsApi.md#get_creator_campaign) | **GET** /v1/creator-campaigns/{campaignId} | Get creator campaign
*Zernio::CreatorCampaignsApi* | [**launch_campaign_ads**](docs/CreatorCampaignsApi.md#launch_campaign_ads) | **POST** /v1/creator-campaigns/{campaignId}/ads/launch | Launch campaign posts as ads
*Zernio::CreatorCampaignsApi* | [**list_campaign_drafts**](docs/CreatorCampaignsApi.md#list_campaign_drafts) | **GET** /v1/creator-campaigns/{campaignId}/drafts | List campaign drafts
*Zernio::CreatorCampaignsApi* | [**list_campaign_ledger**](docs/CreatorCampaignsApi.md#list_campaign_ledger) | **GET** /v1/creator-campaigns/{campaignId}/ledger | List campaign ledger
*Zernio::CreatorCampaignsApi* | [**list_campaign_orders**](docs/CreatorCampaignsApi.md#list_campaign_orders) | **GET** /v1/creator-campaigns/{campaignId}/orders | List campaign orders
*Zernio::CreatorCampaignsApi* | [**list_campaign_participants**](docs/CreatorCampaignsApi.md#list_campaign_participants) | **GET** /v1/creator-campaigns/{campaignId}/participants | List campaign participants
*Zernio::CreatorCampaignsApi* | [**list_campaign_payables**](docs/CreatorCampaignsApi.md#list_campaign_payables) | **GET** /v1/creator-campaigns/{campaignId}/payables | List campaign payables
*Zernio::CreatorCampaignsApi* | [**list_campaign_payout_batches**](docs/CreatorCampaignsApi.md#list_campaign_payout_batches) | **GET** /v1/creator-campaigns/{campaignId}/payout-batches | List payout batches
*Zernio::CreatorCampaignsApi* | [**list_campaign_samples**](docs/CreatorCampaignsApi.md#list_campaign_samples) | **GET** /v1/creator-campaigns/{campaignId}/samples | List campaign sample requests
*Zernio::CreatorCampaignsApi* | [**list_campaign_submissions**](docs/CreatorCampaignsApi.md#list_campaign_submissions) | **GET** /v1/creator-campaigns/{campaignId}/submissions | List campaign submissions
*Zernio::CreatorCampaignsApi* | [**list_creator_campaigns**](docs/CreatorCampaignsApi.md#list_creator_campaigns) | **GET** /v1/creator-campaigns | List creator campaigns
*Zernio::CreatorCampaignsApi* | [**move_campaign_participant**](docs/CreatorCampaignsApi.md#move_campaign_participant) | **POST** /v1/creator-campaigns/{campaignId}/participants/{participantId}/move | Move participant to another campaign
*Zernio::CreatorCampaignsApi* | [**pause_creator_campaign**](docs/CreatorCampaignsApi.md#pause_creator_campaign) | **POST** /v1/creator-campaigns/{campaignId}/pause | Pause creator campaign
*Zernio::CreatorCampaignsApi* | [**preview_campaign_payout_batch**](docs/CreatorCampaignsApi.md#preview_campaign_payout_batch) | **POST** /v1/creator-campaigns/{campaignId}/payout-batches/preview | Preview a payout batch
*Zernio::CreatorCampaignsApi* | [**raise_creator_campaign_budget**](docs/CreatorCampaignsApi.md#raise_creator_campaign_budget) | **POST** /v1/creator-campaigns/{campaignId}/budget | Raise creator campaign budget
*Zernio::CreatorCampaignsApi* | [**reinstate_campaign_participant**](docs/CreatorCampaignsApi.md#reinstate_campaign_participant) | **POST** /v1/creator-campaigns/{campaignId}/participants/{participantId}/reinstate | Reinstate campaign participant
*Zernio::CreatorCampaignsApi* | [**reject_campaign_draft**](docs/CreatorCampaignsApi.md#reject_campaign_draft) | **POST** /v1/creator-campaigns/{campaignId}/drafts/{draftId}/reject | Reject campaign draft
*Zernio::CreatorCampaignsApi* | [**reject_campaign_submission**](docs/CreatorCampaignsApi.md#reject_campaign_submission) | **POST** /v1/creator-campaigns/{campaignId}/submissions/{submissionId}/reject | Reject campaign submission
*Zernio::CreatorCampaignsApi* | [**remove_campaign_participant**](docs/CreatorCampaignsApi.md#remove_campaign_participant) | **POST** /v1/creator-campaigns/{campaignId}/participants/{participantId}/remove | Remove campaign participant
*Zernio::CreatorCampaignsApi* | [**reopen_campaign_submission**](docs/CreatorCampaignsApi.md#reopen_campaign_submission) | **POST** /v1/creator-campaigns/{campaignId}/submissions/{submissionId}/reopen | Reopen campaign submission
*Zernio::CreatorCampaignsApi* | [**request_campaign_draft_revision**](docs/CreatorCampaignsApi.md#request_campaign_draft_revision) | **POST** /v1/creator-campaigns/{campaignId}/drafts/{draftId}/request-revision | Request changes on a campaign draft
*Zernio::CreatorCampaignsApi* | [**resend_campaign_participant_invite**](docs/CreatorCampaignsApi.md#resend_campaign_participant_invite) | **POST** /v1/creator-campaigns/{campaignId}/participants/{participantId}/resend-invite | Resend campaign participant invite
*Zernio::CreatorCampaignsApi* | [**settle_campaign_participant**](docs/CreatorCampaignsApi.md#settle_campaign_participant) | **POST** /v1/creator-campaigns/{campaignId}/participants/{participantId}/settle | Settle campaign participant
*Zernio::CreatorCampaignsApi* | [**ship_campaign_sample**](docs/CreatorCampaignsApi.md#ship_campaign_sample) | **POST** /v1/creator-campaigns/{campaignId}/samples/{sampleId}/ship | Mark campaign sample shipped
*Zernio::CreatorCampaignsApi* | [**suspend_campaign_participant**](docs/CreatorCampaignsApi.md#suspend_campaign_participant) | **POST** /v1/creator-campaigns/{campaignId}/participants/{participantId}/suspend | Suspend campaign participant
*Zernio::CreatorCampaignsApi* | [**update_creator_campaign**](docs/CreatorCampaignsApi.md#update_creator_campaign) | **PATCH** /v1/creator-campaigns/{campaignId} | Update creator campaign
*Zernio::CreatorPortalApi* | [**create_creator_payout_login**](docs/CreatorPortalApi.md#create_creator_payout_login) | **POST** /public/creator-campaigns/{token}/payout-login | Open the creator's Stripe dashboard
*Zernio::CreatorPortalApi* | [**get_creator_payout_statement**](docs/CreatorPortalApi.md#get_creator_payout_statement) | **GET** /public/creator-campaigns/{token}/payouts/{transferId}/statement | Download a payout statement
*Zernio::CreatorPortalApi* | [**get_creator_payouts**](docs/CreatorPortalApi.md#get_creator_payouts) | **GET** /public/creator-campaigns/{token}/payouts | List a creator's earnings history
*Zernio::CreatorPortalApi* | [**get_creator_portal**](docs/CreatorPortalApi.md#get_creator_portal) | **GET** /public/creator-campaigns/{token} | Read a creator invite or participant page
*Zernio::CreatorPortalApi* | [**join_creator_campaign**](docs/CreatorPortalApi.md#join_creator_campaign) | **POST** /public/creator-campaigns/{token} | Join a campaign
*Zernio::CreatorPortalApi* | [**presign_creator_draft_upload**](docs/CreatorPortalApi.md#presign_creator_draft_upload) | **POST** /public/creator-campaigns/{token}/drafts/upload | Get an upload URL for a draft
*Zernio::CreatorPortalApi* | [**recover_creator_portal_links**](docs/CreatorPortalApi.md#recover_creator_portal_links) | **POST** /public/creator-campaigns/recover-link | Email a creator their campaign links
*Zernio::CreatorPortalApi* | [**remove_creator_account**](docs/CreatorPortalApi.md#remove_creator_account) | **DELETE** /public/creator-campaigns/{token}/accounts/{accountId} | Remove a connected account
*Zernio::CreatorPortalApi* | [**request_creator_sample**](docs/CreatorPortalApi.md#request_creator_sample) | **POST** /public/creator-campaigns/{token}/samples | Request a product sample
*Zernio::CreatorPortalApi* | [**set_creator_spark_code**](docs/CreatorPortalApi.md#set_creator_spark_code) | **PUT** /public/creator-campaigns/{token}/submissions/{submissionId}/spark-code | Set a post's Spark code
*Zernio::CreatorPortalApi* | [**start_creator_connect**](docs/CreatorPortalApi.md#start_creator_connect) | **POST** /public/creator-campaigns/{token}/connect | Start connecting a creator account
*Zernio::CreatorPortalApi* | [**start_creator_payouts**](docs/CreatorPortalApi.md#start_creator_payouts) | **POST** /public/creator-campaigns/{token}/payouts | Start payout onboarding
*Zernio::CreatorPortalApi* | [**submit_creator_draft**](docs/CreatorPortalApi.md#submit_creator_draft) | **POST** /public/creator-campaigns/{token}/drafts | Submit a draft for review
*Zernio::CreatorPortalApi* | [**submit_creator_post**](docs/CreatorPortalApi.md#submit_creator_post) | **POST** /public/creator-campaigns/{token}/submissions | Submit a post
*Zernio::CustomFieldsApi* | [**clear_contact_field_value**](docs/CustomFieldsApi.md#clear_contact_field_value) | **DELETE** /v1/contacts/{contactId}/fields/{slug} | Clear custom field value
*Zernio::CustomFieldsApi* | [**create_custom_field**](docs/CustomFieldsApi.md#create_custom_field) | **POST** /v1/custom-fields | Create custom field
*Zernio::CustomFieldsApi* | [**delete_custom_field**](docs/CustomFieldsApi.md#delete_custom_field) | **DELETE** /v1/custom-fields/{fieldId} | Delete custom field
*Zernio::CustomFieldsApi* | [**list_custom_fields**](docs/CustomFieldsApi.md#list_custom_fields) | **GET** /v1/custom-fields | List custom field definitions
*Zernio::CustomFieldsApi* | [**set_contact_field_value**](docs/CustomFieldsApi.md#set_contact_field_value) | **PUT** /v1/contacts/{contactId}/fields/{slug} | Set custom field value
*Zernio::CustomFieldsApi* | [**update_custom_field**](docs/CustomFieldsApi.md#update_custom_field) | **PATCH** /v1/custom-fields/{fieldId} | Update custom field
*Zernio::DiscordApi* | [**add_discord_member_role**](docs/DiscordApi.md#add_discord_member_role) | **PUT** /v1/discord/guilds/{guildId}/members/{userId}/roles/{roleId} | Assign a role to a guild member
*Zernio::DiscordApi* | [**create_discord_guild_role**](docs/DiscordApi.md#create_discord_guild_role) | **POST** /v1/discord/guilds/{guildId}/roles | Create a Discord guild role
*Zernio::DiscordApi* | [**create_discord_scheduled_event**](docs/DiscordApi.md#create_discord_scheduled_event) | **POST** /v1/discord/guilds/{guildId}/events | Create a Discord scheduled event
*Zernio::DiscordApi* | [**create_discord_thread**](docs/DiscordApi.md#create_discord_thread) | **POST** /v1/discord/channels/{channelId}/threads | Create a Discord public thread
*Zernio::DiscordApi* | [**crosspost_discord_message**](docs/DiscordApi.md#crosspost_discord_message) | **POST** /v1/discord/channels/{channelId}/messages/{messageId}/crosspost | Crosspost Discord message
*Zernio::DiscordApi* | [**delete_discord_guild_role**](docs/DiscordApi.md#delete_discord_guild_role) | **DELETE** /v1/discord/guilds/{guildId}/roles/{roleId} | Delete a Discord guild role
*Zernio::DiscordApi* | [**delete_discord_message**](docs/DiscordApi.md#delete_discord_message) | **DELETE** /v1/discord/channels/{channelId}/messages/{messageId} | Delete a Discord channel message
*Zernio::DiscordApi* | [**delete_discord_scheduled_event**](docs/DiscordApi.md#delete_discord_scheduled_event) | **DELETE** /v1/discord/guilds/{guildId}/events/{eventId} | Delete a Discord scheduled event
*Zernio::DiscordApi* | [**edit_discord_guild_role**](docs/DiscordApi.md#edit_discord_guild_role) | **PATCH** /v1/discord/guilds/{guildId}/roles/{roleId} | Edit a Discord guild role
*Zernio::DiscordApi* | [**get_discord_channels**](docs/DiscordApi.md#get_discord_channels) | **GET** /v1/accounts/{accountId}/discord-channels | List Discord guild channels
*Zernio::DiscordApi* | [**get_discord_guild_member**](docs/DiscordApi.md#get_discord_guild_member) | **GET** /v1/discord/guilds/{guildId}/members/{userId} | Get a Discord guild member
*Zernio::DiscordApi* | [**get_discord_scheduled_event**](docs/DiscordApi.md#get_discord_scheduled_event) | **GET** /v1/discord/guilds/{guildId}/events/{eventId} | Get a Discord scheduled event
*Zernio::DiscordApi* | [**get_discord_settings**](docs/DiscordApi.md#get_discord_settings) | **GET** /v1/accounts/{accountId}/discord-settings | Get Discord account settings
*Zernio::DiscordApi* | [**list_discord_guild_members**](docs/DiscordApi.md#list_discord_guild_members) | **GET** /v1/discord/guilds/{guildId}/members | List Discord guild members
*Zernio::DiscordApi* | [**list_discord_guild_roles**](docs/DiscordApi.md#list_discord_guild_roles) | **GET** /v1/discord/guilds/{guildId}/roles | List Discord guild roles
*Zernio::DiscordApi* | [**list_discord_pinned_messages**](docs/DiscordApi.md#list_discord_pinned_messages) | **GET** /v1/discord/channels/{channelId}/pins | List pinned messages
*Zernio::DiscordApi* | [**list_discord_scheduled_events**](docs/DiscordApi.md#list_discord_scheduled_events) | **GET** /v1/discord/guilds/{guildId}/events | List Discord scheduled events
*Zernio::DiscordApi* | [**pin_discord_message**](docs/DiscordApi.md#pin_discord_message) | **PUT** /v1/discord/channels/{channelId}/pins/{messageId} | Pin a Discord message
*Zernio::DiscordApi* | [**remove_discord_member_role**](docs/DiscordApi.md#remove_discord_member_role) | **DELETE** /v1/discord/guilds/{guildId}/members/{userId}/roles/{roleId} | Remove a role from a guild member
*Zernio::DiscordApi* | [**search_discord_guild_members**](docs/DiscordApi.md#search_discord_guild_members) | **GET** /v1/discord/guilds/{guildId}/members/search | Search Discord guild members
*Zernio::DiscordApi* | [**send_discord_direct_message**](docs/DiscordApi.md#send_discord_direct_message) | **POST** /v1/discord/dms | Send a Discord Direct Message
*Zernio::DiscordApi* | [**unpin_discord_message**](docs/DiscordApi.md#unpin_discord_message) | **DELETE** /v1/discord/channels/{channelId}/pins/{messageId} | Unpin a Discord message
*Zernio::DiscordApi* | [**update_discord_scheduled_event**](docs/DiscordApi.md#update_discord_scheduled_event) | **PATCH** /v1/discord/guilds/{guildId}/events/{eventId} | Update a Discord scheduled event
*Zernio::DiscordApi* | [**update_discord_settings**](docs/DiscordApi.md#update_discord_settings) | **PATCH** /v1/accounts/{accountId}/discord-settings | Update Discord settings
*Zernio::EmailApi* | [**add_email_shared_mailbox**](docs/EmailApi.md#add_email_shared_mailbox) | **POST** /v1/email/shared-mailboxes | Add a shared mailbox
*Zernio::EmailApi* | [**cancel_scheduled_email**](docs/EmailApi.md#cancel_scheduled_email) | **DELETE** /v1/email/messages/scheduled/{scheduleId} | Cancel a scheduled email
*Zernio::EmailApi* | [**create_email_draft**](docs/EmailApi.md#create_email_draft) | **POST** /v1/email/drafts | Create a draft
*Zernio::EmailApi* | [**create_email_label**](docs/EmailApi.md#create_email_label) | **POST** /v1/email/labels | Create a label
*Zernio::EmailApi* | [**create_email_signature**](docs/EmailApi.md#create_email_signature) | **POST** /v1/email/signatures | Create a signature
*Zernio::EmailApi* | [**create_imap_account**](docs/EmailApi.md#create_imap_account) | **POST** /v1/email/imap/accounts | Connect an IMAP mailbox
*Zernio::EmailApi* | [**declare_email_send_as**](docs/EmailApi.md#declare_email_send_as) | **POST** /v1/email/send-as | Declare a send-as address
*Zernio::EmailApi* | [**delete_email_draft**](docs/EmailApi.md#delete_email_draft) | **DELETE** /v1/email/drafts/{draftId} | Delete a draft
*Zernio::EmailApi* | [**delete_email_label**](docs/EmailApi.md#delete_email_label) | **DELETE** /v1/email/labels/{labelId} | Delete a label
*Zernio::EmailApi* | [**delete_email_send_as**](docs/EmailApi.md#delete_email_send_as) | **DELETE** /v1/email/send-as/{email} | Remove a declared send-as address
*Zernio::EmailApi* | [**delete_email_signature**](docs/EmailApi.md#delete_email_signature) | **DELETE** /v1/email/signatures/{signatureId} | Delete a signature
*Zernio::EmailApi* | [**discover_imap_settings**](docs/EmailApi.md#discover_imap_settings) | **POST** /v1/email/imap/discover | Find the mail settings for an address
*Zernio::EmailApi* | [**download_email_attachment**](docs/EmailApi.md#download_email_attachment) | **GET** /v1/email/attachments/{attachmentId} | Download an attachment
*Zernio::EmailApi* | [**forward_email_message**](docs/EmailApi.md#forward_email_message) | **POST** /v1/email/messages/{messageId}/forward | Forward a message
*Zernio::EmailApi* | [**get_email_draft**](docs/EmailApi.md#get_email_draft) | **GET** /v1/email/drafts/{draftId} | Get a draft
*Zernio::EmailApi* | [**get_email_message**](docs/EmailApi.md#get_email_message) | **GET** /v1/email/messages/{messageId} | Get an email message
*Zernio::EmailApi* | [**get_email_signature**](docs/EmailApi.md#get_email_signature) | **GET** /v1/email/signatures/{signatureId} | Get a signature
*Zernio::EmailApi* | [**get_email_thread**](docs/EmailApi.md#get_email_thread) | **GET** /v1/email/threads/{threadId} | Get an email thread with its messages
*Zernio::EmailApi* | [**get_scheduled_email**](docs/EmailApi.md#get_scheduled_email) | **GET** /v1/email/messages/scheduled/{scheduleId} | Get a scheduled email
*Zernio::EmailApi* | [**import_email_signatures**](docs/EmailApi.md#import_email_signatures) | **POST** /v1/email/signatures/import | Import Gmail signatures
*Zernio::EmailApi* | [**list_email_drafts**](docs/EmailApi.md#list_email_drafts) | **GET** /v1/email/drafts | List drafts
*Zernio::EmailApi* | [**list_email_folders**](docs/EmailApi.md#list_email_folders) | **GET** /v1/email/folders | List mailbox folders
*Zernio::EmailApi* | [**list_email_labels**](docs/EmailApi.md#list_email_labels) | **GET** /v1/email/labels | List labels
*Zernio::EmailApi* | [**list_email_messages**](docs/EmailApi.md#list_email_messages) | **GET** /v1/email/messages | List email messages
*Zernio::EmailApi* | [**list_email_send_as**](docs/EmailApi.md#list_email_send_as) | **GET** /v1/email/send-as | List send-as addresses
*Zernio::EmailApi* | [**list_email_shared_mailboxes**](docs/EmailApi.md#list_email_shared_mailboxes) | **GET** /v1/email/shared-mailboxes | List shared mailboxes
*Zernio::EmailApi* | [**list_email_signatures**](docs/EmailApi.md#list_email_signatures) | **GET** /v1/email/signatures | List signatures
*Zernio::EmailApi* | [**list_email_threads**](docs/EmailApi.md#list_email_threads) | **GET** /v1/email/threads | List email threads
*Zernio::EmailApi* | [**list_scheduled_emails**](docs/EmailApi.md#list_scheduled_emails) | **GET** /v1/email/messages/scheduled | List scheduled emails
*Zernio::EmailApi* | [**reply_email_message**](docs/EmailApi.md#reply_email_message) | **POST** /v1/email/messages/{messageId}/reply | Reply to a message
*Zernio::EmailApi* | [**send_email_draft**](docs/EmailApi.md#send_email_draft) | **POST** /v1/email/drafts/{draftId}/send | Send a draft
*Zernio::EmailApi* | [**send_email_message**](docs/EmailApi.md#send_email_message) | **POST** /v1/email/messages | Send an email
*Zernio::EmailApi* | [**trash_email_message**](docs/EmailApi.md#trash_email_message) | **DELETE** /v1/email/messages/{messageId} | Move a message to trash
*Zernio::EmailApi* | [**update_email_draft**](docs/EmailApi.md#update_email_draft) | **PATCH** /v1/email/drafts/{draftId} | Update a draft
*Zernio::EmailApi* | [**update_email_message**](docs/EmailApi.md#update_email_message) | **PATCH** /v1/email/messages/{messageId} | Mark read or starred, label, or move a message
*Zernio::EmailApi* | [**update_email_signature**](docs/EmailApi.md#update_email_signature) | **PATCH** /v1/email/signatures/{signatureId} | Update a signature
*Zernio::EmailApi* | [**update_email_thread**](docs/EmailApi.md#update_email_thread) | **PATCH** /v1/email/threads/{threadId} | Update every message in a thread
*Zernio::FeedbackApi* | [**submit_feedback**](docs/FeedbackApi.md#submit_feedback) | **POST** /v1/feedback | Submit feedback
*Zernio::FilesApi* | [**create_file_picker_session**](docs/FilesApi.md#create_file_picker_session) | **POST** /v1/files/picker-sessions | Create a hosted Google Picker session
*Zernio::FilesApi* | [**create_folder**](docs/FilesApi.md#create_folder) | **POST** /v1/files/folders | Create a folder
*Zernio::FilesApi* | [**download_file**](docs/FilesApi.md#download_file) | **GET** /v1/files/{fileId}/download | Download a file
*Zernio::FilesApi* | [**get_file**](docs/FilesApi.md#get_file) | **GET** /v1/files/{fileId} | Get a file or folder
*Zernio::FilesApi* | [**get_file_share_link**](docs/FilesApi.md#get_file_share_link) | **GET** /v1/files/{fileId}/share-link | Get an anyone-with-the-link share link
*Zernio::FilesApi* | [**list_files**](docs/FilesApi.md#list_files) | **GET** /v1/files | List files in a folder or search the drive
*Zernio::FilesApi* | [**trash_file**](docs/FilesApi.md#trash_file) | **DELETE** /v1/files/{fileId} | Move a file to the trash
*Zernio::FilesApi* | [**update_file**](docs/FilesApi.md#update_file) | **PATCH** /v1/files/{fileId} | Rename or move a file
*Zernio::FilesApi* | [**upload_file**](docs/FilesApi.md#upload_file) | **POST** /v1/files | Upload a file
*Zernio::GMBAttributesApi* | [**get_gmb_attribute_metadata**](docs/GMBAttributesApi.md#get_gmb_attribute_metadata) | **GET** /v1/accounts/{accountId}/gmb-attribute-metadata | Get attribute metadata
*Zernio::GMBAttributesApi* | [**get_google_business_attributes**](docs/GMBAttributesApi.md#get_google_business_attributes) | **GET** /v1/accounts/{accountId}/gmb-attributes | Get attributes
*Zernio::GMBAttributesApi* | [**update_google_business_attributes**](docs/GMBAttributesApi.md#update_google_business_attributes) | **PUT** /v1/accounts/{accountId}/gmb-attributes | Update attributes
*Zernio::GMBFoodMenusApi* | [**get_google_business_food_menus**](docs/GMBFoodMenusApi.md#get_google_business_food_menus) | **GET** /v1/accounts/{accountId}/gmb-food-menus | Get food menus
*Zernio::GMBFoodMenusApi* | [**update_google_business_food_menus**](docs/GMBFoodMenusApi.md#update_google_business_food_menus) | **PUT** /v1/accounts/{accountId}/gmb-food-menus | Update food menus
*Zernio::GMBLocationDetailsApi* | [**get_google_business_location_details**](docs/GMBLocationDetailsApi.md#get_google_business_location_details) | **GET** /v1/accounts/{accountId}/gmb-location-details | Get location details
*Zernio::GMBLocationDetailsApi* | [**update_google_business_location_details**](docs/GMBLocationDetailsApi.md#update_google_business_location_details) | **PUT** /v1/accounts/{accountId}/gmb-location-details | Update location details
*Zernio::GMBMediaApi* | [**create_google_business_media**](docs/GMBMediaApi.md#create_google_business_media) | **POST** /v1/accounts/{accountId}/gmb-media | Upload photo
*Zernio::GMBMediaApi* | [**delete_google_business_media**](docs/GMBMediaApi.md#delete_google_business_media) | **DELETE** /v1/accounts/{accountId}/gmb-media | Delete photo
*Zernio::GMBMediaApi* | [**list_google_business_media**](docs/GMBMediaApi.md#list_google_business_media) | **GET** /v1/accounts/{accountId}/gmb-media | List media
*Zernio::GMBPlaceActionsApi* | [**create_google_business_place_action**](docs/GMBPlaceActionsApi.md#create_google_business_place_action) | **POST** /v1/accounts/{accountId}/gmb-place-actions | Create action link
*Zernio::GMBPlaceActionsApi* | [**delete_google_business_place_action**](docs/GMBPlaceActionsApi.md#delete_google_business_place_action) | **DELETE** /v1/accounts/{accountId}/gmb-place-actions | Delete action link
*Zernio::GMBPlaceActionsApi* | [**list_google_business_place_actions**](docs/GMBPlaceActionsApi.md#list_google_business_place_actions) | **GET** /v1/accounts/{accountId}/gmb-place-actions | List action links
*Zernio::GMBPlaceActionsApi* | [**update_google_business_place_action**](docs/GMBPlaceActionsApi.md#update_google_business_place_action) | **PATCH** /v1/accounts/{accountId}/gmb-place-actions | Update action link
*Zernio::GMBReviewsApi* | [**batch_get_google_business_reviews**](docs/GMBReviewsApi.md#batch_get_google_business_reviews) | **POST** /v1/accounts/{accountId}/gmb-reviews/batch | Batch get reviews
*Zernio::GMBReviewsApi* | [**delete_google_business_review_reply**](docs/GMBReviewsApi.md#delete_google_business_review_reply) | **DELETE** /v1/accounts/{accountId}/gmb-reviews/{reviewId}/reply | Delete a review reply
*Zernio::GMBReviewsApi* | [**get_google_business_review**](docs/GMBReviewsApi.md#get_google_business_review) | **GET** /v1/accounts/{accountId}/gmb-reviews/{reviewId} | Get a review
*Zernio::GMBReviewsApi* | [**get_google_business_reviews**](docs/GMBReviewsApi.md#get_google_business_reviews) | **GET** /v1/accounts/{accountId}/gmb-reviews | Get reviews
*Zernio::GMBReviewsApi* | [**reply_to_google_business_review**](docs/GMBReviewsApi.md#reply_to_google_business_review) | **POST** /v1/accounts/{accountId}/gmb-reviews/{reviewId}/reply | Reply to a review
*Zernio::GMBServicesApi* | [**get_google_business_services**](docs/GMBServicesApi.md#get_google_business_services) | **GET** /v1/accounts/{accountId}/gmb-services | Get services
*Zernio::GMBServicesApi* | [**update_google_business_services**](docs/GMBServicesApi.md#update_google_business_services) | **PUT** /v1/accounts/{accountId}/gmb-services | Replace services
*Zernio::GMBVerificationsApi* | [**complete_google_business_verification**](docs/GMBVerificationsApi.md#complete_google_business_verification) | **POST** /v1/accounts/{accountId}/gmb-verifications/{verificationId}/complete | Complete a verification
*Zernio::GMBVerificationsApi* | [**fetch_google_business_verification_options**](docs/GMBVerificationsApi.md#fetch_google_business_verification_options) | **POST** /v1/accounts/{accountId}/gmb-verifications/options | Fetch verification options
*Zernio::GMBVerificationsApi* | [**get_google_business_verifications**](docs/GMBVerificationsApi.md#get_google_business_verifications) | **GET** /v1/accounts/{accountId}/gmb-verifications | Get verification state
*Zernio::GMBVerificationsApi* | [**start_google_business_verification**](docs/GMBVerificationsApi.md#start_google_business_verification) | **POST** /v1/accounts/{accountId}/gmb-verifications | Start a verification
*Zernio::IMessageApi* | [**add_imessage_group_participant**](docs/IMessageApi.md#add_imessage_group_participant) | **POST** /v1/imessage/groups/{conversationId}/participants | Add a participant to an iMessage group
*Zernio::IMessageApi* | [**add_imessage_sandbox_contact**](docs/IMessageApi.md#add_imessage_sandbox_contact) | **POST** /v1/imessage/sandbox/contacts | Add an iMessage sandbox contact
*Zernio::IMessageApi* | [**cancel_imessage_sender**](docs/IMessageApi.md#cancel_imessage_sender) | **DELETE** /v1/imessage/senders/{senderId} | Cancel an iMessage sender
*Zernio::IMessageApi* | [**create_imessage_group**](docs/IMessageApi.md#create_imessage_group) | **POST** /v1/imessage/groups | Start an iMessage group chat
*Zernio::IMessageApi* | [**create_imessage_opt_in_link**](docs/IMessageApi.md#create_imessage_opt_in_link) | **POST** /v1/imessage/senders/{senderId}/opt-in-links | Create a tracked iMessage opt-in link
*Zernio::IMessageApi* | [**get_imessage_group**](docs/IMessageApi.md#get_imessage_group) | **GET** /v1/imessage/groups/{conversationId} | Get an iMessage group
*Zernio::IMessageApi* | [**get_imessage_sender**](docs/IMessageApi.md#get_imessage_sender) | **GET** /v1/imessage/senders/{senderId} | Get iMessage sender status
*Zernio::IMessageApi* | [**list_imessage_audience**](docs/IMessageApi.md#list_imessage_audience) | **GET** /v1/imessage/audience | List iMessage audience
*Zernio::IMessageApi* | [**list_imessage_available_numbers**](docs/IMessageApi.md#list_imessage_available_numbers) | **GET** /v1/imessage/senders/available-numbers | List instantly available iMessage numbers
*Zernio::IMessageApi* | [**list_imessage_sandbox_contacts**](docs/IMessageApi.md#list_imessage_sandbox_contacts) | **GET** /v1/imessage/sandbox/contacts | List iMessage sandbox contacts
*Zernio::IMessageApi* | [**list_imessage_sender_orders**](docs/IMessageApi.md#list_imessage_sender_orders) | **GET** /v1/imessage/senders/order | List iMessage sender orders
*Zernio::IMessageApi* | [**list_imessage_senders**](docs/IMessageApi.md#list_imessage_senders) | **GET** /v1/imessage/senders | List iMessage senders
*Zernio::IMessageApi* | [**order_imessage_sender**](docs/IMessageApi.md#order_imessage_sender) | **POST** /v1/imessage/senders/order | Order a new iMessage sender
*Zernio::IMessageApi* | [**register_imessage_sender**](docs/IMessageApi.md#register_imessage_sender) | **POST** /v1/imessage/senders | Register an iMessage sender
*Zernio::IMessageApi* | [**remove_imessage_group_participant**](docs/IMessageApi.md#remove_imessage_group_participant) | **DELETE** /v1/imessage/groups/{conversationId}/participants | Remove a participant from an iMessage group
*Zernio::IMessageApi* | [**remove_imessage_sandbox_contact**](docs/IMessageApi.md#remove_imessage_sandbox_contact) | **DELETE** /v1/imessage/sandbox/contacts/{contactId} | Remove an iMessage sandbox contact
*Zernio::IMessageApi* | [**reserve_imessage_available_number**](docs/IMessageApi.md#reserve_imessage_available_number) | **POST** /v1/imessage/senders/available-numbers/{numberId}/reserve | Reserve an available iMessage number
*Zernio::IMessageApi* | [**set_imessage_subscription**](docs/IMessageApi.md#set_imessage_subscription) | **POST** /v1/imessage/audience/subscription | Subscribe or opt out an iMessage contact
*Zernio::IMessageApi* | [**update_imessage_group**](docs/IMessageApi.md#update_imessage_group) | **PATCH** /v1/imessage/groups/{conversationId} | Rename an iMessage group or change its photo
*Zernio::IMessageApi* | [**update_imessage_sender**](docs/IMessageApi.md#update_imessage_sender) | **PATCH** /v1/imessage/senders/{senderId} | Update an iMessage sender
*Zernio::InboxAnalyticsApi* | [**get_inbox_conversation_analytics**](docs/InboxAnalyticsApi.md#get_inbox_conversation_analytics) | **GET** /v1/analytics/inbox/conversations/{conversationId} | Get conversation analytics
*Zernio::InboxAnalyticsApi* | [**get_inbox_heatmap**](docs/InboxAnalyticsApi.md#get_inbox_heatmap) | **GET** /v1/analytics/inbox/heatmap | Get day × hour heatmap
*Zernio::InboxAnalyticsApi* | [**get_inbox_response_time**](docs/InboxAnalyticsApi.md#get_inbox_response_time) | **GET** /v1/analytics/inbox/response-time | Get inbox response-time stats
*Zernio::InboxAnalyticsApi* | [**get_inbox_source_breakdown**](docs/InboxAnalyticsApi.md#get_inbox_source_breakdown) | **GET** /v1/analytics/inbox/source-breakdown | Get inbox source breakdown
*Zernio::InboxAnalyticsApi* | [**get_inbox_top_accounts**](docs/InboxAnalyticsApi.md#get_inbox_top_accounts) | **GET** /v1/analytics/inbox/top-accounts | Get top accounts by inbox volume
*Zernio::InboxAnalyticsApi* | [**get_inbox_volume**](docs/InboxAnalyticsApi.md#get_inbox_volume) | **GET** /v1/analytics/inbox/volume | Get inbox messaging volume
*Zernio::InboxAnalyticsApi* | [**list_inbox_conversation_analytics**](docs/InboxAnalyticsApi.md#list_inbox_conversation_analytics) | **GET** /v1/analytics/inbox/conversations | List conversation analytics
*Zernio::InstagramApi* | [**get_instagram_audio**](docs/InstagramApi.md#get_instagram_audio) | **GET** /v1/accounts/{accountId}/instagram/audio/{audioId} | Get Instagram audio metadata
*Zernio::InstagramApi* | [**get_instagram_business_discovery**](docs/InstagramApi.md#get_instagram_business_discovery) | **GET** /v1/accounts/{accountId}/instagram/business-discovery | Look up a public Instagram Business account
*Zernio::InstagramApi* | [**get_instagram_mentioned_comment**](docs/InstagramApi.md#get_instagram_mentioned_comment) | **GET** /v1/accounts/{accountId}/instagram/mentions/comments/{commentId} | Get a comment that mentions an Instagram account
*Zernio::InstagramApi* | [**get_instagram_mentioned_media**](docs/InstagramApi.md#get_instagram_mentioned_media) | **GET** /v1/accounts/{accountId}/instagram/mentions/media/{mediaId} | Get a post that mentions an Instagram account in its caption
*Zernio::InstagramApi* | [**get_instagram_publishing_limit**](docs/InstagramApi.md#get_instagram_publishing_limit) | **GET** /v1/accounts/{accountId}/instagram/publishing-limit | Get Instagram publishing limit
*Zernio::InstagramApi* | [**get_instagram_story_insights**](docs/InstagramApi.md#get_instagram_story_insights) | **GET** /v1/accounts/{accountId}/instagram/stories/{storyId}/insights | Get Instagram story insights
*Zernio::InstagramApi* | [**list_instagram_collaboration_invites**](docs/InstagramApi.md#list_instagram_collaboration_invites) | **GET** /v1/accounts/{accountId}/instagram/collaboration-invites | List the collaboration invites an Instagram account received
*Zernio::InstagramApi* | [**list_instagram_live_media**](docs/InstagramApi.md#list_instagram_live_media) | **GET** /v1/accounts/{accountId}/instagram/live-media | List the live broadcasts of an Instagram account
*Zernio::InstagramApi* | [**list_instagram_media_collaborators**](docs/InstagramApi.md#list_instagram_media_collaborators) | **GET** /v1/accounts/{accountId}/instagram/media/{mediaId}/collaborators | List the collaborators of an Instagram post
*Zernio::InstagramApi* | [**list_instagram_stories**](docs/InstagramApi.md#list_instagram_stories) | **GET** /v1/accounts/{accountId}/instagram/stories | List active Instagram stories
*Zernio::InstagramApi* | [**list_instagram_tagged_media**](docs/InstagramApi.md#list_instagram_tagged_media) | **GET** /v1/accounts/{accountId}/instagram/tags | List the posts an Instagram account is tagged in
*Zernio::InstagramApi* | [**respond_to_instagram_collaboration_invite**](docs/InstagramApi.md#respond_to_instagram_collaboration_invite) | **POST** /v1/accounts/{accountId}/instagram/collaboration-invites/{mediaId} | Accept or decline an Instagram collaboration invite
*Zernio::InstagramApi* | [**search_instagram_audio**](docs/InstagramApi.md#search_instagram_audio) | **GET** /v1/accounts/{accountId}/instagram/audio | Search Instagram audio
*Zernio::InstagramApi* | [**search_instagram_hashtag**](docs/InstagramApi.md#search_instagram_hashtag) | **GET** /v1/accounts/{accountId}/instagram/hashtag-search | Search public Instagram media by hashtag
*Zernio::InvitesApi* | [**create_invite_token**](docs/InvitesApi.md#create_invite_token) | **POST** /v1/invite/tokens | Create invite token
*Zernio::LeadGenApi* | [**archive_lead_form**](docs/LeadGenApi.md#archive_lead_form) | **DELETE** /v1/ads/lead-forms/{formId} | Archive a lead form
*Zernio::LeadGenApi* | [**count_leads**](docs/LeadGenApi.md#count_leads) | **GET** /v1/ads/leads/counts | Count leads by status
*Zernio::LeadGenApi* | [**create_lead**](docs/LeadGenApi.md#create_lead) | **POST** /v1/leads | Create a lead from your own form
*Zernio::LeadGenApi* | [**create_lead_form**](docs/LeadGenApi.md#create_lead_form) | **POST** /v1/ads/lead-forms | Create a lead form
*Zernio::LeadGenApi* | [**create_test_lead**](docs/LeadGenApi.md#create_test_lead) | **POST** /v1/ads/lead-forms/{formId}/test-leads | Create a test lead
*Zernio::LeadGenApi* | [**delete_lead**](docs/LeadGenApi.md#delete_lead) | **DELETE** /v1/ads/leads/{id} | Delete a Meta lead
*Zernio::LeadGenApi* | [**delete_test_lead**](docs/LeadGenApi.md#delete_test_lead) | **DELETE** /v1/ads/lead-forms/{formId}/test-leads | Delete a test lead
*Zernio::LeadGenApi* | [**get_lead_form**](docs/LeadGenApi.md#get_lead_form) | **GET** /v1/ads/lead-forms/{formId} | Get a lead form
*Zernio::LeadGenApi* | [**list_form_leads**](docs/LeadGenApi.md#list_form_leads) | **GET** /v1/ads/lead-forms/{formId}/leads | List leads for a single form
*Zernio::LeadGenApi* | [**list_lead_forms**](docs/LeadGenApi.md#list_lead_forms) | **GET** /v1/ads/lead-forms | List lead forms
*Zernio::LeadGenApi* | [**list_leads**](docs/LeadGenApi.md#list_leads) | **GET** /v1/ads/leads | List submitted leads
*Zernio::LeadGenApi* | [**update_lead**](docs/LeadGenApi.md#update_lead) | **PATCH** /v1/ads/leads/{id} | Update a lead's status
*Zernio::LedgerApi* | [**get_ledger_balances**](docs/LedgerApi.md#get_ledger_balances) | **GET** /v1/ledger/balances | Get ledger balances
*Zernio::LedgerApi* | [**list_ledger_entries**](docs/LedgerApi.md#list_ledger_entries) | **GET** /v1/ledger/entries | List ledger entries
*Zernio::LinkedInMentionsApi* | [**get_linked_in_mentions**](docs/LinkedInMentionsApi.md#get_linked_in_mentions) | **GET** /v1/accounts/{accountId}/linkedin-mentions | Resolve LinkedIn mention
*Zernio::LogsApi* | [**export_logs**](docs/LogsApi.md#export_logs) | **GET** /v1/logs/export | Export activity logs
*Zernio::LogsApi* | [**get_log_facets**](docs/LogsApi.md#get_log_facets) | **GET** /v1/logs/facets | Count activity logs by field value
*Zernio::LogsApi* | [**get_log_histogram**](docs/LogsApi.md#get_log_histogram) | **GET** /v1/logs/histogram | Count activity logs over time
*Zernio::LogsApi* | [**list_logs**](docs/LogsApi.md#list_logs) | **GET** /v1/logs | List activity logs
*Zernio::MediaApi* | [**get_media_presigned_url**](docs/MediaApi.md#get_media_presigned_url) | **POST** /v1/media/presign | Get upload URL
*Zernio::MediaApi* | [**prepare_media**](docs/MediaApi.md#prepare_media) | **POST** /v1/media/prepare | Prepare media for a platform
*Zernio::MentionsApi* | [**list_inbox_mentions**](docs/MentionsApi.md#list_inbox_mentions) | **GET** /v1/inbox/mentions | List mentions
*Zernio::MentionsApi* | [**reply_to_mention**](docs/MentionsApi.md#reply_to_mention) | **POST** /v1/inbox/mentions/reply | Reply to a mention
*Zernio::MessagesApi* | [**accept_conversation_request**](docs/MessagesApi.md#accept_conversation_request) | **POST** /v1/inbox/conversations/{conversationId}/accept | Accept a message request
*Zernio::MessagesApi* | [**add_conversation_label**](docs/MessagesApi.md#add_conversation_label) | **POST** /v1/inbox/conversations/{conversationId}/labels | Add a label to a conversation
*Zernio::MessagesApi* | [**add_message_reaction**](docs/MessagesApi.md#add_message_reaction) | **POST** /v1/inbox/conversations/{conversationId}/messages/{messageId}/reactions | Add reaction
*Zernio::MessagesApi* | [**create_inbox_conversation**](docs/MessagesApi.md#create_inbox_conversation) | **POST** /v1/inbox/conversations | Create conversation
*Zernio::MessagesApi* | [**create_inbox_label**](docs/MessagesApi.md#create_inbox_label) | **POST** /v1/inbox/labels | Create a conversation label
*Zernio::MessagesApi* | [**delete_inbox_conversation**](docs/MessagesApi.md#delete_inbox_conversation) | **DELETE** /v1/inbox/conversations/{conversationId} | Delete conversation
*Zernio::MessagesApi* | [**delete_inbox_label**](docs/MessagesApi.md#delete_inbox_label) | **DELETE** /v1/inbox/labels/{labelId} | Delete a conversation label
*Zernio::MessagesApi* | [**delete_inbox_message**](docs/MessagesApi.md#delete_inbox_message) | **DELETE** /v1/inbox/conversations/{conversationId}/messages/{messageId} | Delete message
*Zernio::MessagesApi* | [**edit_inbox_message**](docs/MessagesApi.md#edit_inbox_message) | **PATCH** /v1/inbox/conversations/{conversationId}/messages/{messageId} | Edit message
*Zernio::MessagesApi* | [**get_inbox_conversation**](docs/MessagesApi.md#get_inbox_conversation) | **GET** /v1/inbox/conversations/{conversationId} | Get conversation
*Zernio::MessagesApi* | [**get_inbox_conversation_messages**](docs/MessagesApi.md#get_inbox_conversation_messages) | **GET** /v1/inbox/conversations/{conversationId}/messages | List messages
*Zernio::MessagesApi* | [**get_inbox_unread_count**](docs/MessagesApi.md#get_inbox_unread_count) | **GET** /v1/inbox/unread-count | Count unread conversations
*Zernio::MessagesApi* | [**get_message_attachment**](docs/MessagesApi.md#get_message_attachment) | **GET** /v1/inbox/conversations/{conversationId}/messages/{messageId}/attachments/{index} | Resolve message attachment
*Zernio::MessagesApi* | [**get_messenger_contact**](docs/MessagesApi.md#get_messenger_contact) | **GET** /v1/inbox/conversations/{conversationId}/messenger-contact | Get a Messenger contact's language, time zone and gender
*Zernio::MessagesApi* | [**list_conversation_labels**](docs/MessagesApi.md#list_conversation_labels) | **GET** /v1/inbox/conversations/{conversationId}/labels | List the labels on a conversation
*Zernio::MessagesApi* | [**list_inbox_conversations**](docs/MessagesApi.md#list_inbox_conversations) | **GET** /v1/inbox/conversations | List conversations
*Zernio::MessagesApi* | [**list_inbox_labels**](docs/MessagesApi.md#list_inbox_labels) | **GET** /v1/inbox/labels | List the Page's conversation labels
*Zernio::MessagesApi* | [**mark_conversation_read**](docs/MessagesApi.md#mark_conversation_read) | **POST** /v1/inbox/conversations/{conversationId}/read | Mark a conversation as read
*Zernio::MessagesApi* | [**remove_conversation_label**](docs/MessagesApi.md#remove_conversation_label) | **DELETE** /v1/inbox/conversations/{conversationId}/labels/{labelId} | Remove a label from a conversation
*Zernio::MessagesApi* | [**remove_message_reaction**](docs/MessagesApi.md#remove_message_reaction) | **DELETE** /v1/inbox/conversations/{conversationId}/messages/{messageId}/reactions | Remove reaction
*Zernio::MessagesApi* | [**search_inbox_conversations**](docs/MessagesApi.md#search_inbox_conversations) | **GET** /v1/inbox/conversations/search | Search conversations
*Zernio::MessagesApi* | [**send_inbox_message**](docs/MessagesApi.md#send_inbox_message) | **POST** /v1/inbox/conversations/{conversationId}/messages | Send message
*Zernio::MessagesApi* | [**send_typing_indicator**](docs/MessagesApi.md#send_typing_indicator) | **POST** /v1/inbox/conversations/{conversationId}/typing | Send typing indicator
*Zernio::MessagesApi* | [**set_conversation_thread_control**](docs/MessagesApi.md#set_conversation_thread_control) | **POST** /v1/inbox/conversations/{conversationId}/thread-control | Change who answers a conversation (handover)
*Zernio::MessagesApi* | [**update_inbox_conversation**](docs/MessagesApi.md#update_inbox_conversation) | **PUT** /v1/inbox/conversations/{conversationId} | Update conversation status
*Zernio::MessagesApi* | [**upload_media_direct**](docs/MessagesApi.md#upload_media_direct) | **POST** /v1/media/upload-direct | Upload media file
*Zernio::MessagingAdsApi* | [**create_call_ad**](docs/MessagingAdsApi.md#create_call_ad) | **POST** /v1/ads/call | Create Click-to-Call ad
*Zernio::MessagingAdsApi* | [**create_ctwa_ad**](docs/MessagingAdsApi.md#create_ctwa_ad) | **POST** /v1/ads/ctwa | Create CTWA ad (deprecated)
*Zernio::MessagingAdsApi* | [**create_messaging_ad**](docs/MessagingAdsApi.md#create_messaging_ad) | **POST** /v1/ads/messaging | Create messaging ad
*Zernio::MessagingAdsApi* | [**list_ad_presets**](docs/MessagingAdsApi.md#list_ad_presets) | **GET** /v1/ads/presets | List ad presets
*Zernio::MetricsApi* | [**get_account_metrics**](docs/MetricsApi.md#get_account_metrics) | **GET** /v1/metrics/accounts | Read follower and post totals per account, platform or scope over time
*Zernio::MetricsApi* | [**get_ad_account_metrics**](docs/MetricsApi.md#get_ad_account_metrics) | **GET** /v1/metrics/ad-accounts | Read the uploaded results summed across ad accounts
*Zernio::MetricsApi* | [**get_ad_metrics**](docs/MetricsApi.md#get_ad_metrics) | **GET** /v1/metrics/ads | Read ad metrics by id, or one ad day by day with breakdowns
*Zernio::MetricsApi* | [**get_ad_set_metrics**](docs/MetricsApi.md#get_ad_set_metrics) | **GET** /v1/metrics/ad-sets | Read the delivery metrics of ad sets over a window
*Zernio::MetricsApi* | [**get_campaign_metrics**](docs/MetricsApi.md#get_campaign_metrics) | **GET** /v1/metrics/campaigns | Read the delivery metrics or the uploaded results of each campaign over a window
*Zernio::MetricsApi* | [**get_inbox_metrics**](docs/MetricsApi.md#get_inbox_metrics) | **GET** /v1/metrics/inbox | Read message volume and response times
*Zernio::MetricsApi* | [**get_insight_metrics**](docs/MetricsApi.md#get_insight_metrics) | **GET** /v1/metrics/insights | Read live account or post insights from the platform
*Zernio::MetricsApi* | [**get_metrics_catalog**](docs/MetricsApi.md#get_metrics_catalog) | **GET** /v1/metrics/catalog | List the metrics, groupings and limits of each metrics endpoint
*Zernio::MetricsApi* | [**get_post_metrics**](docs/MetricsApi.md#get_post_metrics) | **GET** /v1/metrics/posts | Read post metrics by id, day by day, as a list, or grouped
*Zernio::MetricsApi* | [**query_google_ads**](docs/MetricsApi.md#query_google_ads) | **POST** /v1/metrics/platform-queries/google-ads | Run a Google Ads Query Language search on one customer
*Zernio::MetricsApi* | [**query_google_analytics**](docs/MetricsApi.md#query_google_analytics) | **POST** /v1/metrics/platform-queries/google-analytics | Run a GA4 standard or realtime report on one property
*Zernio::MetricsApi* | [**query_meta_ads**](docs/MetricsApi.md#query_meta_ads) | **POST** /v1/metrics/platform-queries/meta-ads | Run a Meta Marketing API insights query on one ad account
*Zernio::MetricsApi* | [**query_tik_tok_ads**](docs/MetricsApi.md#query_tik_tok_ads) | **POST** /v1/metrics/platform-queries/tiktok-ads | Run a TikTok Marketing API report on one advertiser
*Zernio::OAuthServerApi* | [**delete_o_auth_client**](docs/OAuthServerApi.md#delete_o_auth_client) | **DELETE** /oauth/register/{clientId} | Delete an OAuth client
*Zernio::OAuthServerApi* | [**exchange_o_auth_token**](docs/OAuthServerApi.md#exchange_o_auth_token) | **POST** /oauth/token | Exchange a code or refresh token
*Zernio::OAuthServerApi* | [**get_o_auth_user_info**](docs/OAuthServerApi.md#get_o_auth_user_info) | **GET** /oauth/userinfo | Get the signed-in user
*Zernio::OAuthServerApi* | [**register_o_auth_client**](docs/OAuthServerApi.md#register_o_auth_client) | **POST** /oauth/register | Register an OAuth client
*Zernio::OAuthServerApi* | [**revoke_o_auth_token**](docs/OAuthServerApi.md#revoke_o_auth_token) | **POST** /oauth/revoke | Revoke a token
*Zernio::PhoneNumbersApi* | [**cancel_phone_number_port_in**](docs/PhoneNumbersApi.md#cancel_phone_number_port_in) | **DELETE** /v1/phone-numbers/port-in/{id} | Cancel a port-in
*Zernio::PhoneNumbersApi* | [**check_phone_number_availability**](docs/PhoneNumbersApi.md#check_phone_number_availability) | **GET** /v1/phone-numbers/availability | Check country availability
*Zernio::PhoneNumbersApi* | [**check_phone_number_portability**](docs/PhoneNumbersApi.md#check_phone_number_portability) | **POST** /v1/phone-numbers/port-in/check | Check portability
*Zernio::PhoneNumbersApi* | [**create_phone_number_kyc_link**](docs/PhoneNumbersApi.md#create_phone_number_kyc_link) | **POST** /v1/phone-numbers/kyc/share | Create a hosted KYC link
*Zernio::PhoneNumbersApi* | [**create_phone_number_port_in**](docs/PhoneNumbersApi.md#create_phone_number_port_in) | **POST** /v1/phone-numbers/port-in | Port numbers in
*Zernio::PhoneNumbersApi* | [**create_phone_number_stock_watch**](docs/PhoneNumbersApi.md#create_phone_number_stock_watch) | **POST** /v1/phone-numbers/stock-watches | Watch an out-of-stock country
*Zernio::PhoneNumbersApi* | [**delete_phone_number_stock_watch**](docs/PhoneNumbersApi.md#delete_phone_number_stock_watch) | **DELETE** /v1/phone-numbers/stock-watches/{id} | Stop watching a country
*Zernio::PhoneNumbersApi* | [**get_phone_number**](docs/PhoneNumbersApi.md#get_phone_number) | **GET** /v1/phone-numbers/{id} | Get phone number
*Zernio::PhoneNumbersApi* | [**get_phone_number_claim**](docs/PhoneNumbersApi.md#get_phone_number_claim) | **GET** /v1/phone-numbers/claims/{claimId} | Resolve a number claim
*Zernio::PhoneNumbersApi* | [**get_phone_number_kyc_form**](docs/PhoneNumbersApi.md#get_phone_number_kyc_form) | **GET** /v1/phone-numbers/kyc | Get KYC form spec
*Zernio::PhoneNumbersApi* | [**get_phone_number_port_claim**](docs/PhoneNumbersApi.md#get_phone_number_port_claim) | **GET** /v1/phone-numbers/port-in/claims/{claimId} | Resolve a port claim
*Zernio::PhoneNumbersApi* | [**get_phone_number_port_in_order_requirements**](docs/PhoneNumbersApi.md#get_phone_number_port_in_order_requirements) | **GET** /v1/phone-numbers/port-in/{id}/requirements | A port-in order's pending requirements
*Zernio::PhoneNumbersApi* | [**get_phone_number_port_in_requirements**](docs/PhoneNumbersApi.md#get_phone_number_port_in_requirements) | **GET** /v1/phone-numbers/port-in/requirements | Country porting requirements
*Zernio::PhoneNumbersApi* | [**get_phone_number_remediation**](docs/PhoneNumbersApi.md#get_phone_number_remediation) | **GET** /v1/phone-numbers/{id}/remediate | Get declined requirements
*Zernio::PhoneNumbersApi* | [**list_phone_number_countries**](docs/PhoneNumbersApi.md#list_phone_number_countries) | **GET** /v1/phone-numbers/countries | List offerable number countries
*Zernio::PhoneNumbersApi* | [**list_phone_number_port_ins**](docs/PhoneNumbersApi.md#list_phone_number_port_ins) | **GET** /v1/phone-numbers/port-in | List port-in orders
*Zernio::PhoneNumbersApi* | [**list_phone_number_stock_watches**](docs/PhoneNumbersApi.md#list_phone_number_stock_watches) | **GET** /v1/phone-numbers/stock-watches | List stock watches
*Zernio::PhoneNumbersApi* | [**list_phone_numbers**](docs/PhoneNumbersApi.md#list_phone_numbers) | **GET** /v1/phone-numbers | List phone numbers
*Zernio::PhoneNumbersApi* | [**purchase_phone_number**](docs/PhoneNumbersApi.md#purchase_phone_number) | **POST** /v1/phone-numbers/purchase | Purchase phone number
*Zernio::PhoneNumbersApi* | [**release_phone_number**](docs/PhoneNumbersApi.md#release_phone_number) | **DELETE** /v1/phone-numbers/{id} | Release phone number
*Zernio::PhoneNumbersApi* | [**remediate_phone_number**](docs/PhoneNumbersApi.md#remediate_phone_number) | **POST** /v1/phone-numbers/{id}/remediate | Resubmit a declined number
*Zernio::PhoneNumbersApi* | [**reply_to_phone_number_reviewer**](docs/PhoneNumbersApi.md#reply_to_phone_number_reviewer) | **POST** /v1/phone-numbers/{id}/remediate/reply | Reply to the regulatory reviewer
*Zernio::PhoneNumbersApi* | [**request_phone_number_whats_app_code**](docs/PhoneNumbersApi.md#request_phone_number_whats_app_code) | **POST** /v1/phone-numbers/{id}/whatsapp/request-code | Request the WhatsApp verification code for a number
*Zernio::PhoneNumbersApi* | [**respond_to_phone_number_reviewer**](docs/PhoneNumbersApi.md#respond_to_phone_number_reviewer) | **POST** /v1/phone-numbers/{id}/remediate/respond | Respond to the regulatory reviewer (message + corrections)
*Zernio::PhoneNumbersApi* | [**review_phone_number_kyc_packet**](docs/PhoneNumbersApi.md#review_phone_number_kyc_packet) | **POST** /v1/phone-numbers/kyc/review-packet | Pre-review a KYC packet
*Zernio::PhoneNumbersApi* | [**search_available_phone_numbers**](docs/PhoneNumbersApi.md#search_available_phone_numbers) | **GET** /v1/phone-numbers/available | Search available numbers
*Zernio::PhoneNumbersApi* | [**submit_phone_number_kyc**](docs/PhoneNumbersApi.md#submit_phone_number_kyc) | **POST** /v1/phone-numbers/kyc | Submit KYC
*Zernio::PhoneNumbersApi* | [**upload_phone_number_kyc_document**](docs/PhoneNumbersApi.md#upload_phone_number_kyc_document) | **POST** /v1/phone-numbers/kyc/upload-document | Upload a KYC document
*Zernio::PhoneNumbersApi* | [**upload_phone_number_port_in_document**](docs/PhoneNumbersApi.md#upload_phone_number_port_in_document) | **POST** /v1/phone-numbers/port-in/documents | Upload a porting document
*Zernio::PhoneNumbersApi* | [**validate_phone_number_kyc_address**](docs/PhoneNumbersApi.md#validate_phone_number_kyc_address) | **POST** /v1/phone-numbers/kyc/validate-address | Pre-validate KYC address
*Zernio::PhoneNumbersApi* | [**view_phone_number_kyc_document**](docs/PhoneNumbersApi.md#view_phone_number_kyc_document) | **GET** /v1/phone-numbers/kyc/document/{documentId} | View a KYC document on file
*Zernio::PostsApi* | [**bulk_delete_posts**](docs/PostsApi.md#bulk_delete_posts) | **DELETE** /v1/posts/bulk-delete | Delete posts in bulk
*Zernio::PostsApi* | [**bulk_upload_posts**](docs/PostsApi.md#bulk_upload_posts) | **POST** /v1/posts/bulk-upload | Bulk upload from CSV
*Zernio::PostsApi* | [**create_post**](docs/PostsApi.md#create_post) | **POST** /v1/posts | Create post
*Zernio::PostsApi* | [**delete_post**](docs/PostsApi.md#delete_post) | **DELETE** /v1/posts/{postId} | Delete post
*Zernio::PostsApi* | [**edit_post**](docs/PostsApi.md#edit_post) | **POST** /v1/posts/{postId}/edit | Edit published post
*Zernio::PostsApi* | [**get_post**](docs/PostsApi.md#get_post) | **GET** /v1/posts/{postId} | Get post
*Zernio::PostsApi* | [**hide_post**](docs/PostsApi.md#hide_post) | **POST** /v1/posts/{postId}/hide | Hide post
*Zernio::PostsApi* | [**list_posts**](docs/PostsApi.md#list_posts) | **GET** /v1/posts | List posts
*Zernio::PostsApi* | [**pin_post**](docs/PostsApi.md#pin_post) | **POST** /v1/posts/{postId}/pin | Pin post
*Zernio::PostsApi* | [**retry_post**](docs/PostsApi.md#retry_post) | **POST** /v1/posts/{postId}/retry | Retry failed post
*Zernio::PostsApi* | [**review_post**](docs/PostsApi.md#review_post) | **POST** /v1/posts/{postId}/review | Approve or reject a post
*Zernio::PostsApi* | [**set_post_comments_enabled**](docs/PostsApi.md#set_post_comments_enabled) | **POST** /v1/posts/{postId}/comments-enabled | Turn comments on or off
*Zernio::PostsApi* | [**unpin_post**](docs/PostsApi.md#unpin_post) | **POST** /v1/posts/{postId}/unpin | Unpin post
*Zernio::PostsApi* | [**unpublish_post**](docs/PostsApi.md#unpublish_post) | **POST** /v1/posts/{postId}/unpublish | Unpublish post
*Zernio::PostsApi* | [**update_post**](docs/PostsApi.md#update_post) | **PUT** /v1/posts/{postId} | Update post
*Zernio::PostsApi* | [**update_post_metadata**](docs/PostsApi.md#update_post_metadata) | **POST** /v1/posts/{postId}/update-metadata | Update post metadata
*Zernio::ProductCatalogsApi* | [**batch_ad_catalog_products**](docs/ProductCatalogsApi.md#batch_ad_catalog_products) | **POST** /v1/ads/catalogs/{catalogId}/products/batch | Create, update or delete products in bulk
*Zernio::ProductCatalogsApi* | [**create_ad_catalog**](docs/ProductCatalogsApi.md#create_ad_catalog) | **POST** /v1/ads/catalogs | Create a Meta product catalog
*Zernio::ProductCatalogsApi* | [**create_ad_catalog_feed**](docs/ProductCatalogsApi.md#create_ad_catalog_feed) | **POST** /v1/ads/catalogs/{catalogId}/feeds | Create a product feed
*Zernio::ProductCatalogsApi* | [**create_ad_catalog_feed_upload**](docs/ProductCatalogsApi.md#create_ad_catalog_feed_upload) | **POST** /v1/ads/catalogs/{catalogId}/feeds/{feedId}/uploads | Fetch a feed file now
*Zernio::ProductCatalogsApi* | [**create_ad_catalog_product**](docs/ProductCatalogsApi.md#create_ad_catalog_product) | **POST** /v1/ads/catalogs/{catalogId}/products | Add a product to a catalog
*Zernio::ProductCatalogsApi* | [**create_ad_catalog_product_set**](docs/ProductCatalogsApi.md#create_ad_catalog_product_set) | **POST** /v1/ads/catalogs/{catalogId}/product-sets | Create a product set
*Zernio::ProductCatalogsApi* | [**delete_ad_catalog**](docs/ProductCatalogsApi.md#delete_ad_catalog) | **DELETE** /v1/ads/catalogs/{catalogId} | Delete a product catalog
*Zernio::ProductCatalogsApi* | [**delete_ad_catalog_product**](docs/ProductCatalogsApi.md#delete_ad_catalog_product) | **DELETE** /v1/ads/catalogs/{catalogId}/products/{productId} | Delete a product
*Zernio::ProductCatalogsApi* | [**delete_ad_catalog_product_set**](docs/ProductCatalogsApi.md#delete_ad_catalog_product_set) | **DELETE** /v1/ads/catalogs/{catalogId}/product-sets/{productSetId} | Delete a product set
*Zernio::ProductCatalogsApi* | [**get_ad_catalog**](docs/ProductCatalogsApi.md#get_ad_catalog) | **GET** /v1/ads/catalogs/{catalogId} | Get a product catalog
*Zernio::ProductCatalogsApi* | [**get_ad_catalog_batch**](docs/ProductCatalogsApi.md#get_ad_catalog_batch) | **GET** /v1/ads/catalogs/{catalogId}/batches/{handle} | Get a bulk request's status
*Zernio::ProductCatalogsApi* | [**get_ad_catalog_product**](docs/ProductCatalogsApi.md#get_ad_catalog_product) | **GET** /v1/ads/catalogs/{catalogId}/products/{productId} | Get a product
*Zernio::ProductCatalogsApi* | [**list_ad_catalog_feed_uploads**](docs/ProductCatalogsApi.md#list_ad_catalog_feed_uploads) | **GET** /v1/ads/catalogs/{catalogId}/feeds/{feedId}/uploads | List a feed's uploads
*Zernio::ProductCatalogsApi* | [**list_ad_catalog_feeds**](docs/ProductCatalogsApi.md#list_ad_catalog_feeds) | **GET** /v1/ads/catalogs/{catalogId}/feeds | List a catalog's product feeds
*Zernio::ProductCatalogsApi* | [**list_ad_catalog_product_sets**](docs/ProductCatalogsApi.md#list_ad_catalog_product_sets) | **GET** /v1/ads/catalogs/{catalogId}/product-sets | List a catalog's product sets
*Zernio::ProductCatalogsApi* | [**list_ad_catalog_products**](docs/ProductCatalogsApi.md#list_ad_catalog_products) | **GET** /v1/ads/catalogs/{catalogId}/products | List a catalog's products
*Zernio::ProductCatalogsApi* | [**list_ad_catalogs**](docs/ProductCatalogsApi.md#list_ad_catalogs) | **GET** /v1/ads/catalogs | List Meta product catalogs
*Zernio::ProductCatalogsApi* | [**update_ad_catalog_product**](docs/ProductCatalogsApi.md#update_ad_catalog_product) | **PUT** /v1/ads/catalogs/{catalogId}/products/{productId} | Update a product
*Zernio::ProductCatalogsApi* | [**update_ad_catalog_product_set**](docs/ProductCatalogsApi.md#update_ad_catalog_product_set) | **PUT** /v1/ads/catalogs/{catalogId}/product-sets/{productSetId} | Update a product set
*Zernio::ProductsApi* | [**get_product**](docs/ProductsApi.md#get_product) | **GET** /v1/accounts/{accountId}/products/{productId} | Get a product
*Zernio::ProductsApi* | [**list_products**](docs/ProductsApi.md#list_products) | **GET** /v1/accounts/{accountId}/products | List products
*Zernio::ProductsApi* | [**update_product**](docs/ProductsApi.md#update_product) | **PATCH** /v1/accounts/{accountId}/products/{productId} | Update a product
*Zernio::ProfilesApi* | [**create_profile**](docs/ProfilesApi.md#create_profile) | **POST** /v1/profiles | Create profile
*Zernio::ProfilesApi* | [**delete_profile**](docs/ProfilesApi.md#delete_profile) | **DELETE** /v1/profiles/{profileId} | Delete profile
*Zernio::ProfilesApi* | [**get_profile**](docs/ProfilesApi.md#get_profile) | **GET** /v1/profiles/{profileId} | Get profile
*Zernio::ProfilesApi* | [**get_profile_limits**](docs/ProfilesApi.md#get_profile_limits) | **GET** /v1/profiles/{profileId}/limits | Get profile call limits
*Zernio::ProfilesApi* | [**list_profiles**](docs/ProfilesApi.md#list_profiles) | **GET** /v1/profiles | List profiles
*Zernio::ProfilesApi* | [**update_profile**](docs/ProfilesApi.md#update_profile) | **PUT** /v1/profiles/{profileId} | Update profile
*Zernio::QueueApi* | [**create_queue_slot**](docs/QueueApi.md#create_queue_slot) | **POST** /v1/queue/slots | Create schedule
*Zernio::QueueApi* | [**delete_queue_slot**](docs/QueueApi.md#delete_queue_slot) | **DELETE** /v1/queue/slots | Delete schedule
*Zernio::QueueApi* | [**get_next_queue_slot**](docs/QueueApi.md#get_next_queue_slot) | **GET** /v1/queue/next-slot | Get next available slot
*Zernio::QueueApi* | [**list_queue_slots**](docs/QueueApi.md#list_queue_slots) | **GET** /v1/queue/slots | List schedules
*Zernio::QueueApi* | [**preview_queue**](docs/QueueApi.md#preview_queue) | **GET** /v1/queue/preview | Preview upcoming slots
*Zernio::QueueApi* | [**update_queue_slot**](docs/QueueApi.md#update_queue_slot) | **PUT** /v1/queue/slots | Update schedule
*Zernio::RCSApi* | [**add_rcs_test_device**](docs/RCSApi.md#add_rcs_test_device) | **POST** /v1/rcs/agents/{agentId}/test-devices | Invite an RCS test phone
*Zernio::RCSApi* | [**create_rcs_agent**](docs/RCSApi.md#create_rcs_agent) | **POST** /v1/rcs/agents | Request an RCS agent
*Zernio::RCSApi* | [**deactivate_rcs_agent**](docs/RCSApi.md#deactivate_rcs_agent) | **DELETE** /v1/rcs/agents/{agentId} | Deactivate an RCS agent
*Zernio::RCSApi* | [**get_rcs_agent**](docs/RCSApi.md#get_rcs_agent) | **GET** /v1/rcs/agents/{agentId} | Get an RCS agent
*Zernio::RCSApi* | [**get_rcs_capabilities**](docs/RCSApi.md#get_rcs_capabilities) | **GET** /v1/rcs/capabilities | Check RCS capability
*Zernio::RCSApi* | [**list_rcs_agents**](docs/RCSApi.md#list_rcs_agents) | **GET** /v1/rcs/agents | List RCS agents
*Zernio::RCSApi* | [**list_rcs_brands**](docs/RCSApi.md#list_rcs_brands) | **GET** /v1/rcs/brands | List RCS brands
*Zernio::RCSApi* | [**list_rcs_test_devices**](docs/RCSApi.md#list_rcs_test_devices) | **GET** /v1/rcs/agents/{agentId}/test-devices | List RCS test phones
*Zernio::RCSApi* | [**remove_rcs_test_device**](docs/RCSApi.md#remove_rcs_test_device) | **DELETE** /v1/rcs/agents/{agentId}/test-devices/{testDeviceId} | Remove an RCS test phone
*Zernio::RCSApi* | [**request_rcs_agent_launch**](docs/RCSApi.md#request_rcs_agent_launch) | **POST** /v1/rcs/agents/{agentId}/launch-request | Send the launch filing
*Zernio::RCSApi* | [**send_rcs_message**](docs/RCSApi.md#send_rcs_message) | **POST** /v1/rcs/messages | Send an RCS message
*Zernio::RCSApi* | [**update_rcs_agent**](docs/RCSApi.md#update_rcs_agent) | **PATCH** /v1/rcs/agents/{agentId} | Update an RCS agent
*Zernio::RCSApi* | [**upload_rcs_asset**](docs/RCSApi.md#upload_rcs_asset) | **POST** /v1/rcs/assets | Upload an RCS logo or banner
*Zernio::ReachAndFrequencyApi* | [**cancel_rf_reservation**](docs/ReachAndFrequencyApi.md#cancel_rf_reservation) | **DELETE** /v1/ads/rf-predictions/{predictionId} | Cancel reach-frequency booking
*Zernio::ReachAndFrequencyApi* | [**create_rf_prediction**](docs/ReachAndFrequencyApi.md#create_rf_prediction) | **POST** /v1/ads/rf-predictions | Create reach-frequency prediction
*Zernio::ReachAndFrequencyApi* | [**get_rf_prediction**](docs/ReachAndFrequencyApi.md#get_rf_prediction) | **GET** /v1/ads/rf-predictions/{predictionId} | Get reach-frequency prediction
*Zernio::ReachAndFrequencyApi* | [**reserve_rf_prediction**](docs/ReachAndFrequencyApi.md#reserve_rf_prediction) | **POST** /v1/ads/rf-predictions/{predictionId}/reserve | Reserve reach-frequency inventory
*Zernio::RedditSearchApi* | [**get_reddit_feed**](docs/RedditSearchApi.md#get_reddit_feed) | **GET** /v1/reddit/feed | Get subreddit feed
*Zernio::RedditSearchApi* | [**get_reddit_post_comments**](docs/RedditSearchApi.md#get_reddit_post_comments) | **GET** /v1/reddit/comments/{postId} | Get the comments of a Reddit post
*Zernio::RedditSearchApi* | [**search_reddit**](docs/RedditSearchApi.md#search_reddit) | **GET** /v1/reddit/search | Search posts
*Zernio::ReviewsApi* | [**delete_inbox_review_reply**](docs/ReviewsApi.md#delete_inbox_review_reply) | **DELETE** /v1/inbox/reviews/{reviewId}/reply | Delete review reply
*Zernio::ReviewsApi* | [**list_inbox_reviews**](docs/ReviewsApi.md#list_inbox_reviews) | **GET** /v1/inbox/reviews | List reviews
*Zernio::ReviewsApi* | [**reply_to_inbox_review**](docs/ReviewsApi.md#reply_to_inbox_review) | **POST** /v1/inbox/reviews/{reviewId}/reply | Reply to review
*Zernio::SMSApi* | [**appeal_sms_registration**](docs/SMSApi.md#appeal_sms_registration) | **POST** /v1/sms/registrations/{id}/appeal | Appeal a rejected campaign
*Zernio::SMSApi* | [**create_sms_opt_out**](docs/SMSApi.md#create_sms_opt_out) | **POST** /v1/sms/opt-outs | Record an SMS opt-out
*Zernio::SMSApi* | [**create_sms_sender_id**](docs/SMSApi.md#create_sms_sender_id) | **POST** /v1/sms/sender-ids | Create an alphanumeric sender ID
*Zernio::SMSApi* | [**deactivate_sms_registration**](docs/SMSApi.md#deactivate_sms_registration) | **DELETE** /v1/sms/registrations/{id} | Deactivate a brand/campaign registration
*Zernio::SMSApi* | [**delete_sms_opt_out**](docs/SMSApi.md#delete_sms_opt_out) | **DELETE** /v1/sms/opt-outs | Remove an SMS opt-out
*Zernio::SMSApi* | [**delete_sms_sender_id**](docs/SMSApi.md#delete_sms_sender_id) | **DELETE** /v1/sms/sender-ids/{id} | Delete an alphanumeric sender ID
*Zernio::SMSApi* | [**disable_sms_on_number**](docs/SMSApi.md#disable_sms_on_number) | **DELETE** /v1/phone-numbers/{id}/sms | Disable SMS on a number
*Zernio::SMSApi* | [**enable_sms_on_number**](docs/SMSApi.md#enable_sms_on_number) | **POST** /v1/phone-numbers/{id}/sms | Enable SMS on a number
*Zernio::SMSApi* | [**get_sms_registration**](docs/SMSApi.md#get_sms_registration) | **GET** /v1/sms/registrations/{id} | Get a carrier registration
*Zernio::SMSApi* | [**list_sms_opt_outs**](docs/SMSApi.md#list_sms_opt_outs) | **GET** /v1/sms/opt-outs | List SMS opt-outs
*Zernio::SMSApi* | [**list_sms_registrations**](docs/SMSApi.md#list_sms_registrations) | **GET** /v1/sms/registrations | List carrier registrations
*Zernio::SMSApi* | [**list_sms_sender_ids**](docs/SMSApi.md#list_sms_sender_ids) | **GET** /v1/sms/sender-ids | List alphanumeric sender IDs
*Zernio::SMSApi* | [**lookup_sms_number**](docs/SMSApi.md#lookup_sms_number) | **GET** /v1/sms/lookup | Look up carrier + line type
*Zernio::SMSApi* | [**preflight_sms_registration**](docs/SMSApi.md#preflight_sms_registration) | **POST** /v1/sms/registrations/preflight | Pre-check a carrier registration
*Zernio::SMSApi* | [**request_sms_sender_id_limit_increase**](docs/SMSApi.md#request_sms_sender_id_limit_increase) | **POST** /v1/sms/sender-ids/limit-request | Request a higher sender ID daily limit
*Zernio::SMSApi* | [**resend_sms_registration_otp**](docs/SMSApi.md#resend_sms_registration_otp) | **POST** /v1/sms/registrations/{id}/resend-otp | Re-send the sole-prop OTP
*Zernio::SMSApi* | [**respond_to_sms_registration_review**](docs/SMSApi.md#respond_to_sms_registration_review) | **POST** /v1/sms/registrations/{id}/respond | Reply to a change request
*Zernio::SMSApi* | [**reuse_sms_registration_for_number**](docs/SMSApi.md#reuse_sms_registration_for_number) | **POST** /v1/phone-numbers/{id}/sms/reuse-registration | Add number to SMS registration
*Zernio::SMSApi* | [**send_sms**](docs/SMSApi.md#send_sms) | **POST** /v1/sms/messages | Send an SMS/MMS
*Zernio::SMSApi* | [**share_sms_registration**](docs/SMSApi.md#share_sms_registration) | **POST** /v1/sms/registrations/share | Create a registration share link
*Zernio::SMSApi* | [**start_sms_registration**](docs/SMSApi.md#start_sms_registration) | **POST** /v1/sms/registrations | Start a carrier registration
*Zernio::SMSApi* | [**upload_sms_opt_in_proof**](docs/SMSApi.md#upload_sms_opt_in_proof) | **POST** /v1/sms/registrations/{id}/opt-in-proof | Upload opt-in form proof for an appeal
*Zernio::SMSApi* | [**upload_sms_opt_in_proof_file**](docs/SMSApi.md#upload_sms_opt_in_proof_file) | **POST** /v1/sms/opt-in-proof | Upload opt-in form proof
*Zernio::SMSApi* | [**verify_sms_registration_otp**](docs/SMSApi.md#verify_sms_registration_otp) | **POST** /v1/sms/registrations/{id}/verify-otp | Submit the sole-prop OTP
*Zernio::SequencesApi* | [**activate_sequence**](docs/SequencesApi.md#activate_sequence) | **POST** /v1/sequences/{sequenceId}/activate | Activate sequence
*Zernio::SequencesApi* | [**create_sequence**](docs/SequencesApi.md#create_sequence) | **POST** /v1/sequences | Create sequence
*Zernio::SequencesApi* | [**delete_sequence**](docs/SequencesApi.md#delete_sequence) | **DELETE** /v1/sequences/{sequenceId} | Delete sequence
*Zernio::SequencesApi* | [**enroll_contacts**](docs/SequencesApi.md#enroll_contacts) | **POST** /v1/sequences/{sequenceId}/enroll | Enroll contacts in a sequence
*Zernio::SequencesApi* | [**get_sequence**](docs/SequencesApi.md#get_sequence) | **GET** /v1/sequences/{sequenceId} | Get sequence with steps
*Zernio::SequencesApi* | [**list_sequence_enrollments**](docs/SequencesApi.md#list_sequence_enrollments) | **GET** /v1/sequences/{sequenceId}/enrollments | List enrollments for a sequence
*Zernio::SequencesApi* | [**list_sequences**](docs/SequencesApi.md#list_sequences) | **GET** /v1/sequences | List sequences
*Zernio::SequencesApi* | [**pause_sequence**](docs/SequencesApi.md#pause_sequence) | **POST** /v1/sequences/{sequenceId}/pause | Pause sequence
*Zernio::SequencesApi* | [**unenroll_contact**](docs/SequencesApi.md#unenroll_contact) | **DELETE** /v1/sequences/{sequenceId}/enroll/{contactId} | Unenroll contact
*Zernio::SequencesApi* | [**update_sequence**](docs/SequencesApi.md#update_sequence) | **PATCH** /v1/sequences/{sequenceId} | Update sequence
*Zernio::SlackApi* | [**list_slack_members**](docs/SlackApi.md#list_slack_members) | **GET** /v1/accounts/{accountId}/slack-members | List Slack workspace members
*Zernio::SupportAssistantApi* | [**ask_support_question**](docs/SupportAssistantApi.md#ask_support_question) | **POST** /v1/support/runs | Ask a support question
*Zernio::SupportAssistantApi* | [**get_support_answer**](docs/SupportAssistantApi.md#get_support_answer) | **GET** /v1/support/runs/{runId} | Get a support answer
*Zernio::SupportAssistantApi* | [**list_support_answers**](docs/SupportAssistantApi.md#list_support_answers) | **GET** /v1/support/runs | List a thread's support answers
*Zernio::TrackingLinksApi* | [**create_tracking_link**](docs/TrackingLinksApi.md#create_tracking_link) | **POST** /v1/tracking-links | Create a tracking link
*Zernio::TrackingLinksApi* | [**delete_tracking_link**](docs/TrackingLinksApi.md#delete_tracking_link) | **DELETE** /v1/tracking-links/{linkId} | Delete a tracking link
*Zernio::TrackingLinksApi* | [**get_tracking_link**](docs/TrackingLinksApi.md#get_tracking_link) | **GET** /v1/tracking-links/{linkId} | Get a tracking link
*Zernio::TrackingLinksApi* | [**get_tracking_link_stats**](docs/TrackingLinksApi.md#get_tracking_link_stats) | **GET** /v1/tracking-links/{linkId}/stats | Get a tracking link's results
*Zernio::TrackingLinksApi* | [**list_tracking_links**](docs/TrackingLinksApi.md#list_tracking_links) | **GET** /v1/tracking-links | List tracking links
*Zernio::TrackingLinksApi* | [**rotate_tracking_link_postback_token**](docs/TrackingLinksApi.md#rotate_tracking_link_postback_token) | **POST** /v1/tracking-links/{linkId}/rotate-postback-token | Rotate a tracking link's postback URL
*Zernio::TrackingLinksApi* | [**update_tracking_link**](docs/TrackingLinksApi.md#update_tracking_link) | **PATCH** /v1/tracking-links/{linkId} | Update a tracking link
*Zernio::TrackingTagsApi* | [**add_tracking_tag_shared_account**](docs/TrackingTagsApi.md#add_tracking_tag_shared_account) | **POST** /v1/accounts/{accountId}/tracking-tags/{tagId}/shared-accounts | Share with an ad account
*Zernio::TrackingTagsApi* | [**assign_tracking_tag_user**](docs/TrackingTagsApi.md#assign_tracking_tag_user) | **POST** /v1/accounts/{accountId}/tracking-tags/{tagId}/users | Assign a user to a tag
*Zernio::TrackingTagsApi* | [**create_tracking_tag**](docs/TrackingTagsApi.md#create_tracking_tag) | **POST** /v1/accounts/{accountId}/tracking-tags | Create a tracking tag
*Zernio::TrackingTagsApi* | [**create_tracking_tag_event**](docs/TrackingTagsApi.md#create_tracking_tag_event) | **POST** /v1/accounts/{accountId}/tracking-tags/{tagId}/events | Create a conversion event
*Zernio::TrackingTagsApi* | [**delete_tracking_tag_event**](docs/TrackingTagsApi.md#delete_tracking_tag_event) | **DELETE** /v1/accounts/{accountId}/tracking-tags/{tagId}/events/{eventId} | Delete a conversion event
*Zernio::TrackingTagsApi* | [**get_ad_tracking_tags**](docs/TrackingTagsApi.md#get_ad_tracking_tags) | **GET** /v1/ads/{adId}/tracking-tags | Get ad tracking tags
*Zernio::TrackingTagsApi* | [**get_tracking_tag**](docs/TrackingTagsApi.md#get_tracking_tag) | **GET** /v1/accounts/{accountId}/tracking-tags/{tagId} | Get a tracking tag
*Zernio::TrackingTagsApi* | [**get_tracking_tag_diagnostics**](docs/TrackingTagsApi.md#get_tracking_tag_diagnostics) | **GET** /v1/accounts/{accountId}/tracking-tags/{tagId}/diagnostics | Get tag diagnostics
*Zernio::TrackingTagsApi* | [**get_tracking_tag_stats**](docs/TrackingTagsApi.md#get_tracking_tag_stats) | **GET** /v1/accounts/{accountId}/tracking-tags/{tagId}/stats | Get aggregated event stats
*Zernio::TrackingTagsApi* | [**get_tracking_tag_store_install**](docs/TrackingTagsApi.md#get_tracking_tag_store_install) | **GET** /v1/accounts/{accountId}/tracking-tags/{tagId}/install | Get store install status
*Zernio::TrackingTagsApi* | [**install_tracking_tag_on_store**](docs/TrackingTagsApi.md#install_tracking_tag_on_store) | **POST** /v1/accounts/{accountId}/tracking-tags/{tagId}/install | Install on a Shopify, WordPress, Wix or Webflow site
*Zernio::TrackingTagsApi* | [**list_tracking_tag_events**](docs/TrackingTagsApi.md#list_tracking_tag_events) | **GET** /v1/accounts/{accountId}/tracking-tags/{tagId}/events | List conversion events
*Zernio::TrackingTagsApi* | [**list_tracking_tag_partners**](docs/TrackingTagsApi.md#list_tracking_tag_partners) | **GET** /v1/accounts/{accountId}/tracking-tags/{tagId}/partners | List partner businesses of a tag
*Zernio::TrackingTagsApi* | [**list_tracking_tag_shared_accounts**](docs/TrackingTagsApi.md#list_tracking_tag_shared_accounts) | **GET** /v1/accounts/{accountId}/tracking-tags/{tagId}/shared-accounts | List accounts it is shared with
*Zernio::TrackingTagsApi* | [**list_tracking_tag_users**](docs/TrackingTagsApi.md#list_tracking_tag_users) | **GET** /v1/accounts/{accountId}/tracking-tags/{tagId}/users | List tag users
*Zernio::TrackingTagsApi* | [**list_tracking_tags**](docs/TrackingTagsApi.md#list_tracking_tags) | **GET** /v1/accounts/{accountId}/tracking-tags | List tracking tags
*Zernio::TrackingTagsApi* | [**remove_tracking_tag_from_store**](docs/TrackingTagsApi.md#remove_tracking_tag_from_store) | **DELETE** /v1/accounts/{accountId}/tracking-tags/{tagId}/install | Remove from a Shopify, WordPress, Wix or Webflow site
*Zernio::TrackingTagsApi* | [**remove_tracking_tag_shared_account**](docs/TrackingTagsApi.md#remove_tracking_tag_shared_account) | **DELETE** /v1/accounts/{accountId}/tracking-tags/{tagId}/shared-accounts | Stop sharing with an account
*Zernio::TrackingTagsApi* | [**remove_tracking_tag_user**](docs/TrackingTagsApi.md#remove_tracking_tag_user) | **DELETE** /v1/accounts/{accountId}/tracking-tags/{tagId}/users/{userId} | Remove a user from a tag
*Zernio::TrackingTagsApi* | [**update_ad_tracking_tags**](docs/TrackingTagsApi.md#update_ad_tracking_tags) | **PATCH** /v1/ads/{adId}/tracking-tags | Set ad tracking tags
*Zernio::TrackingTagsApi* | [**update_tracking_tag**](docs/TrackingTagsApi.md#update_tracking_tag) | **PATCH** /v1/accounts/{accountId}/tracking-tags/{tagId} | Update a tracking tag
*Zernio::TrackingTagsApi* | [**update_tracking_tag_event**](docs/TrackingTagsApi.md#update_tracking_tag_event) | **PATCH** /v1/accounts/{accountId}/tracking-tags/{tagId}/events/{eventId} | Update a conversion event
*Zernio::TreasuryApi* | [**cancel_payout_batch**](docs/TreasuryApi.md#cancel_payout_batch) | **POST** /v1/payout-batches/{batchId}/cancel | Cancel an unpaid payout batch
*Zernio::TreasuryApi* | [**cancel_topup**](docs/TreasuryApi.md#cancel_topup) | **POST** /v1/balance/top-ups/{topupId}/cancel | Cancel a top-up
*Zernio::TreasuryApi* | [**confirm_payout_batch**](docs/TreasuryApi.md#confirm_payout_batch) | **POST** /v1/payout-batches/{batchId}/confirm | Confirm a payout batch payment
*Zernio::TreasuryApi* | [**confirm_topup**](docs/TreasuryApi.md#confirm_topup) | **POST** /v1/balance/top-ups/{topupId}/confirm | Confirm a top-up
*Zernio::TreasuryApi* | [**create_hosted_topup**](docs/TreasuryApi.md#create_hosted_topup) | **POST** /v1/balance/top-ups/hosted | Add funds on a hosted payment page
*Zernio::TreasuryApi* | [**create_payee_onboarding_link**](docs/TreasuryApi.md#create_payee_onboarding_link) | **POST** /v1/payees/{payeeId}/onboarding-link | Create a payee onboarding link
*Zernio::TreasuryApi* | [**create_payment_method_setup_link**](docs/TreasuryApi.md#create_payment_method_setup_link) | **POST** /v1/billing/payment-methods/setup-link | Get a link to add a card
*Zernio::TreasuryApi* | [**create_topup**](docs/TreasuryApi.md#create_topup) | **POST** /v1/balance/top-ups | Add funds
*Zernio::TreasuryApi* | [**create_transfer**](docs/TreasuryApi.md#create_transfer) | **POST** /v1/transfers | Create a transfer (removed)
*Zernio::TreasuryApi* | [**get_auto_recharge**](docs/TreasuryApi.md#get_auto_recharge) | **GET** /v1/balance/auto-recharge | Get auto top-up settings
*Zernio::TreasuryApi* | [**get_balance**](docs/TreasuryApi.md#get_balance) | **GET** /v1/balance | Get balance
*Zernio::TreasuryApi* | [**get_payment_method_setup_link**](docs/TreasuryApi.md#get_payment_method_setup_link) | **GET** /v1/billing/payment-methods/setup-link/{sessionId} | Get where a card link stands
*Zernio::TreasuryApi* | [**get_payout_batch**](docs/TreasuryApi.md#get_payout_batch) | **GET** /v1/payout-batches/{batchId} | Get a payout batch
*Zernio::TreasuryApi* | [**get_topup_invoice**](docs/TreasuryApi.md#get_topup_invoice) | **GET** /v1/balance/top-ups/{topupId}/invoice | Get a top-up invoice
*Zernio::TreasuryApi* | [**get_topup_receipt**](docs/TreasuryApi.md#get_topup_receipt) | **GET** /v1/balance/top-ups/{topupId}/receipt | Get a top-up receipt
*Zernio::TreasuryApi* | [**get_topup_statement**](docs/TreasuryApi.md#get_topup_statement) | **GET** /v1/balance/top-ups/{topupId}/statement | Get a top-up invoice (alias)
*Zernio::TreasuryApi* | [**get_transfer**](docs/TreasuryApi.md#get_transfer) | **GET** /v1/transfers/{transferId} | Get a transfer
*Zernio::TreasuryApi* | [**list_payees**](docs/TreasuryApi.md#list_payees) | **GET** /v1/payees | List payees
*Zernio::TreasuryApi* | [**list_payment_methods**](docs/TreasuryApi.md#list_payment_methods) | **GET** /v1/billing/payment-methods | List saved cards
*Zernio::TreasuryApi* | [**list_topups**](docs/TreasuryApi.md#list_topups) | **GET** /v1/balance/top-ups | List top-ups
*Zernio::TreasuryApi* | [**list_transfers**](docs/TreasuryApi.md#list_transfers) | **GET** /v1/transfers | List transfers
*Zernio::TreasuryApi* | [**preview_topup**](docs/TreasuryApi.md#preview_topup) | **POST** /v1/balance/top-ups/preview | Preview a top-up's tax
*Zernio::TreasuryApi* | [**update_auto_recharge**](docs/TreasuryApi.md#update_auto_recharge) | **PATCH** /v1/balance/auto-recharge | Update auto top-up settings
*Zernio::TwitterEngagementApi* | [**bookmark_post**](docs/TwitterEngagementApi.md#bookmark_post) | **POST** /v1/twitter/bookmark | Bookmark a tweet
*Zernio::TwitterEngagementApi* | [**follow_user**](docs/TwitterEngagementApi.md#follow_user) | **POST** /v1/twitter/follow | Follow a user
*Zernio::TwitterEngagementApi* | [**get_tweet**](docs/TwitterEngagementApi.md#get_tweet) | **GET** /v1/twitter/tweet | Look up a tweet
*Zernio::TwitterEngagementApi* | [**remove_bookmark**](docs/TwitterEngagementApi.md#remove_bookmark) | **DELETE** /v1/twitter/bookmark | Remove bookmark
*Zernio::TwitterEngagementApi* | [**retweet_post**](docs/TwitterEngagementApi.md#retweet_post) | **POST** /v1/twitter/retweet | Retweet a post
*Zernio::TwitterEngagementApi* | [**search_tweets**](docs/TwitterEngagementApi.md#search_tweets) | **GET** /v1/twitter/search | Search recent tweets
*Zernio::TwitterEngagementApi* | [**undo_retweet**](docs/TwitterEngagementApi.md#undo_retweet) | **DELETE** /v1/twitter/retweet | Undo retweet
*Zernio::TwitterEngagementApi* | [**unfollow_user**](docs/TwitterEngagementApi.md#unfollow_user) | **DELETE** /v1/twitter/follow | Unfollow a user
*Zernio::UsageApi* | [**get_ads_addon_access**](docs/UsageApi.md#get_ads_addon_access) | **GET** /v1/user/ads-access | Check ads access
*Zernio::UsageApi* | [**get_analytics_addon_access**](docs/UsageApi.md#get_analytics_addon_access) | **GET** /v1/user/analytics-access | Check Analytics add-on access
*Zernio::UsageApi* | [**get_billing**](docs/UsageApi.md#get_billing) | **GET** /v1/billing | Account billing snapshot (plan, cycle, balance, caps, status)
*Zernio::UsageApi* | [**get_billing_details**](docs/UsageApi.md#get_billing_details) | **GET** /v1/billing/details | Get billing details
*Zernio::UsageApi* | [**get_calls_usage**](docs/UsageApi.md#get_calls_usage) | **GET** /v1/usage/calls | Calling usage and cost
*Zernio::UsageApi* | [**get_inbox_addon_access**](docs/UsageApi.md#get_inbox_addon_access) | **GET** /v1/user/inbox-access | Check Inbox add-on access
*Zernio::UsageApi* | [**get_sms_usage**](docs/UsageApi.md#get_sms_usage) | **GET** /v1/usage/sms | SMS usage (volumes)
*Zernio::UsageApi* | [**get_usage**](docs/UsageApi.md#get_usage) | **GET** /v1/usage | Usage snapshot (default) or billed-spend metering (with params)
*Zernio::UsageApi* | [**get_usage_stats**](docs/UsageApi.md#get_usage_stats) | **GET** /v1/usage-stats | Get plan and usage snapshot (plan, limits, payment status)
*Zernio::UsageApi* | [**get_x_api_pricing**](docs/UsageApi.md#get_x_api_pricing) | **GET** /v1/billing/x-pricing | Get X API pricing table
*Zernio::UsageApi* | [**update_auto_upgrade**](docs/UsageApi.md#update_auto_upgrade) | **PATCH** /v1/user/auto-upgrade | Turn plan auto-upgrade on or off
*Zernio::UsageApi* | [**update_billing_details**](docs/UsageApi.md#update_billing_details) | **PATCH** /v1/billing/details | Update billing details
*Zernio::UsersApi* | [**get_current_user**](docs/UsersApi.md#get_current_user) | **GET** /v1/users/me | Get the current user
*Zernio::UsersApi* | [**get_user**](docs/UsersApi.md#get_user) | **GET** /v1/users/{userId} | Get user
*Zernio::UsersApi* | [**list_users**](docs/UsersApi.md#list_users) | **GET** /v1/users | List users
*Zernio::UsersApi* | [**remove_user**](docs/UsersApi.md#remove_user) | **DELETE** /v1/users/{userId} | Remove member
*Zernio::ValidateApi* | [**validate_media**](docs/ValidateApi.md#validate_media) | **POST** /v1/tools/validate/media | Validate media URL
*Zernio::ValidateApi* | [**validate_post**](docs/ValidateApi.md#validate_post) | **POST** /v1/tools/validate/post | Validate post content
*Zernio::ValidateApi* | [**validate_post_length**](docs/ValidateApi.md#validate_post_length) | **POST** /v1/tools/validate/post-length | Validate character count
*Zernio::ValidateApi* | [**validate_subreddit**](docs/ValidateApi.md#validate_subreddit) | **GET** /v1/tools/validate/subreddit | Check subreddit existence
*Zernio::VerifyApi* | [**check_verification**](docs/VerifyApi.md#check_verification) | **POST** /v1/verify/verifications/{verificationId}/check | Check a verification code
*Zernio::VerifyApi* | [**create_verification**](docs/VerifyApi.md#create_verification) | **POST** /v1/verify/verifications | Send a verification code
*Zernio::VerifyApi* | [**get_verification**](docs/VerifyApi.md#get_verification) | **GET** /v1/verify/verifications/{verificationId} | Get a verification
*Zernio::VoiceApi* | [**attach_number_to_sip_trunk**](docs/VoiceApi.md#attach_number_to_sip_trunk) | **POST** /v1/phone-numbers/{id}/sip-trunk | Attach a number to a SIP trunk
*Zernio::VoiceApi* | [**create_sip_trunk**](docs/VoiceApi.md#create_sip_trunk) | **POST** /v1/phone-numbers/sip-trunks | Create a SIP trunk
*Zernio::VoiceApi* | [**create_voice_call**](docs/VoiceApi.md#create_voice_call) | **POST** /v1/voice/calls | Place an outbound phone call
*Zernio::VoiceApi* | [**create_voice_web_inbound_session**](docs/VoiceApi.md#create_voice_web_inbound_session) | **POST** /v1/voice/calls/web/inbound | Register a browser to receive calls
*Zernio::VoiceApi* | [**create_voice_web_session**](docs/VoiceApi.md#create_voice_web_session) | **POST** /v1/voice/calls/web | Mint a browser softphone session
*Zernio::VoiceApi* | [**delete_sip_trunk**](docs/VoiceApi.md#delete_sip_trunk) | **DELETE** /v1/phone-numbers/sip-trunks/{id} | Delete a SIP trunk
*Zernio::VoiceApi* | [**detach_number_from_sip_trunk**](docs/VoiceApi.md#detach_number_from_sip_trunk) | **DELETE** /v1/phone-numbers/{id}/sip-trunk | Detach a number from its SIP trunk
*Zernio::VoiceApi* | [**dial_voice_web_call**](docs/VoiceApi.md#dial_voice_web_call) | **POST** /v1/voice/calls/web/dial | Dial from the browser softphone
*Zernio::VoiceApi* | [**disable_voice_on_number**](docs/VoiceApi.md#disable_voice_on_number) | **DELETE** /v1/phone-numbers/{id}/voice | Disable phone calling on a number
*Zernio::VoiceApi* | [**enable_voice_on_number**](docs/VoiceApi.md#enable_voice_on_number) | **POST** /v1/phone-numbers/{id}/voice | Enable phone calling on a number
*Zernio::VoiceApi* | [**end_voice_call**](docs/VoiceApi.md#end_voice_call) | **POST** /v1/voice/calls/{id}/end | Hang up a live call
*Zernio::VoiceApi* | [**get_sip_trunk**](docs/VoiceApi.md#get_sip_trunk) | **GET** /v1/phone-numbers/sip-trunks/{id} | Get a SIP trunk
*Zernio::VoiceApi* | [**get_voice_call**](docs/VoiceApi.md#get_voice_call) | **GET** /v1/voice/calls/{id} | Get a phone call
*Zernio::VoiceApi* | [**get_voice_call_estimate**](docs/VoiceApi.md#get_voice_call_estimate) | **GET** /v1/voice/calls/estimate | Estimate call cost
*Zernio::VoiceApi* | [**get_voice_call_recording**](docs/VoiceApi.md#get_voice_call_recording) | **GET** /v1/voice/calls/{id}/recording | Get a call recording
*Zernio::VoiceApi* | [**list_sip_trunks**](docs/VoiceApi.md#list_sip_trunks) | **GET** /v1/phone-numbers/sip-trunks | List SIP trunks
*Zernio::VoiceApi* | [**list_voice_calls**](docs/VoiceApi.md#list_voice_calls) | **GET** /v1/voice/calls | List phone calls
*Zernio::VoiceApi* | [**rotate_sip_trunk_credentials**](docs/VoiceApi.md#rotate_sip_trunk_credentials) | **POST** /v1/phone-numbers/sip-trunks/{id}/rotate-credentials | Rotate a SIP trunk's password
*Zernio::VoiceApi* | [**transfer_voice_call**](docs/VoiceApi.md#transfer_voice_call) | **POST** /v1/voice/calls/{id}/transfer | Blind-transfer a live call
*Zernio::WebhooksApi* | [**create_webhook_settings**](docs/WebhooksApi.md#create_webhook_settings) | **POST** /v1/webhooks/settings | Create webhook
*Zernio::WebhooksApi* | [**delete_webhook_settings**](docs/WebhooksApi.md#delete_webhook_settings) | **DELETE** /v1/webhooks/settings | Delete webhook
*Zernio::WebhooksApi* | [**get_webhook_delivery_stats**](docs/WebhooksApi.md#get_webhook_delivery_stats) | **GET** /v1/webhooks/logs/stats | Get delivery stats per webhook
*Zernio::WebhooksApi* | [**get_webhook_log_facets**](docs/WebhooksApi.md#get_webhook_log_facets) | **GET** /v1/webhooks/logs/facets | Count webhook deliveries by status and event
*Zernio::WebhooksApi* | [**get_webhook_log_histogram**](docs/WebhooksApi.md#get_webhook_log_histogram) | **GET** /v1/webhooks/logs/histogram | Count webhook deliveries over time
*Zernio::WebhooksApi* | [**get_webhook_logs**](docs/WebhooksApi.md#get_webhook_logs) | **GET** /v1/webhooks/logs | List webhook delivery logs
*Zernio::WebhooksApi* | [**get_webhook_settings**](docs/WebhooksApi.md#get_webhook_settings) | **GET** /v1/webhooks/settings | List webhooks
*Zernio::WebhooksApi* | [**redeliver_webhook_event**](docs/WebhooksApi.md#redeliver_webhook_event) | **POST** /v1/webhooks/logs/redeliver | Redeliver a webhook event
*Zernio::WebhooksApi* | [**test_webhook**](docs/WebhooksApi.md#test_webhook) | **POST** /v1/webhooks/test | Send test webhook
*Zernio::WebhooksApi* | [**update_webhook_settings**](docs/WebhooksApi.md#update_webhook_settings) | **PUT** /v1/webhooks/settings | Update webhook
*Zernio::WhatsAppApi* | [**add_whats_app_group_participants**](docs/WhatsAppApi.md#add_whats_app_group_participants) | **POST** /v1/whatsapp/wa-groups/{groupId}/participants | Add participants
*Zernio::WhatsAppApi* | [**approve_whats_app_group_join_requests**](docs/WhatsAppApi.md#approve_whats_app_group_join_requests) | **POST** /v1/whatsapp/wa-groups/{groupId}/join-requests | Approve join requests
*Zernio::WhatsAppApi* | [**block_whats_app_users**](docs/WhatsAppApi.md#block_whats_app_users) | **POST** /v1/whatsapp/block-users | Block users
*Zernio::WhatsAppApi* | [**create_whats_app_dataset**](docs/WhatsAppApi.md#create_whats_app_dataset) | **POST** /v1/whatsapp/dataset | Provision CTWA dataset
*Zernio::WhatsAppApi* | [**create_whats_app_group_chat**](docs/WhatsAppApi.md#create_whats_app_group_chat) | **POST** /v1/whatsapp/wa-groups | Create group
*Zernio::WhatsAppApi* | [**create_whats_app_group_invite_link**](docs/WhatsAppApi.md#create_whats_app_group_invite_link) | **POST** /v1/whatsapp/wa-groups/{groupId}/invite-link | Create invite link
*Zernio::WhatsAppApi* | [**create_whats_app_template**](docs/WhatsAppApi.md#create_whats_app_template) | **POST** /v1/whatsapp/templates | Create template
*Zernio::WhatsAppApi* | [**delete_whats_app_conversational_automation**](docs/WhatsAppApi.md#delete_whats_app_conversational_automation) | **DELETE** /v1/whatsapp/conversational-automation | Clear ice breakers and commands
*Zernio::WhatsAppApi* | [**delete_whats_app_group_chat**](docs/WhatsAppApi.md#delete_whats_app_group_chat) | **DELETE** /v1/whatsapp/wa-groups/{groupId} | Delete group
*Zernio::WhatsAppApi* | [**delete_whats_app_template**](docs/WhatsAppApi.md#delete_whats_app_template) | **DELETE** /v1/whatsapp/templates/{templateName} | Delete template
*Zernio::WhatsAppApi* | [**delete_whats_app_template_by_id**](docs/WhatsAppApi.md#delete_whats_app_template_by_id) | **DELETE** /v1/whatsapp/templates/id/{templateId} | Delete template by id
*Zernio::WhatsAppApi* | [**delete_whatsapp_business_username**](docs/WhatsAppApi.md#delete_whatsapp_business_username) | **DELETE** /v1/whatsapp/business-profile/username | Delete business username
*Zernio::WhatsAppApi* | [**get_whats_app_block_status**](docs/WhatsAppApi.md#get_whats_app_block_status) | **GET** /v1/whatsapp/block-users/status | Check if a user is blocked
*Zernio::WhatsAppApi* | [**get_whats_app_blocked_users**](docs/WhatsAppApi.md#get_whats_app_blocked_users) | **GET** /v1/whatsapp/block-users | List blocked users
*Zernio::WhatsAppApi* | [**get_whats_app_business_profile**](docs/WhatsAppApi.md#get_whats_app_business_profile) | **GET** /v1/whatsapp/business-profile | Get business profile
*Zernio::WhatsAppApi* | [**get_whats_app_commerce_settings**](docs/WhatsAppApi.md#get_whats_app_commerce_settings) | **GET** /v1/whatsapp/commerce-settings | Get a number's commerce settings
*Zernio::WhatsAppApi* | [**get_whats_app_conversational_automation**](docs/WhatsAppApi.md#get_whats_app_conversational_automation) | **GET** /v1/whatsapp/conversational-automation | Get ice breakers and commands
*Zernio::WhatsAppApi* | [**get_whats_app_dataset**](docs/WhatsAppApi.md#get_whats_app_dataset) | **GET** /v1/whatsapp/dataset | Get CTWA conversions dataset
*Zernio::WhatsAppApi* | [**get_whats_app_display_name**](docs/WhatsAppApi.md#get_whats_app_display_name) | **GET** /v1/whatsapp/business-profile/display-name | Get display name status
*Zernio::WhatsAppApi* | [**get_whats_app_group_chat**](docs/WhatsAppApi.md#get_whats_app_group_chat) | **GET** /v1/whatsapp/wa-groups/{groupId} | Get group info
*Zernio::WhatsAppApi* | [**get_whats_app_media**](docs/WhatsAppApi.md#get_whats_app_media) | **GET** /v1/whatsapp/media/{mediaId} | Download WhatsApp media
*Zernio::WhatsAppApi* | [**get_whats_app_template**](docs/WhatsAppApi.md#get_whats_app_template) | **GET** /v1/whatsapp/templates/{templateName} | Get template
*Zernio::WhatsAppApi* | [**get_whats_app_template_by_id**](docs/WhatsAppApi.md#get_whats_app_template_by_id) | **GET** /v1/whatsapp/templates/id/{templateId} | Get template by id
*Zernio::WhatsAppApi* | [**get_whats_app_templates**](docs/WhatsAppApi.md#get_whats_app_templates) | **GET** /v1/whatsapp/templates | List templates
*Zernio::WhatsAppApi* | [**get_whatsapp_business_username**](docs/WhatsAppApi.md#get_whatsapp_business_username) | **GET** /v1/whatsapp/business-profile/username | Get business username
*Zernio::WhatsAppApi* | [**get_whatsapp_business_username_suggestions**](docs/WhatsAppApi.md#get_whatsapp_business_username_suggestions) | **GET** /v1/whatsapp/business-profile/username/suggestions | Get username suggestions
*Zernio::WhatsAppApi* | [**link_whats_app_catalog**](docs/WhatsAppApi.md#link_whats_app_catalog) | **POST** /v1/whatsapp/catalogs | Link a catalog to a WhatsApp number
*Zernio::WhatsAppApi* | [**list_whats_app_account_events**](docs/WhatsAppApi.md#list_whats_app_account_events) | **GET** /v1/whatsapp/account-events | List account notifications
*Zernio::WhatsAppApi* | [**list_whats_app_catalogs**](docs/WhatsAppApi.md#list_whats_app_catalogs) | **GET** /v1/whatsapp/catalogs | List the catalogs linked to a WhatsApp number
*Zernio::WhatsAppApi* | [**list_whats_app_conversions**](docs/WhatsAppApi.md#list_whats_app_conversions) | **GET** /v1/whatsapp/conversions | List conversion events
*Zernio::WhatsAppApi* | [**list_whats_app_group_chats**](docs/WhatsAppApi.md#list_whats_app_group_chats) | **GET** /v1/whatsapp/wa-groups | List active groups
*Zernio::WhatsAppApi* | [**list_whats_app_group_join_requests**](docs/WhatsAppApi.md#list_whats_app_group_join_requests) | **GET** /v1/whatsapp/wa-groups/{groupId}/join-requests | List join requests
*Zernio::WhatsAppApi* | [**register_whats_app_number**](docs/WhatsAppApi.md#register_whats_app_number) | **POST** /v1/accounts/{accountId}/whatsapp/register | Register a connected WhatsApp number on the Cloud API
*Zernio::WhatsAppApi* | [**reject_whats_app_group_join_requests**](docs/WhatsAppApi.md#reject_whats_app_group_join_requests) | **DELETE** /v1/whatsapp/wa-groups/{groupId}/join-requests | Reject join requests
*Zernio::WhatsAppApi* | [**remove_whats_app_group_participants**](docs/WhatsAppApi.md#remove_whats_app_group_participants) | **DELETE** /v1/whatsapp/wa-groups/{groupId}/participants | Remove participants
*Zernio::WhatsAppApi* | [**request_whats_app_verification_code**](docs/WhatsAppApi.md#request_whats_app_verification_code) | **POST** /v1/accounts/{accountId}/whatsapp/request-code | Request a Meta re-verification code for a BYO WhatsApp number
*Zernio::WhatsAppApi* | [**send_whats_app_conversion**](docs/WhatsAppApi.md#send_whats_app_conversion) | **POST** /v1/whatsapp/conversions | Send WhatsApp conversion event
*Zernio::WhatsAppApi* | [**set_whats_app_conversational_automation**](docs/WhatsAppApi.md#set_whats_app_conversational_automation) | **POST** /v1/whatsapp/conversational-automation | Set ice breakers and commands
*Zernio::WhatsAppApi* | [**set_whatsapp_business_username**](docs/WhatsAppApi.md#set_whatsapp_business_username) | **POST** /v1/whatsapp/business-profile/username | Set business username
*Zernio::WhatsAppApi* | [**unblock_whats_app_users**](docs/WhatsAppApi.md#unblock_whats_app_users) | **DELETE** /v1/whatsapp/block-users | Unblock users
*Zernio::WhatsAppApi* | [**unlink_whats_app_catalog**](docs/WhatsAppApi.md#unlink_whats_app_catalog) | **DELETE** /v1/whatsapp/catalogs | Unlink a catalog from a WhatsApp number
*Zernio::WhatsAppApi* | [**update_whats_app_business_profile**](docs/WhatsAppApi.md#update_whats_app_business_profile) | **POST** /v1/whatsapp/business-profile | Update business profile
*Zernio::WhatsAppApi* | [**update_whats_app_commerce_settings**](docs/WhatsAppApi.md#update_whats_app_commerce_settings) | **PUT** /v1/whatsapp/commerce-settings | Update a number's commerce settings
*Zernio::WhatsAppApi* | [**update_whats_app_display_name**](docs/WhatsAppApi.md#update_whats_app_display_name) | **POST** /v1/whatsapp/business-profile/display-name | Request display name change
*Zernio::WhatsAppApi* | [**update_whats_app_group_chat**](docs/WhatsAppApi.md#update_whats_app_group_chat) | **POST** /v1/whatsapp/wa-groups/{groupId} | Update group settings
*Zernio::WhatsAppApi* | [**update_whats_app_template**](docs/WhatsAppApi.md#update_whats_app_template) | **PATCH** /v1/whatsapp/templates/{templateName} | Update template
*Zernio::WhatsAppApi* | [**update_whats_app_template_by_id**](docs/WhatsAppApi.md#update_whats_app_template_by_id) | **PATCH** /v1/whatsapp/templates/id/{templateId} | Update template by id
*Zernio::WhatsAppApi* | [**upload_whats_app_profile_photo**](docs/WhatsAppApi.md#upload_whats_app_profile_photo) | **POST** /v1/whatsapp/business-profile/photo | Upload profile picture
*Zernio::WhatsAppApi* | [**verify_whats_app_number**](docs/WhatsAppApi.md#verify_whats_app_number) | **POST** /v1/accounts/{accountId}/whatsapp/verify-code | Verify the Meta re-verification code for a BYO WhatsApp number
*Zernio::WhatsAppCallingApi* | [**disable_whats_app_calling**](docs/WhatsAppCallingApi.md#disable_whats_app_calling) | **DELETE** /v1/phone-numbers/{id}/whatsapp/calling | Disable calling on a number
*Zernio::WhatsAppCallingApi* | [**disable_whats_app_calling_legacy**](docs/WhatsAppCallingApi.md#disable_whats_app_calling_legacy) | **DELETE** /v1/whatsapp/phone-numbers/{id}/calling | Disable calling on a number
*Zernio::WhatsAppCallingApi* | [**enable_whats_app_calling**](docs/WhatsAppCallingApi.md#enable_whats_app_calling) | **POST** /v1/phone-numbers/{id}/whatsapp/calling | Enable calling on a number
*Zernio::WhatsAppCallingApi* | [**enable_whats_app_calling_legacy**](docs/WhatsAppCallingApi.md#enable_whats_app_calling_legacy) | **POST** /v1/whatsapp/phone-numbers/{id}/calling | Enable calling on a number
*Zernio::WhatsAppCallingApi* | [**get_whats_app_call**](docs/WhatsAppCallingApi.md#get_whats_app_call) | **GET** /v1/whatsapp/calls/{id} | Get a single call
*Zernio::WhatsAppCallingApi* | [**get_whats_app_call_estimate**](docs/WhatsAppCallingApi.md#get_whats_app_call_estimate) | **GET** /v1/whatsapp/calls/estimate | Estimate per-minute cost
*Zernio::WhatsAppCallingApi* | [**get_whats_app_call_permissions**](docs/WhatsAppCallingApi.md#get_whats_app_call_permissions) | **GET** /v1/whatsapp/call-permissions | Check call permission
*Zernio::WhatsAppCallingApi* | [**get_whats_app_call_recording**](docs/WhatsAppCallingApi.md#get_whats_app_call_recording) | **GET** /v1/whatsapp/calls/{id}/recording | Get a call recording
*Zernio::WhatsAppCallingApi* | [**get_whats_app_calling**](docs/WhatsAppCallingApi.md#get_whats_app_calling) | **GET** /v1/phone-numbers/{id}/whatsapp/calling | Get calling config for a number
*Zernio::WhatsAppCallingApi* | [**get_whats_app_calling_config**](docs/WhatsAppCallingApi.md#get_whats_app_calling_config) | **GET** /v1/whatsapp/calling | Get calling config for an account
*Zernio::WhatsAppCallingApi* | [**initiate_whats_app_call**](docs/WhatsAppCallingApi.md#initiate_whats_app_call) | **POST** /v1/whatsapp/calls | Initiate outbound call
*Zernio::WhatsAppCallingApi* | [**list_whats_app_calls**](docs/WhatsAppCallingApi.md#list_whats_app_calls) | **GET** /v1/whatsapp/calls | List call history for an account
*Zernio::WhatsAppCallingApi* | [**start_whats_app_caller_id_verification**](docs/WhatsAppCallingApi.md#start_whats_app_caller_id_verification) | **POST** /v1/phone-numbers/{id}/whatsapp/caller-id-verification | Start caller-ID verification for a customer-brought number
*Zernio::WhatsAppCallingApi* | [**update_whats_app_calling**](docs/WhatsAppCallingApi.md#update_whats_app_calling) | **PATCH** /v1/phone-numbers/{id}/whatsapp/calling | Update calling config
*Zernio::WhatsAppCallingApi* | [**update_whats_app_calling_legacy**](docs/WhatsAppCallingApi.md#update_whats_app_calling_legacy) | **PATCH** /v1/whatsapp/phone-numbers/{id}/calling | Update calling config
*Zernio::WhatsAppCallingApi* | [**verify_whats_app_caller_id**](docs/WhatsAppCallingApi.md#verify_whats_app_caller_id) | **POST** /v1/phone-numbers/{id}/whatsapp/caller-id-verification/verify | Confirm the caller-ID verification code
*Zernio::WhatsAppFlowsApi* | [**create_whats_app_flow**](docs/WhatsAppFlowsApi.md#create_whats_app_flow) | **POST** /v1/whatsapp/flows | Create flow
*Zernio::WhatsAppFlowsApi* | [**delete_whats_app_flow**](docs/WhatsAppFlowsApi.md#delete_whats_app_flow) | **DELETE** /v1/whatsapp/flows/{flowId} | Delete flow
*Zernio::WhatsAppFlowsApi* | [**deprecate_whats_app_flow**](docs/WhatsAppFlowsApi.md#deprecate_whats_app_flow) | **POST** /v1/whatsapp/flows/{flowId}/deprecate | Deprecate flow
*Zernio::WhatsAppFlowsApi* | [**get_whats_app_flow**](docs/WhatsAppFlowsApi.md#get_whats_app_flow) | **GET** /v1/whatsapp/flows/{flowId} | Get flow
*Zernio::WhatsAppFlowsApi* | [**get_whats_app_flow_json**](docs/WhatsAppFlowsApi.md#get_whats_app_flow_json) | **GET** /v1/whatsapp/flows/{flowId}/json | Get flow JSON asset
*Zernio::WhatsAppFlowsApi* | [**get_whats_app_flow_preview**](docs/WhatsAppFlowsApi.md#get_whats_app_flow_preview) | **GET** /v1/whatsapp/flows/{flowId}/preview | Get flow preview URL
*Zernio::WhatsAppFlowsApi* | [**get_whats_app_flows_encryption_key**](docs/WhatsAppFlowsApi.md#get_whats_app_flows_encryption_key) | **GET** /v1/whatsapp/flows/encryption-key | Get Flows encryption key status
*Zernio::WhatsAppFlowsApi* | [**list_whats_app_flow_responses**](docs/WhatsAppFlowsApi.md#list_whats_app_flow_responses) | **GET** /v1/whatsapp/flow-responses | List flow responses
*Zernio::WhatsAppFlowsApi* | [**list_whats_app_flow_versions**](docs/WhatsAppFlowsApi.md#list_whats_app_flow_versions) | **GET** /v1/whatsapp/flows/{flowId}/versions | List flow versions
*Zernio::WhatsAppFlowsApi* | [**list_whats_app_flows**](docs/WhatsAppFlowsApi.md#list_whats_app_flows) | **GET** /v1/whatsapp/flows | List flows
*Zernio::WhatsAppFlowsApi* | [**publish_whats_app_flow**](docs/WhatsAppFlowsApi.md#publish_whats_app_flow) | **POST** /v1/whatsapp/flows/{flowId}/publish | Publish flow
*Zernio::WhatsAppFlowsApi* | [**send_whats_app_flow_message**](docs/WhatsAppFlowsApi.md#send_whats_app_flow_message) | **POST** /v1/whatsapp/flows/send | Send flow message
*Zernio::WhatsAppFlowsApi* | [**set_whats_app_flows_encryption_key**](docs/WhatsAppFlowsApi.md#set_whats_app_flows_encryption_key) | **POST** /v1/whatsapp/flows/encryption-key | Register a Flows encryption key
*Zernio::WhatsAppFlowsApi* | [**update_whats_app_flow**](docs/WhatsAppFlowsApi.md#update_whats_app_flow) | **PATCH** /v1/whatsapp/flows/{flowId} | Update flow
*Zernio::WhatsAppFlowsApi* | [**upload_whats_app_flow_json**](docs/WhatsAppFlowsApi.md#upload_whats_app_flow_json) | **PUT** /v1/whatsapp/flows/{flowId}/json | Upload flow JSON
*Zernio::WhatsAppPhoneNumbersApi* | [**check_whats_app_number_availability**](docs/WhatsAppPhoneNumbersApi.md#check_whats_app_number_availability) | **GET** /v1/whatsapp/phone-numbers/availability | Check country availability
*Zernio::WhatsAppPhoneNumbersApi* | [**create_whats_app_number_kyc_link**](docs/WhatsAppPhoneNumbersApi.md#create_whats_app_number_kyc_link) | **POST** /v1/whatsapp/phone-numbers/kyc/share | Create a hosted KYC link
*Zernio::WhatsAppPhoneNumbersApi* | [**get_whats_app_number_info**](docs/WhatsAppPhoneNumbersApi.md#get_whats_app_number_info) | **GET** /v1/whatsapp/number-info | Get number status
*Zernio::WhatsAppPhoneNumbersApi* | [**get_whats_app_number_kyc_form**](docs/WhatsAppPhoneNumbersApi.md#get_whats_app_number_kyc_form) | **GET** /v1/whatsapp/phone-numbers/kyc | Get KYC form spec
*Zernio::WhatsAppPhoneNumbersApi* | [**get_whats_app_number_remediation**](docs/WhatsAppPhoneNumbersApi.md#get_whats_app_number_remediation) | **GET** /v1/whatsapp/phone-numbers/{id}/remediate | Get declined requirements
*Zernio::WhatsAppPhoneNumbersApi* | [**get_whats_app_phone_number**](docs/WhatsAppPhoneNumbersApi.md#get_whats_app_phone_number) | **GET** /v1/whatsapp/phone-numbers/{phoneNumberId} | Get phone number
*Zernio::WhatsAppPhoneNumbersApi* | [**get_whats_app_phone_numbers**](docs/WhatsAppPhoneNumbersApi.md#get_whats_app_phone_numbers) | **GET** /v1/whatsapp/phone-numbers | List phone numbers
*Zernio::WhatsAppPhoneNumbersApi* | [**get_whats_app_pricing_analytics**](docs/WhatsAppPhoneNumbersApi.md#get_whats_app_pricing_analytics) | **GET** /v1/whatsapp/pricing-analytics | Get pricing analytics
*Zernio::WhatsAppPhoneNumbersApi* | [**list_whats_app_number_countries**](docs/WhatsAppPhoneNumbersApi.md#list_whats_app_number_countries) | **GET** /v1/whatsapp/phone-numbers/countries | List offerable number countries
*Zernio::WhatsAppPhoneNumbersApi* | [**move_whats_app_number_to_profile**](docs/WhatsAppPhoneNumbersApi.md#move_whats_app_number_to_profile) | **PATCH** /v1/whatsapp/phone-numbers/{id}/profile | Move a number to another profile
*Zernio::WhatsAppPhoneNumbersApi* | [**purchase_whats_app_phone_number**](docs/WhatsAppPhoneNumbersApi.md#purchase_whats_app_phone_number) | **POST** /v1/whatsapp/phone-numbers/purchase | Purchase phone number
*Zernio::WhatsAppPhoneNumbersApi* | [**release_whats_app_phone_number**](docs/WhatsAppPhoneNumbersApi.md#release_whats_app_phone_number) | **DELETE** /v1/whatsapp/phone-numbers/{phoneNumberId} | Release phone number
*Zernio::WhatsAppPhoneNumbersApi* | [**remediate_whats_app_number**](docs/WhatsAppPhoneNumbersApi.md#remediate_whats_app_number) | **POST** /v1/whatsapp/phone-numbers/{id}/remediate | Resubmit a declined number
*Zernio::WhatsAppPhoneNumbersApi* | [**search_available_whats_app_numbers**](docs/WhatsAppPhoneNumbersApi.md#search_available_whats_app_numbers) | **GET** /v1/whatsapp/phone-numbers/available | Search available numbers
*Zernio::WhatsAppPhoneNumbersApi* | [**submit_whats_app_number_kyc**](docs/WhatsAppPhoneNumbersApi.md#submit_whats_app_number_kyc) | **POST** /v1/whatsapp/phone-numbers/kyc | Submit KYC
*Zernio::WhatsAppPhoneNumbersApi* | [**upload_whats_app_number_kyc_document**](docs/WhatsAppPhoneNumbersApi.md#upload_whats_app_number_kyc_document) | **POST** /v1/whatsapp/phone-numbers/kyc/upload-document | Upload a KYC document
*Zernio::WhatsAppPhoneNumbersApi* | [**validate_whats_app_number_kyc_address**](docs/WhatsAppPhoneNumbersApi.md#validate_whats_app_number_kyc_address) | **POST** /v1/whatsapp/phone-numbers/kyc/validate-address | Pre-validate KYC address
*Zernio::WhatsAppSandboxApi* | [**create_whats_app_sandbox_session**](docs/WhatsAppSandboxApi.md#create_whats_app_sandbox_session) | **POST** /v1/whatsapp/sandbox/sessions | Start a sandbox activation
*Zernio::WhatsAppSandboxApi* | [**delete_whats_app_sandbox_session**](docs/WhatsAppSandboxApi.md#delete_whats_app_sandbox_session) | **DELETE** /v1/whatsapp/sandbox/sessions/{sessionId} | Revoke a sandbox session
*Zernio::WhatsAppSandboxApi* | [**list_whats_app_sandbox_sessions**](docs/WhatsAppSandboxApi.md#list_whats_app_sandbox_sessions) | **GET** /v1/whatsapp/sandbox/sessions | List your sandbox sessions
*Zernio::WhatsAppTemplatesApi* | [**get_whats_app_library_template**](docs/WhatsAppTemplatesApi.md#get_whats_app_library_template) | **GET** /v1/whatsapp/template-library | Look up a library template
*Zernio::WorkflowsApi* | [**activate_workflow**](docs/WorkflowsApi.md#activate_workflow) | **POST** /v1/workflows/{workflowId}/activate | Activate workflow
*Zernio::WorkflowsApi* | [**create_workflow**](docs/WorkflowsApi.md#create_workflow) | **POST** /v1/workflows | Create workflow
*Zernio::WorkflowsApi* | [**delete_workflow**](docs/WorkflowsApi.md#delete_workflow) | **DELETE** /v1/workflows/{workflowId} | Delete workflow
*Zernio::WorkflowsApi* | [**duplicate_workflow**](docs/WorkflowsApi.md#duplicate_workflow) | **POST** /v1/workflows/{workflowId}/duplicate | Duplicate a workflow
*Zernio::WorkflowsApi* | [**get_workflow**](docs/WorkflowsApi.md#get_workflow) | **GET** /v1/workflows/{workflowId} | Get workflow with graph
*Zernio::WorkflowsApi* | [**get_workflow_version**](docs/WorkflowsApi.md#get_workflow_version) | **GET** /v1/workflows/{workflowId}/versions/{version} | Get a specific workflow version
*Zernio::WorkflowsApi* | [**list_workflow_execution_events**](docs/WorkflowsApi.md#list_workflow_execution_events) | **GET** /v1/workflows/{workflowId}/executions/{executionId}/events | Get an execution's timeline
*Zernio::WorkflowsApi* | [**list_workflow_executions**](docs/WorkflowsApi.md#list_workflow_executions) | **GET** /v1/workflows/{workflowId}/executions | List workflow runs
*Zernio::WorkflowsApi* | [**list_workflow_versions**](docs/WorkflowsApi.md#list_workflow_versions) | **GET** /v1/workflows/{workflowId}/versions | List a workflow's version history
*Zernio::WorkflowsApi* | [**list_workflows**](docs/WorkflowsApi.md#list_workflows) | **GET** /v1/workflows | List workflows
*Zernio::WorkflowsApi* | [**pause_workflow**](docs/WorkflowsApi.md#pause_workflow) | **POST** /v1/workflows/{workflowId}/pause | Pause workflow
*Zernio::WorkflowsApi* | [**restore_workflow_version**](docs/WorkflowsApi.md#restore_workflow_version) | **POST** /v1/workflows/{workflowId}/versions/{version}/restore | Restore a workflow version
*Zernio::WorkflowsApi* | [**take_over_workflow**](docs/WorkflowsApi.md#take_over_workflow) | **POST** /v1/workflows/{workflowId}/take-over | Take over a workflow
*Zernio::WorkflowsApi* | [**trigger_api_call_workflow**](docs/WorkflowsApi.md#trigger_api_call_workflow) | **POST** /v1/workflows/{workflowId}/trigger | Start an API-triggered workflow
*Zernio::WorkflowsApi* | [**trigger_workflow**](docs/WorkflowsApi.md#trigger_workflow) | **POST** /v1/workflows/{workflowId}/executions | Manually start a workflow run
*Zernio::WorkflowsApi* | [**update_workflow**](docs/WorkflowsApi.md#update_workflow) | **PATCH** /v1/workflows/{workflowId} | Update workflow
*Zernio::WorkspacesApi* | [**create_workspace**](docs/WorkspacesApi.md#create_workspace) | **POST** /v1/workspaces | Create workspace
*Zernio::WorkspacesApi* | [**create_workspace_api_key**](docs/WorkspacesApi.md#create_workspace_api_key) | **POST** /v1/workspaces/{workspaceId}/api-keys | Create workspace key
*Zernio::WorkspacesApi* | [**delete_workspace**](docs/WorkspacesApi.md#delete_workspace) | **DELETE** /v1/workspaces/{workspaceId} | Delete workspace
*Zernio::WorkspacesApi* | [**get_workspace**](docs/WorkspacesApi.md#get_workspace) | **GET** /v1/workspaces/{workspaceId} | Get workspace
*Zernio::WorkspacesApi* | [**list_workspaces**](docs/WorkspacesApi.md#list_workspaces) | **GET** /v1/workspaces | List workspaces
*Zernio::WorkspacesApi* | [**update_workspace**](docs/WorkspacesApi.md#update_workspace) | **PATCH** /v1/workspaces/{workspaceId} | Rename workspace


## Documentation for Models

 - [Zernio::AcceptConversationRequest200Response](docs/AcceptConversationRequest200Response.md)
 - [Zernio::AcceptConversationRequest200ResponseData](docs/AcceptConversationRequest200ResponseData.md)
 - [Zernio::AcceptConversationRequestRequest](docs/AcceptConversationRequestRequest.md)
 - [Zernio::AccountCursorPagination](docs/AccountCursorPagination.md)
 - [Zernio::AccountMetricRow](docs/AccountMetricRow.md)
 - [Zernio::AccountMetricsResponse](docs/AccountMetricsResponse.md)
 - [Zernio::AccountMetricsResponseMeta](docs/AccountMetricsResponseMeta.md)
 - [Zernio::AccountWithFollowerStats](docs/AccountWithFollowerStats.md)
 - [Zernio::AccountWithFollowerStatsAllOfAccountStats](docs/AccountWithFollowerStatsAllOfAccountStats.md)
 - [Zernio::AccountsListResponse](docs/AccountsListResponse.md)
 - [Zernio::AccountsListResponsePagination](docs/AccountsListResponsePagination.md)
 - [Zernio::AccountsListResponseStatusCounts](docs/AccountsListResponseStatusCounts.md)
 - [Zernio::ActivateSequence200Response](docs/ActivateSequence200Response.md)
 - [Zernio::ActivateWorkflow200Response](docs/ActivateWorkflow200Response.md)
 - [Zernio::ActivateWorkflow200ResponseWorkflow](docs/ActivateWorkflow200ResponseWorkflow.md)
 - [Zernio::Ad](docs/Ad.md)
 - [Zernio::AdAccountMetricsResponse](docs/AdAccountMetricsResponse.md)
 - [Zernio::AdAccountMetricsResponseMeta](docs/AdAccountMetricsResponseMeta.md)
 - [Zernio::AdActivationStatus](docs/AdActivationStatus.md)
 - [Zernio::AdAnalyticsResponse](docs/AdAnalyticsResponse.md)
 - [Zernio::AdAnalyticsResponseAd](docs/AdAnalyticsResponseAd.md)
 - [Zernio::AdAnalyticsResponseAnalytics](docs/AdAnalyticsResponseAnalytics.md)
 - [Zernio::AdAppliedDefaults](docs/AdAppliedDefaults.md)
 - [Zernio::AdBudget](docs/AdBudget.md)
 - [Zernio::AdCampaign](docs/AdCampaign.md)
 - [Zernio::AdCampaignBudget](docs/AdCampaignBudget.md)
 - [Zernio::AdCampaignOptimizationGoal](docs/AdCampaignOptimizationGoal.md)
 - [Zernio::AdDailyMetrics](docs/AdDailyMetrics.md)
 - [Zernio::AdEngagementCounts](docs/AdEngagementCounts.md)
 - [Zernio::AdFields](docs/AdFields.md)
 - [Zernio::AdFieldsAdSetBudget](docs/AdFieldsAdSetBudget.md)
 - [Zernio::AdFieldsAdSetLearning](docs/AdFieldsAdSetLearning.md)
 - [Zernio::AdFieldsBudget](docs/AdFieldsBudget.md)
 - [Zernio::AdFieldsCampaignBudget](docs/AdFieldsCampaignBudget.md)
 - [Zernio::AdFieldsCreative](docs/AdFieldsCreative.md)
 - [Zernio::AdFieldsCreativeAssetFeed](docs/AdFieldsCreativeAssetFeed.md)
 - [Zernio::AdFieldsCreativeAssetFeedImagesInner](docs/AdFieldsCreativeAssetFeedImagesInner.md)
 - [Zernio::AdFieldsCreativeAssetFeedVideosInner](docs/AdFieldsCreativeAssetFeedVideosInner.md)
 - [Zernio::AdFieldsCreativeAssets](docs/AdFieldsCreativeAssets.md)
 - [Zernio::AdFieldsCreativeAssetsMarketingImagesInner](docs/AdFieldsCreativeAssetsMarketingImagesInner.md)
 - [Zernio::AdFieldsCreativeAssetsSquareMarketingImagesInner](docs/AdFieldsCreativeAssetsSquareMarketingImagesInner.md)
 - [Zernio::AdFieldsCreativeCarouselCardsInner](docs/AdFieldsCreativeCarouselCardsInner.md)
 - [Zernio::AdFieldsCreativeCatalog](docs/AdFieldsCreativeCatalog.md)
 - [Zernio::AdFieldsCreativeCatalogFormatTransformationSpecInner](docs/AdFieldsCreativeCatalogFormatTransformationSpecInner.md)
 - [Zernio::AdFieldsCreativeDescriptionsInner](docs/AdFieldsCreativeDescriptionsInner.md)
 - [Zernio::AdFieldsCreativeHeadlinesInner](docs/AdFieldsCreativeHeadlinesInner.md)
 - [Zernio::AdFieldsPostId](docs/AdFieldsPostId.md)
 - [Zernio::AdFieldsPostIdAnyOf](docs/AdFieldsPostIdAnyOf.md)
 - [Zernio::AdFieldsPromotedObject](docs/AdFieldsPromotedObject.md)
 - [Zernio::AdFieldsSchedule](docs/AdFieldsSchedule.md)
 - [Zernio::AdFieldsTracking](docs/AdFieldsTracking.md)
 - [Zernio::AdFunnelCounts](docs/AdFunnelCounts.md)
 - [Zernio::AdIssues](docs/AdIssues.md)
 - [Zernio::AdIssuesIssuesInfoInner](docs/AdIssuesIssuesInfoInner.md)
 - [Zernio::AdKeyword](docs/AdKeyword.md)
 - [Zernio::AdKeywordListItem](docs/AdKeywordListItem.md)
 - [Zernio::AdKeywordListItemAllOfMetrics](docs/AdKeywordListItemAllOfMetrics.md)
 - [Zernio::AdKeywordMetrics](docs/AdKeywordMetrics.md)
 - [Zernio::AdKeywordQuality](docs/AdKeywordQuality.md)
 - [Zernio::AdLead](docs/AdLead.md)
 - [Zernio::AdLeadAttribution](docs/AdLeadAttribution.md)
 - [Zernio::AdLeadConsent](docs/AdLeadConsent.md)
 - [Zernio::AdMetricRow](docs/AdMetricRow.md)
 - [Zernio::AdMetricRowDailyInner](docs/AdMetricRowDailyInner.md)
 - [Zernio::AdMetricRowSummary](docs/AdMetricRowSummary.md)
 - [Zernio::AdMetrics](docs/AdMetrics.md)
 - [Zernio::AdMetricsResponse](docs/AdMetricsResponse.md)
 - [Zernio::AdMetricsResponseMeta](docs/AdMetricsResponseMeta.md)
 - [Zernio::AdNegativeKeywordList](docs/AdNegativeKeywordList.md)
 - [Zernio::AdNegativeKeywordListKeyword](docs/AdNegativeKeywordListKeyword.md)
 - [Zernio::AdPromotedObject](docs/AdPromotedObject.md)
 - [Zernio::AdReviewStatus](docs/AdReviewStatus.md)
 - [Zernio::AdRule](docs/AdRule.md)
 - [Zernio::AdRuleAction](docs/AdRuleAction.md)
 - [Zernio::AdRuleActionOneOf](docs/AdRuleActionOneOf.md)
 - [Zernio::AdRuleActionOneOf1](docs/AdRuleActionOneOf1.md)
 - [Zernio::AdRuleActionOneOf2](docs/AdRuleActionOneOf2.md)
 - [Zernio::AdRuleActionOneOf3](docs/AdRuleActionOneOf3.md)
 - [Zernio::AdRuleActionOneOf4](docs/AdRuleActionOneOf4.md)
 - [Zernio::AdRuleActionOneOf5](docs/AdRuleActionOneOf5.md)
 - [Zernio::AdRuleActionOneOf6](docs/AdRuleActionOneOf6.md)
 - [Zernio::AdRuleActionOneOf6From](docs/AdRuleActionOneOf6From.md)
 - [Zernio::AdRuleActionOneOf6To](docs/AdRuleActionOneOf6To.md)
 - [Zernio::AdRuleActionOneOf7](docs/AdRuleActionOneOf7.md)
 - [Zernio::AdRuleActionOneOf8](docs/AdRuleActionOneOf8.md)
 - [Zernio::AdRuleActionOneOf9](docs/AdRuleActionOneOf9.md)
 - [Zernio::AdRuleActionOneOfSendInner](docs/AdRuleActionOneOfSendInner.md)
 - [Zernio::AdRuleActionOneOfSendInnerOneOf](docs/AdRuleActionOneOfSendInnerOneOf.md)
 - [Zernio::AdRuleActionOneOfSendInnerOneOf1](docs/AdRuleActionOneOfSendInnerOneOf1.md)
 - [Zernio::AdRuleActivityEntry](docs/AdRuleActivityEntry.md)
 - [Zernio::AdRuleAutomationCheck](docs/AdRuleAutomationCheck.md)
 - [Zernio::AdRuleAutomationCheckActionsInner](docs/AdRuleAutomationCheckActionsInner.md)
 - [Zernio::AdRuleAutomationCheckNotification](docs/AdRuleAutomationCheckNotification.md)
 - [Zernio::AdRuleAutomationCheckSubjectsInner](docs/AdRuleAutomationCheckSubjectsInner.md)
 - [Zernio::AdRuleAutomationCheckSubjectsInnerSubject](docs/AdRuleAutomationCheckSubjectsInnerSubject.md)
 - [Zernio::AdRuleAutomationDefinition](docs/AdRuleAutomationDefinition.md)
 - [Zernio::AdRuleCondition](docs/AdRuleCondition.md)
 - [Zernio::AdRuleConditionItem](docs/AdRuleConditionItem.md)
 - [Zernio::AdRuleConditions](docs/AdRuleConditions.md)
 - [Zernio::AdRuleConditionsOneOf](docs/AdRuleConditionsOneOf.md)
 - [Zernio::AdRuleConditionsOneOf1](docs/AdRuleConditionsOneOf1.md)
 - [Zernio::AdRuleEvaluation](docs/AdRuleEvaluation.md)
 - [Zernio::AdRuleEvaluationGroupsInner](docs/AdRuleEvaluationGroupsInner.md)
 - [Zernio::AdRuleFiltersInner](docs/AdRuleFiltersInner.md)
 - [Zernio::AdRuleGroupsInner](docs/AdRuleGroupsInner.md)
 - [Zernio::AdRuleLevel](docs/AdRuleLevel.md)
 - [Zernio::AdRuleLifecycle](docs/AdRuleLifecycle.md)
 - [Zernio::AdRuleObjectEvaluation](docs/AdRuleObjectEvaluation.md)
 - [Zernio::AdRuleObjectEvaluationConditionsInner](docs/AdRuleObjectEvaluationConditionsInner.md)
 - [Zernio::AdRuleObjectEvaluationReadingsInner](docs/AdRuleObjectEvaluationReadingsInner.md)
 - [Zernio::AdRuleRun](docs/AdRuleRun.md)
 - [Zernio::AdRuleRunEvaluation](docs/AdRuleRunEvaluation.md)
 - [Zernio::AdRuleRunEvaluationActionsInner](docs/AdRuleRunEvaluationActionsInner.md)
 - [Zernio::AdRuleRunEvaluationNotification](docs/AdRuleRunEvaluationNotification.md)
 - [Zernio::AdRuleRunEvaluationRule](docs/AdRuleRunEvaluationRule.md)
 - [Zernio::AdRuleSchedule](docs/AdRuleSchedule.md)
 - [Zernio::AdRuleScheduleQuietHours](docs/AdRuleScheduleQuietHours.md)
 - [Zernio::AdRuleScheduleTimesInner](docs/AdRuleScheduleTimesInner.md)
 - [Zernio::AdScheduleWindow](docs/AdScheduleWindow.md)
 - [Zernio::AdSetMetricRow](docs/AdSetMetricRow.md)
 - [Zernio::AdSetMetricsResponse](docs/AdSetMetricsResponse.md)
 - [Zernio::AdSetMetricsResponseMeta](docs/AdSetMetricsResponseMeta.md)
 - [Zernio::AdStatus](docs/AdStatus.md)
 - [Zernio::AdTracking](docs/AdTracking.md)
 - [Zernio::AdTreeAdSet](docs/AdTreeAdSet.md)
 - [Zernio::AdTreeAdSetAdSetBudget](docs/AdTreeAdSetAdSetBudget.md)
 - [Zernio::AdTreeAdSetAdsInner](docs/AdTreeAdSetAdsInner.md)
 - [Zernio::AdTreeAdSetAttributionSpecInner](docs/AdTreeAdSetAttributionSpecInner.md)
 - [Zernio::AdTreeAdSetBudget](docs/AdTreeAdSetBudget.md)
 - [Zernio::AdTreeAdSetPromotedObject](docs/AdTreeAdSetPromotedObject.md)
 - [Zernio::AdTreeAdSetSchedule](docs/AdTreeAdSetSchedule.md)
 - [Zernio::AdTreeCampaign](docs/AdTreeCampaign.md)
 - [Zernio::AdTreeCampaignBudget](docs/AdTreeCampaignBudget.md)
 - [Zernio::AdTreeCampaignCampaignBudget](docs/AdTreeCampaignCampaignBudget.md)
 - [Zernio::AdTreeCampaignOptimizationGoal](docs/AdTreeCampaignOptimizationGoal.md)
 - [Zernio::AdTreeCampaignPromotedObject](docs/AdTreeCampaignPromotedObject.md)
 - [Zernio::AdTreeCampaignSchedule](docs/AdTreeCampaignSchedule.md)
 - [Zernio::AdTreeResponse](docs/AdTreeResponse.md)
 - [Zernio::AdTreeResponsePreviousRange](docs/AdTreeResponsePreviousRange.md)
 - [Zernio::AdValidationResult](docs/AdValidationResult.md)
 - [Zernio::AdValidationResultResultsInner](docs/AdValidationResultResultsInner.md)
 - [Zernio::AdWithIssues](docs/AdWithIssues.md)
 - [Zernio::AdWriteValidation](docs/AdWriteValidation.md)
 - [Zernio::AdWriteValidationResult](docs/AdWriteValidationResult.md)
 - [Zernio::AddAccountCallAssets201Response](docs/AddAccountCallAssets201Response.md)
 - [Zernio::AddAccountCallAssets201ResponseCallAssetsInner](docs/AddAccountCallAssets201ResponseCallAssetsInner.md)
 - [Zernio::AddAccountCallAssetsRequest](docs/AddAccountCallAssetsRequest.md)
 - [Zernio::AddAccountCallouts201Response](docs/AddAccountCallouts201Response.md)
 - [Zernio::AddAccountCallouts201ResponseCalloutsInner](docs/AddAccountCallouts201ResponseCalloutsInner.md)
 - [Zernio::AddAccountCalloutsRequest](docs/AddAccountCalloutsRequest.md)
 - [Zernio::AddAccountSitelinks201Response](docs/AddAccountSitelinks201Response.md)
 - [Zernio::AddAccountSitelinks201ResponseSitelinksInner](docs/AddAccountSitelinks201ResponseSitelinksInner.md)
 - [Zernio::AddAccountSitelinksRequest](docs/AddAccountSitelinksRequest.md)
 - [Zernio::AddAccountStructuredSnippets201Response](docs/AddAccountStructuredSnippets201Response.md)
 - [Zernio::AddAccountStructuredSnippets201ResponseStructuredSnippetsInner](docs/AddAccountStructuredSnippets201ResponseStructuredSnippetsInner.md)
 - [Zernio::AddAccountStructuredSnippetsRequest](docs/AddAccountStructuredSnippetsRequest.md)
 - [Zernio::AddAdConversionAssociations200Response](docs/AddAdConversionAssociations200Response.md)
 - [Zernio::AddAdConversionAssociations200ResponseFailedInner](docs/AddAdConversionAssociations200ResponseFailedInner.md)
 - [Zernio::AddAdConversionAssociationsRequest](docs/AddAdConversionAssociationsRequest.md)
 - [Zernio::AddAdKeywords201Response](docs/AddAdKeywords201Response.md)
 - [Zernio::AddAdKeywordsRequest](docs/AddAdKeywordsRequest.md)
 - [Zernio::AddAdKeywordsRequestKeywordsInner](docs/AddAdKeywordsRequestKeywordsInner.md)
 - [Zernio::AddAdKeywordsRequestKeywordsInnerAnyOf](docs/AddAdKeywordsRequestKeywordsInnerAnyOf.md)
 - [Zernio::AddBroadcastRecipients200Response](docs/AddBroadcastRecipients200Response.md)
 - [Zernio::AddBroadcastRecipientsRequest](docs/AddBroadcastRecipientsRequest.md)
 - [Zernio::AddBusinessAgentAllowlistEntryRequest](docs/AddBusinessAgentAllowlistEntryRequest.md)
 - [Zernio::AddCommerceDiscountCodesRequest](docs/AddCommerceDiscountCodesRequest.md)
 - [Zernio::AddCommerceMarketingEngagement201Response](docs/AddCommerceMarketingEngagement201Response.md)
 - [Zernio::AddCommerceMarketingEngagementRequest](docs/AddCommerceMarketingEngagementRequest.md)
 - [Zernio::AddCommerceProductImagesRequest](docs/AddCommerceProductImagesRequest.md)
 - [Zernio::AddConversationLabelRequest](docs/AddConversationLabelRequest.md)
 - [Zernio::AddConversionAssociationsRequest](docs/AddConversionAssociationsRequest.md)
 - [Zernio::AddDiscordMemberRole200Response](docs/AddDiscordMemberRole200Response.md)
 - [Zernio::AddEmailSharedMailbox200Response](docs/AddEmailSharedMailbox200Response.md)
 - [Zernio::AddEmailSharedMailboxRequest](docs/AddEmailSharedMailboxRequest.md)
 - [Zernio::AddImessageGroupParticipant200Response](docs/AddImessageGroupParticipant200Response.md)
 - [Zernio::AddImessageGroupParticipantRequest](docs/AddImessageGroupParticipantRequest.md)
 - [Zernio::AddImessageSandboxContact201Response](docs/AddImessageSandboxContact201Response.md)
 - [Zernio::AddImessageSandboxContactRequest](docs/AddImessageSandboxContactRequest.md)
 - [Zernio::AddMessageReaction200Response](docs/AddMessageReaction200Response.md)
 - [Zernio::AddMessageReactionRequest](docs/AddMessageReactionRequest.md)
 - [Zernio::AddOrgConnectionMailboxRequest](docs/AddOrgConnectionMailboxRequest.md)
 - [Zernio::AddRcsTestDevice201Response](docs/AddRcsTestDevice201Response.md)
 - [Zernio::AddRcsTestDeviceRequest](docs/AddRcsTestDeviceRequest.md)
 - [Zernio::AddTrackingTagSharedAccount201Response](docs/AddTrackingTagSharedAccount201Response.md)
 - [Zernio::AddTrackingTagSharedAccountRequest](docs/AddTrackingTagSharedAccountRequest.md)
 - [Zernio::AddUsersToAdAudience200Response](docs/AddUsersToAdAudience200Response.md)
 - [Zernio::AddUsersToAdAudienceRequest](docs/AddUsersToAdAudienceRequest.md)
 - [Zernio::AddWhatsAppGroupParticipantsRequest](docs/AddWhatsAppGroupParticipantsRequest.md)
 - [Zernio::AdjustConversions200Response](docs/AdjustConversions200Response.md)
 - [Zernio::AdjustConversions200ResponseFailuresInner](docs/AdjustConversions200ResponseFailuresInner.md)
 - [Zernio::AdjustConversionsRequest](docs/AdjustConversionsRequest.md)
 - [Zernio::AdjustConversionsRequestAdjustmentsInner](docs/AdjustConversionsRequestAdjustmentsInner.md)
 - [Zernio::AdjustConversionsRequestAdjustmentsInnerUser](docs/AdjustConversionsRequestAdjustmentsInnerUser.md)
 - [Zernio::AdsAlert](docs/AdsAlert.md)
 - [Zernio::AdsAlertEntity](docs/AdsAlertEntity.md)
 - [Zernio::AdsAlertFix](docs/AdsAlertFix.md)
 - [Zernio::AdsListResponse](docs/AdsListResponse.md)
 - [Zernio::AdsPerformanceResponse](docs/AdsPerformanceResponse.md)
 - [Zernio::AdsPerformanceResponseAdsInner](docs/AdsPerformanceResponseAdsInner.md)
 - [Zernio::AdsPerformanceResponseAdsInnerCreative](docs/AdsPerformanceResponseAdsInnerCreative.md)
 - [Zernio::AdsPerformanceResponseAdsInnerMetrics](docs/AdsPerformanceResponseAdsInnerMetrics.md)
 - [Zernio::AdsTimelineResponse](docs/AdsTimelineResponse.md)
 - [Zernio::AdsTimelineResponsePreviousRange](docs/AdsTimelineResponsePreviousRange.md)
 - [Zernio::AdsTimelineResponseRowsInner](docs/AdsTimelineResponseRowsInner.md)
 - [Zernio::AmazonAdsCampaignPlatformData](docs/AmazonAdsCampaignPlatformData.md)
 - [Zernio::AmazonAdsPlatformData](docs/AmazonAdsPlatformData.md)
 - [Zernio::AmazonAdvertisedProducts](docs/AmazonAdvertisedProducts.md)
 - [Zernio::AmazonAutoTargetGroup](docs/AmazonAutoTargetGroup.md)
 - [Zernio::AmazonSponsoredBrandsAdData](docs/AmazonSponsoredBrandsAdData.md)
 - [Zernio::AmazonSponsoredBrandsAdDataAllOfAd](docs/AmazonSponsoredBrandsAdDataAllOfAd.md)
 - [Zernio::AmazonSponsoredBrandsAdDataAllOfAdOneOf](docs/AmazonSponsoredBrandsAdDataAllOfAdOneOf.md)
 - [Zernio::AmazonSponsoredBrandsAdDataAllOfAdOneOf1](docs/AmazonSponsoredBrandsAdDataAllOfAdOneOf1.md)
 - [Zernio::AmazonSponsoredBrandsAdDataAllOfAdOneOf1SubpagesInner](docs/AmazonSponsoredBrandsAdDataAllOfAdOneOf1SubpagesInner.md)
 - [Zernio::AmazonSponsoredBrandsAdDataAllOfAdOneOf2](docs/AmazonSponsoredBrandsAdDataAllOfAdOneOf2.md)
 - [Zernio::AmazonSponsoredBrandsAdDataAllOfAdOneOfLandingPage](docs/AmazonSponsoredBrandsAdDataAllOfAdOneOfLandingPage.md)
 - [Zernio::AmazonSponsoredBrandsAdDataAllOfExpressions](docs/AmazonSponsoredBrandsAdDataAllOfExpressions.md)
 - [Zernio::AmazonSponsoredBrandsAdDataAllOfNegativeProductTargets](docs/AmazonSponsoredBrandsAdDataAllOfNegativeProductTargets.md)
 - [Zernio::AmazonSponsoredBrandsAdDataAllOfProductTargets](docs/AmazonSponsoredBrandsAdDataAllOfProductTargets.md)
 - [Zernio::AmazonSponsoredBrandsCampaignData](docs/AmazonSponsoredBrandsCampaignData.md)
 - [Zernio::AmazonSponsoredBrandsCampaignDataPlacementAdjustmentsInner](docs/AmazonSponsoredBrandsCampaignDataPlacementAdjustmentsInner.md)
 - [Zernio::AmazonSponsoredDisplayAdData](docs/AmazonSponsoredDisplayAdData.md)
 - [Zernio::AmazonSponsoredDisplayAdDataAllOfExpression](docs/AmazonSponsoredDisplayAdDataAllOfExpression.md)
 - [Zernio::AmazonSponsoredDisplayAdDataAllOfTargets](docs/AmazonSponsoredDisplayAdDataAllOfTargets.md)
 - [Zernio::AmazonSponsoredDisplayAdDataAllOfValue](docs/AmazonSponsoredDisplayAdDataAllOfValue.md)
 - [Zernio::AmazonSponsoredDisplayAdDataAllOfValueAnyOfInner](docs/AmazonSponsoredDisplayAdDataAllOfValueAnyOfInner.md)
 - [Zernio::AmazonSponsoredDisplayCampaignData](docs/AmazonSponsoredDisplayCampaignData.md)
 - [Zernio::AmazonSponsoredProductsAdData](docs/AmazonSponsoredProductsAdData.md)
 - [Zernio::AmazonSponsoredProductsAdDataAllOfAutoTargeting](docs/AmazonSponsoredProductsAdDataAllOfAutoTargeting.md)
 - [Zernio::AmazonSponsoredProductsAdDataAllOfExpression](docs/AmazonSponsoredProductsAdDataAllOfExpression.md)
 - [Zernio::AmazonSponsoredProductsAdDataAllOfNegativeProductTargets](docs/AmazonSponsoredProductsAdDataAllOfNegativeProductTargets.md)
 - [Zernio::AmazonSponsoredProductsAdDataAllOfProductTargets](docs/AmazonSponsoredProductsAdDataAllOfProductTargets.md)
 - [Zernio::AmazonSponsoredProductsCampaignData](docs/AmazonSponsoredProductsCampaignData.md)
 - [Zernio::AmazonSponsoredProductsCampaignDataPlacementBiddingInner](docs/AmazonSponsoredProductsCampaignDataPlacementBiddingInner.md)
 - [Zernio::AnalyticsDashboardFollowers](docs/AnalyticsDashboardFollowers.md)
 - [Zernio::AnalyticsDashboardFollowersByAccountInner](docs/AnalyticsDashboardFollowersByAccountInner.md)
 - [Zernio::AnalyticsDashboardPost](docs/AnalyticsDashboardPost.md)
 - [Zernio::AnalyticsDashboardPostMetrics](docs/AnalyticsDashboardPostMetrics.md)
 - [Zernio::AnalyticsDashboardTotals](docs/AnalyticsDashboardTotals.md)
 - [Zernio::AnalyticsDeltaEntry](docs/AnalyticsDeltaEntry.md)
 - [Zernio::AnalyticsDeltaEntryMetrics](docs/AnalyticsDeltaEntryMetrics.md)
 - [Zernio::AnalyticsDeltaResponse](docs/AnalyticsDeltaResponse.md)
 - [Zernio::AnalyticsListResponse](docs/AnalyticsListResponse.md)
 - [Zernio::AnalyticsListResponsePostsInner](docs/AnalyticsListResponsePostsInner.md)
 - [Zernio::AnalyticsListResponsePostsInnerMediaItemsInner](docs/AnalyticsListResponsePostsInnerMediaItemsInner.md)
 - [Zernio::AnalyticsOff](docs/AnalyticsOff.md)
 - [Zernio::AnalyticsOffAccount](docs/AnalyticsOffAccount.md)
 - [Zernio::AnalyticsOverview](docs/AnalyticsOverview.md)
 - [Zernio::AnalyticsOverviewDataStaleness](docs/AnalyticsOverviewDataStaleness.md)
 - [Zernio::AnalyticsShareCard](docs/AnalyticsShareCard.md)
 - [Zernio::AnalyticsShareCardExposure](docs/AnalyticsShareCardExposure.md)
 - [Zernio::AnalyticsShareCardFollowers](docs/AnalyticsShareCardFollowers.md)
 - [Zernio::AnalyticsShareCardInteractions](docs/AnalyticsShareCardInteractions.md)
 - [Zernio::AnalyticsShareCardPeriod](docs/AnalyticsShareCardPeriod.md)
 - [Zernio::AnalyticsShareCardSubject](docs/AnalyticsShareCardSubject.md)
 - [Zernio::AnalyticsShareCardSubjectOneOf](docs/AnalyticsShareCardSubjectOneOf.md)
 - [Zernio::AnalyticsShareCardSubjectOneOf1](docs/AnalyticsShareCardSubjectOneOf1.md)
 - [Zernio::AnalyticsShareCardSubjectOneOf1PlatformsInner](docs/AnalyticsShareCardSubjectOneOf1PlatformsInner.md)
 - [Zernio::AnalyticsShareCardSubjectOneOf1PlatformsInnerExposure](docs/AnalyticsShareCardSubjectOneOf1PlatformsInnerExposure.md)
 - [Zernio::AnalyticsShareCardTopPost](docs/AnalyticsShareCardTopPost.md)
 - [Zernio::AnalyticsSinglePostResponse](docs/AnalyticsSinglePostResponse.md)
 - [Zernio::AnalyticsSinglePostResponseMediaItemsInner](docs/AnalyticsSinglePostResponseMediaItemsInner.md)
 - [Zernio::AnswerManagedAdsInfoRequestRequest](docs/AnswerManagedAdsInfoRequestRequest.md)
 - [Zernio::AnyWebsite](docs/AnyWebsite.md)
 - [Zernio::ApiChangelogEntry](docs/ApiChangelogEntry.md)
 - [Zernio::ApiChangelogEntryChanges](docs/ApiChangelogEntryChanges.md)
 - [Zernio::ApiChangelogEntryChangesEndpoints](docs/ApiChangelogEntryChangesEndpoints.md)
 - [Zernio::ApiChangelogEntryChangesSchemas](docs/ApiChangelogEntryChangesSchemas.md)
 - [Zernio::ApiChangelogOperationRef](docs/ApiChangelogOperationRef.md)
 - [Zernio::ApiKey](docs/ApiKey.md)
 - [Zernio::ApiKeyCreatedBy](docs/ApiKeyCreatedBy.md)
 - [Zernio::ApiKeyProfileIdsInner](docs/ApiKeyProfileIdsInner.md)
 - [Zernio::ApiKeyRateLimitError](docs/ApiKeyRateLimitError.md)
 - [Zernio::ApiKeyRateLimitErrorDetails](docs/ApiKeyRateLimitErrorDetails.md)
 - [Zernio::ApiKeyRevokedBy](docs/ApiKeyRevokedBy.md)
 - [Zernio::AppLovinAdsPlatformData](docs/AppLovinAdsPlatformData.md)
 - [Zernio::AppLovinAdsPlatformDataAssetsInner](docs/AppLovinAdsPlatformDataAssetsInner.md)
 - [Zernio::AppLovinAdsPlatformDataAssetsInnerOneOf](docs/AppLovinAdsPlatformDataAssetsInnerOneOf.md)
 - [Zernio::AppLovinAdsPlatformDataBrandInfo](docs/AppLovinAdsPlatformDataBrandInfo.md)
 - [Zernio::AppLovinAdsPlatformDataTracking](docs/AppLovinAdsPlatformDataTracking.md)
 - [Zernio::AppealSmsRegistration200Response](docs/AppealSmsRegistration200Response.md)
 - [Zernio::AppealSmsRegistrationRequest](docs/AppealSmsRegistrationRequest.md)
 - [Zernio::AppleAdsCampaignPlatformData](docs/AppleAdsCampaignPlatformData.md)
 - [Zernio::AppleAdsInvoiceDetail](docs/AppleAdsInvoiceDetail.md)
 - [Zernio::AppleAdsPlatformData](docs/AppleAdsPlatformData.md)
 - [Zernio::ApplyGoogleRecommendations200Response](docs/ApplyGoogleRecommendations200Response.md)
 - [Zernio::ApplyGoogleRecommendationsRequest](docs/ApplyGoogleRecommendationsRequest.md)
 - [Zernio::ApplyGoogleRecommendationsRequestRecommendationsInner](docs/ApplyGoogleRecommendationsRequestRecommendationsInner.md)
 - [Zernio::ApproveCampaignDraft200Response](docs/ApproveCampaignDraft200Response.md)
 - [Zernio::ApproveCampaignSample200Response](docs/ApproveCampaignSample200Response.md)
 - [Zernio::ApproveCampaignSubmission200Response](docs/ApproveCampaignSubmission200Response.md)
 - [Zernio::ApprovePartnershipCreator201Response](docs/ApprovePartnershipCreator201Response.md)
 - [Zernio::ApprovePartnershipCreatorRequest](docs/ApprovePartnershipCreatorRequest.md)
 - [Zernio::ApproveWhatsAppGroupJoinRequestsRequest](docs/ApproveWhatsAppGroupJoinRequestsRequest.md)
 - [Zernio::ArchiveLeadForm200Response](docs/ArchiveLeadForm200Response.md)
 - [Zernio::AskManagedAdsOwner200Response](docs/AskManagedAdsOwner200Response.md)
 - [Zernio::AskSupportQuestion202Response](docs/AskSupportQuestion202Response.md)
 - [Zernio::AskSupportQuestionRequest](docs/AskSupportQuestionRequest.md)
 - [Zernio::AskSupportQuestionRequestContext](docs/AskSupportQuestionRequestContext.md)
 - [Zernio::AssignAdAccountUser201Response](docs/AssignAdAccountUser201Response.md)
 - [Zernio::AssignAdAccountUserRequest](docs/AssignAdAccountUserRequest.md)
 - [Zernio::AssignGoogleBusinessLocation200Response](docs/AssignGoogleBusinessLocation200Response.md)
 - [Zernio::AssignGoogleBusinessLocation200ResponseAccount](docs/AssignGoogleBusinessLocation200ResponseAccount.md)
 - [Zernio::AssignGoogleBusinessLocationRequest](docs/AssignGoogleBusinessLocationRequest.md)
 - [Zernio::AssignPageUser201Response](docs/AssignPageUser201Response.md)
 - [Zernio::AssignPageUser201ResponseUser](docs/AssignPageUser201ResponseUser.md)
 - [Zernio::AssignPageUserRequest](docs/AssignPageUserRequest.md)
 - [Zernio::AssignTrackingTagUser200Response](docs/AssignTrackingTagUser200Response.md)
 - [Zernio::AssignTrackingTagUserRequest](docs/AssignTrackingTagUserRequest.md)
 - [Zernio::AttachAdGroupAssets201Response](docs/AttachAdGroupAssets201Response.md)
 - [Zernio::AttachAdGroupAssetsRequest](docs/AttachAdGroupAssetsRequest.md)
 - [Zernio::AttachAdLabel200Response](docs/AttachAdLabel200Response.md)
 - [Zernio::AttachBrandedCallingNumbersRequest](docs/AttachBrandedCallingNumbersRequest.md)
 - [Zernio::AttachBrandedCallingNumbersRequestSignature](docs/AttachBrandedCallingNumbersRequestSignature.md)
 - [Zernio::AttachCampaignAssets201Response](docs/AttachCampaignAssets201Response.md)
 - [Zernio::AttachCampaignAssetsRequest](docs/AttachCampaignAssetsRequest.md)
 - [Zernio::AttachNumberToSipTrunk200Response](docs/AttachNumberToSipTrunk200Response.md)
 - [Zernio::AttachNumberToSipTrunkRequest](docs/AttachNumberToSipTrunkRequest.md)
 - [Zernio::AudienceUploadUser](docs/AudienceUploadUser.md)
 - [Zernio::AudienceUploadUserConsent](docs/AudienceUploadUserConsent.md)
 - [Zernio::AuthProviderError](docs/AuthProviderError.md)
 - [Zernio::AutoRecharge](docs/AutoRecharge.md)
 - [Zernio::AutocompleteContacts200Response](docs/AutocompleteContacts200Response.md)
 - [Zernio::AutocompleteContacts200ResponseDataInner](docs/AutocompleteContacts200ResponseDataInner.md)
 - [Zernio::AutocompleteContacts200ResponseMeta](docs/AutocompleteContacts200ResponseMeta.md)
 - [Zernio::AutocompleteContacts200ResponseMetaSourcesInner](docs/AutocompleteContacts200ResponseMetaSourcesInner.md)
 - [Zernio::Automation](docs/Automation.md)
 - [Zernio::AutomationAction](docs/AutomationAction.md)
 - [Zernio::AutomationActionAllOfAdAccount](docs/AutomationActionAllOfAdAccount.md)
 - [Zernio::AutomationActionAllOfSubject](docs/AutomationActionAllOfSubject.md)
 - [Zernio::AutomationActionResult](docs/AutomationActionResult.md)
 - [Zernio::AutomationAdAccountControls](docs/AutomationAdAccountControls.md)
 - [Zernio::AutomationAdFilter](docs/AutomationAdFilter.md)
 - [Zernio::AutomationAdFilterOneOf](docs/AutomationAdFilterOneOf.md)
 - [Zernio::AutomationAdFilterOneOf1](docs/AutomationAdFilterOneOf1.md)
 - [Zernio::AutomationAdFilterOneOf2](docs/AutomationAdFilterOneOf2.md)
 - [Zernio::AutomationAdFilterOneOf3](docs/AutomationAdFilterOneOf3.md)
 - [Zernio::AutomationAdFilterOneOf4](docs/AutomationAdFilterOneOf4.md)
 - [Zernio::AutomationAdFilterOneOf5](docs/AutomationAdFilterOneOf5.md)
 - [Zernio::AutomationAdFilterOneOf6](docs/AutomationAdFilterOneOf6.md)
 - [Zernio::AutomationAdFilterOneOf7](docs/AutomationAdFilterOneOf7.md)
 - [Zernio::AutomationAdFilterOneOf8](docs/AutomationAdFilterOneOf8.md)
 - [Zernio::AutomationAlert](docs/AutomationAlert.md)
 - [Zernio::AutomationApproval](docs/AutomationApproval.md)
 - [Zernio::AutomationApprovalChange](docs/AutomationApprovalChange.md)
 - [Zernio::AutomationApprovalChangePrevious](docs/AutomationApprovalChangePrevious.md)
 - [Zernio::AutomationApprovalChangeSubject](docs/AutomationApprovalChangeSubject.md)
 - [Zernio::AutomationApprovalChangeTarget](docs/AutomationApprovalChangeTarget.md)
 - [Zernio::AutomationApprovalDecidedBy](docs/AutomationApprovalDecidedBy.md)
 - [Zernio::AutomationApprovalDecision](docs/AutomationApprovalDecision.md)
 - [Zernio::AutomationApprovalStep](docs/AutomationApprovalStep.md)
 - [Zernio::AutomationBacktest](docs/AutomationBacktest.md)
 - [Zernio::AutomationBacktestDay](docs/AutomationBacktestDay.md)
 - [Zernio::AutomationBacktestDayActionsInner](docs/AutomationBacktestDayActionsInner.md)
 - [Zernio::AutomationBacktestDayActionsInnerBudget](docs/AutomationBacktestDayActionsInnerBudget.md)
 - [Zernio::AutomationBacktestDayActionsInnerSubject](docs/AutomationBacktestDayActionsInnerSubject.md)
 - [Zernio::AutomationBacktestNotesInner](docs/AutomationBacktestNotesInner.md)
 - [Zernio::AutomationBacktestTotals](docs/AutomationBacktestTotals.md)
 - [Zernio::AutomationBoostStep](docs/AutomationBoostStep.md)
 - [Zernio::AutomationChangedValue](docs/AutomationChangedValue.md)
 - [Zernio::AutomationCheck](docs/AutomationCheck.md)
 - [Zernio::AutomationConditionResult](docs/AutomationConditionResult.md)
 - [Zernio::AutomationControls](docs/AutomationControls.md)
 - [Zernio::AutomationDefinition](docs/AutomationDefinition.md)
 - [Zernio::AutomationEventActionStep](docs/AutomationEventActionStep.md)
 - [Zernio::AutomationEventActionStepOneOf](docs/AutomationEventActionStepOneOf.md)
 - [Zernio::AutomationEventActionStepOneOf1](docs/AutomationEventActionStepOneOf1.md)
 - [Zernio::AutomationEventActionStepOneOf2](docs/AutomationEventActionStepOneOf2.md)
 - [Zernio::AutomationEventActionStepOneOf3](docs/AutomationEventActionStepOneOf3.md)
 - [Zernio::AutomationEventActionStepOneOf4](docs/AutomationEventActionStepOneOf4.md)
 - [Zernio::AutomationEventLimits](docs/AutomationEventLimits.md)
 - [Zernio::AutomationEventTrigger](docs/AutomationEventTrigger.md)
 - [Zernio::AutomationFactCondition](docs/AutomationFactCondition.md)
 - [Zernio::AutomationFactConditionOneOf](docs/AutomationFactConditionOneOf.md)
 - [Zernio::AutomationFactConditionOneOf1](docs/AutomationFactConditionOneOf1.md)
 - [Zernio::AutomationFactConditionOneOf2](docs/AutomationFactConditionOneOf2.md)
 - [Zernio::AutomationFactConditionOneOfValue](docs/AutomationFactConditionOneOfValue.md)
 - [Zernio::AutomationFactResult](docs/AutomationFactResult.md)
 - [Zernio::AutomationGraph](docs/AutomationGraph.md)
 - [Zernio::AutomationGraphEdgesInner](docs/AutomationGraphEdgesInner.md)
 - [Zernio::AutomationGraphLimits](docs/AutomationGraphLimits.md)
 - [Zernio::AutomationGraphNodesInner](docs/AutomationGraphNodesInner.md)
 - [Zernio::AutomationGraphNodesInnerPosition](docs/AutomationGraphNodesInnerPosition.md)
 - [Zernio::AutomationGraphTriggersInner](docs/AutomationGraphTriggersInner.md)
 - [Zernio::AutomationLimits](docs/AutomationLimits.md)
 - [Zernio::AutomationNotifyStep](docs/AutomationNotifyStep.md)
 - [Zernio::AutomationNotifyStepToInner](docs/AutomationNotifyStepToInner.md)
 - [Zernio::AutomationOneOf](docs/AutomationOneOf.md)
 - [Zernio::AutomationOneOf1](docs/AutomationOneOf1.md)
 - [Zernio::AutomationOneOf2](docs/AutomationOneOf2.md)
 - [Zernio::AutomationOneOf3](docs/AutomationOneOf3.md)
 - [Zernio::AutomationOneOf3AllOfEnrollments](docs/AutomationOneOf3AllOfEnrollments.md)
 - [Zernio::AutomationOneOf4](docs/AutomationOneOf4.md)
 - [Zernio::AutomationOneOf4AllOfStats](docs/AutomationOneOf4AllOfStats.md)
 - [Zernio::AutomationOneOf5](docs/AutomationOneOf5.md)
 - [Zernio::AutomationPostSchedule](docs/AutomationPostSchedule.md)
 - [Zernio::AutomationPostSubjects](docs/AutomationPostSubjects.md)
 - [Zernio::AutomationPreview](docs/AutomationPreview.md)
 - [Zernio::AutomationPreviewGroupsInner](docs/AutomationPreviewGroupsInner.md)
 - [Zernio::AutomationPreviewSubjectsInner](docs/AutomationPreviewSubjectsInner.md)
 - [Zernio::AutomationPreviewSubjectsInnerSubject](docs/AutomationPreviewSubjectsInnerSubject.md)
 - [Zernio::AutomationPreviewSubjectsInnerWouldRunInner](docs/AutomationPreviewSubjectsInnerWouldRunInner.md)
 - [Zernio::AutomationProblems](docs/AutomationProblems.md)
 - [Zernio::AutomationProblemsProblemsInner](docs/AutomationProblemsProblemsInner.md)
 - [Zernio::AutomationRecord](docs/AutomationRecord.md)
 - [Zernio::AutomationRecordTemplate](docs/AutomationRecordTemplate.md)
 - [Zernio::AutomationRun](docs/AutomationRun.md)
 - [Zernio::AutomationRunDetail](docs/AutomationRunDetail.md)
 - [Zernio::AutomationRunDetailAllOfTrace](docs/AutomationRunDetailAllOfTrace.md)
 - [Zernio::AutomationRunResult](docs/AutomationRunResult.md)
 - [Zernio::AutomationRunSteps](docs/AutomationRunSteps.md)
 - [Zernio::AutomationRunSubject](docs/AutomationRunSubject.md)
 - [Zernio::AutomationScheduleTrigger](docs/AutomationScheduleTrigger.md)
 - [Zernio::AutomationScheduleTriggerQuietHours](docs/AutomationScheduleTriggerQuietHours.md)
 - [Zernio::AutomationScheduleTriggerTimesInner](docs/AutomationScheduleTriggerTimesInner.md)
 - [Zernio::AutomationSequenceStep](docs/AutomationSequenceStep.md)
 - [Zernio::AutomationSequenceStepMessage](docs/AutomationSequenceStepMessage.md)
 - [Zernio::AutomationSequenceStepMessageAttachmentsInner](docs/AutomationSequenceStepMessageAttachmentsInner.md)
 - [Zernio::AutomationSequenceStepTemplate](docs/AutomationSequenceStepTemplate.md)
 - [Zernio::AutomationStep](docs/AutomationStep.md)
 - [Zernio::AutomationStepOneOf](docs/AutomationStepOneOf.md)
 - [Zernio::AutomationStepOneOf1](docs/AutomationStepOneOf1.md)
 - [Zernio::AutomationStepOneOf10](docs/AutomationStepOneOf10.md)
 - [Zernio::AutomationStepOneOf2](docs/AutomationStepOneOf2.md)
 - [Zernio::AutomationStepOneOf3](docs/AutomationStepOneOf3.md)
 - [Zernio::AutomationStepOneOf4](docs/AutomationStepOneOf4.md)
 - [Zernio::AutomationStepOneOf5](docs/AutomationStepOneOf5.md)
 - [Zernio::AutomationStepOneOf6](docs/AutomationStepOneOf6.md)
 - [Zernio::AutomationStepOneOf7](docs/AutomationStepOneOf7.md)
 - [Zernio::AutomationStepOneOf8](docs/AutomationStepOneOf8.md)
 - [Zernio::AutomationStepOneOf9](docs/AutomationStepOneOf9.md)
 - [Zernio::AutomationSubjects](docs/AutomationSubjects.md)
 - [Zernio::AutomationSubjectsAdAccountsInner](docs/AutomationSubjectsAdAccountsInner.md)
 - [Zernio::AutomationSubjectsGroupsInner](docs/AutomationSubjectsGroupsInner.md)
 - [Zernio::AutomationTemplate](docs/AutomationTemplate.md)
 - [Zernio::AutomationTemplateAutomation](docs/AutomationTemplateAutomation.md)
 - [Zernio::AutomationTemplateContent](docs/AutomationTemplateContent.md)
 - [Zernio::AutomationTemplateContentFrom](docs/AutomationTemplateContentFrom.md)
 - [Zernio::AutomationTemplateInput](docs/AutomationTemplateInput.md)
 - [Zernio::AutomationTemplateInputDefault](docs/AutomationTemplateInputDefault.md)
 - [Zernio::AutomationTemplateInputOptionsInner](docs/AutomationTemplateInputOptionsInner.md)
 - [Zernio::AutomationTemplateInputOptionsInnerValue](docs/AutomationTemplateInputOptionsInnerValue.md)
 - [Zernio::AutomationTemplateInstallRequest](docs/AutomationTemplateInstallRequest.md)
 - [Zernio::AutomationTemplateInstallRequestTargetsInner](docs/AutomationTemplateInstallRequestTargetsInner.md)
 - [Zernio::AutomationTemplateInstallResponse](docs/AutomationTemplateInstallResponse.md)
 - [Zernio::AutomationTemplateInstallation](docs/AutomationTemplateInstallation.md)
 - [Zernio::AutomationTemplatePublisher](docs/AutomationTemplatePublisher.md)
 - [Zernio::AutomationTemplateShare](docs/AutomationTemplateShare.md)
 - [Zernio::AutomationTemplateTargetResult](docs/AutomationTemplateTargetResult.md)
 - [Zernio::AutomationTemplateTargetResultError](docs/AutomationTemplateTargetResultError.md)
 - [Zernio::AutomationTestDecision](docs/AutomationTestDecision.md)
 - [Zernio::AutomationTestDecisionMatchedInner](docs/AutomationTestDecisionMatchedInner.md)
 - [Zernio::AutomationTestDecisionPlannedStepsInner](docs/AutomationTestDecisionPlannedStepsInner.md)
 - [Zernio::AutomationTrigger](docs/AutomationTrigger.md)
 - [Zernio::BalanceRequiredError](docs/BalanceRequiredError.md)
 - [Zernio::BatchAdCatalogProducts202Response](docs/BatchAdCatalogProducts202Response.md)
 - [Zernio::BatchAdCatalogProductsRequest](docs/BatchAdCatalogProductsRequest.md)
 - [Zernio::BatchAdCatalogProductsRequestRequestsInner](docs/BatchAdCatalogProductsRequestRequestsInner.md)
 - [Zernio::BatchAdCatalogProductsRequestRequestsInnerProduct](docs/BatchAdCatalogProductsRequestRequestsInnerProduct.md)
 - [Zernio::BatchGetGoogleBusinessReviews200Response](docs/BatchGetGoogleBusinessReviews200Response.md)
 - [Zernio::BatchGetGoogleBusinessReviews200ResponseLocationReviewsInner](docs/BatchGetGoogleBusinessReviews200ResponseLocationReviewsInner.md)
 - [Zernio::BatchGetGoogleBusinessReviewsRequest](docs/BatchGetGoogleBusinessReviewsRequest.md)
 - [Zernio::BidStrategy](docs/BidStrategy.md)
 - [Zernio::BillingDetails](docs/BillingDetails.md)
 - [Zernio::BillingDetailsAddress](docs/BillingDetailsAddress.md)
 - [Zernio::BillingDetailsTaxIdsInner](docs/BillingDetailsTaxIdsInner.md)
 - [Zernio::BillingSnapshot](docs/BillingSnapshot.md)
 - [Zernio::BillingSnapshotBalance](docs/BillingSnapshotBalance.md)
 - [Zernio::BillingSnapshotCaps](docs/BillingSnapshotCaps.md)
 - [Zernio::BillingSnapshotLegacy](docs/BillingSnapshotLegacy.md)
 - [Zernio::BillingSnapshotLegacyLimits](docs/BillingSnapshotLegacyLimits.md)
 - [Zernio::BillingSnapshotPeriod](docs/BillingSnapshotPeriod.md)
 - [Zernio::BillingSnapshotPlan](docs/BillingSnapshotPlan.md)
 - [Zernio::BillingSnapshotStatus](docs/BillingSnapshotStatus.md)
 - [Zernio::BlockFacebookUser200Response](docs/BlockFacebookUser200Response.md)
 - [Zernio::BlockWhatsAppUsers200Response](docs/BlockWhatsAppUsers200Response.md)
 - [Zernio::BlockWhatsAppUsers200ResponseBlockedInner](docs/BlockWhatsAppUsers200ResponseBlockedInner.md)
 - [Zernio::BlockWhatsAppUsers200ResponseFailedInner](docs/BlockWhatsAppUsers200ResponseFailedInner.md)
 - [Zernio::BlockWhatsAppUsersRequest](docs/BlockWhatsAppUsersRequest.md)
 - [Zernio::BlockedByANegative](docs/BlockedByANegative.md)
 - [Zernio::Blog](docs/Blog.md)
 - [Zernio::BlogArticle](docs/BlogArticle.md)
 - [Zernio::BlogArticleImage](docs/BlogArticleImage.md)
 - [Zernio::BlueskyPlatformData](docs/BlueskyPlatformData.md)
 - [Zernio::BookmarkPost200Response](docs/BookmarkPost200Response.md)
 - [Zernio::BookmarkPostRequest](docs/BookmarkPostRequest.md)
 - [Zernio::BoostPost200Response](docs/BoostPost200Response.md)
 - [Zernio::BoostPost200ResponseResultsInner](docs/BoostPost200ResponseResultsInner.md)
 - [Zernio::BoostPost201Response](docs/BoostPost201Response.md)
 - [Zernio::BoostPostRequest](docs/BoostPostRequest.md)
 - [Zernio::BoostPostRequestAttributionSpecInner](docs/BoostPostRequestAttributionSpecInner.md)
 - [Zernio::BoostPostRequestBudget](docs/BoostPostRequestBudget.md)
 - [Zernio::BoostPostRequestPlatformSpecificData](docs/BoostPostRequestPlatformSpecificData.md)
 - [Zernio::BoostPostRequestPromoCodesInner](docs/BoostPostRequestPromoCodesInner.md)
 - [Zernio::BoostPostRequestPromotedObject](docs/BoostPostRequestPromotedObject.md)
 - [Zernio::BoostPostRequestSchedule](docs/BoostPostRequestSchedule.md)
 - [Zernio::BoostPostRequestSmartTargeting](docs/BoostPostRequestSmartTargeting.md)
 - [Zernio::BoostPostRequestSparkPostsInner](docs/BoostPostRequestSparkPostsInner.md)
 - [Zernio::BoostPostRequestTargeting](docs/BoostPostRequestTargeting.md)
 - [Zernio::BoostPostRequestTargetingAdvantageAudience](docs/BoostPostRequestTargetingAdvantageAudience.md)
 - [Zernio::BoostPostRequestTargetingCitiesInner](docs/BoostPostRequestTargetingCitiesInner.md)
 - [Zernio::BoostPostRequestTargetingCustomLocationsInner](docs/BoostPostRequestTargetingCustomLocationsInner.md)
 - [Zernio::BoostPostRequestTargetingInterestsInner](docs/BoostPostRequestTargetingInterestsInner.md)
 - [Zernio::BoostPostRequestTracking](docs/BoostPostRequestTracking.md)
 - [Zernio::BoostPostRequestTrackingUrlTagsInner](docs/BoostPostRequestTrackingUrlTagsInner.md)
 - [Zernio::BrandedCallingAddress](docs/BrandedCallingAddress.md)
 - [Zernio::BrandedCallingContact](docs/BrandedCallingContact.md)
 - [Zernio::BrandedCallingEnterprise](docs/BrandedCallingEnterprise.md)
 - [Zernio::BrandedCallingIdentity](docs/BrandedCallingIdentity.md)
 - [Zernio::BrandedCallingIdentityAuthorizer](docs/BrandedCallingIdentityAuthorizer.md)
 - [Zernio::BrandedCallingIdentityNumber](docs/BrandedCallingIdentityNumber.md)
 - [Zernio::BrandedCallingIdentityNumberRejectionReason](docs/BrandedCallingIdentityNumberRejectionReason.md)
 - [Zernio::BrandedCallingIdentityRejectionReasonsInner](docs/BrandedCallingIdentityRejectionReasonsInner.md)
 - [Zernio::BrandedCallingIdentityReviewRequest](docs/BrandedCallingIdentityReviewRequest.md)
 - [Zernio::BrandedCallingIdentityReviewRequestPointsInner](docs/BrandedCallingIdentityReviewRequestPointsInner.md)
 - [Zernio::BrandedCallingReference](docs/BrandedCallingReference.md)
 - [Zernio::BrandedCallingReferences](docs/BrandedCallingReferences.md)
 - [Zernio::BrowseAdTargeting200Response](docs/BrowseAdTargeting200Response.md)
 - [Zernio::BrowseAdTargeting200ResponseNodesInner](docs/BrowseAdTargeting200ResponseNodesInner.md)
 - [Zernio::BudgetLevel](docs/BudgetLevel.md)
 - [Zernio::BulkCreateContacts200Response](docs/BulkCreateContacts200Response.md)
 - [Zernio::BulkCreateContactsRequest](docs/BulkCreateContactsRequest.md)
 - [Zernio::BulkCreateContactsRequestContactsInner](docs/BulkCreateContactsRequestContactsInner.md)
 - [Zernio::BulkDeletePosts200Response](docs/BulkDeletePosts200Response.md)
 - [Zernio::BulkDeletePosts400Response](docs/BulkDeletePosts400Response.md)
 - [Zernio::BulkDeletePosts400ResponseOneOf](docs/BulkDeletePosts400ResponseOneOf.md)
 - [Zernio::BulkDeletePostsRequest](docs/BulkDeletePostsRequest.md)
 - [Zernio::BulkDeletePostsRequestFilters](docs/BulkDeletePostsRequestFilters.md)
 - [Zernio::BulkUpdateAdCampaignStatus200Response](docs/BulkUpdateAdCampaignStatus200Response.md)
 - [Zernio::BulkUpdateAdCampaignStatus200ResponseResultsInner](docs/BulkUpdateAdCampaignStatus200ResponseResultsInner.md)
 - [Zernio::BulkUpdateAdCampaignStatus200ResponseTotals](docs/BulkUpdateAdCampaignStatus200ResponseTotals.md)
 - [Zernio::BulkUpdateAdCampaignStatusRequest](docs/BulkUpdateAdCampaignStatusRequest.md)
 - [Zernio::BulkUpdateAdCampaignStatusRequestCampaignsInner](docs/BulkUpdateAdCampaignStatusRequestCampaignsInner.md)
 - [Zernio::BulkUploadPosts429Response](docs/BulkUploadPosts429Response.md)
 - [Zernio::BulkUploadResult](docs/BulkUploadResult.md)
 - [Zernio::BulkUploadResultRateLimitedAccountsInner](docs/BulkUploadResultRateLimitedAccountsInner.md)
 - [Zernio::BulkUploadResultResultsInner](docs/BulkUploadResultResultsInner.md)
 - [Zernio::BusinessAgentAllowlistEntry](docs/BusinessAgentAllowlistEntry.md)
 - [Zernio::BusinessAgentApiKeyConfig](docs/BusinessAgentApiKeyConfig.md)
 - [Zernio::BusinessAgentApiKeyParamsInner](docs/BusinessAgentApiKeyParamsInner.md)
 - [Zernio::BusinessAgentBudget](docs/BusinessAgentBudget.md)
 - [Zernio::BusinessAgentBusinessInformation](docs/BusinessAgentBusinessInformation.md)
 - [Zernio::BusinessAgentBusinessInformationContactInfo](docs/BusinessAgentBusinessInformationContactInfo.md)
 - [Zernio::BusinessAgentConnector](docs/BusinessAgentConnector.md)
 - [Zernio::BusinessAgentConnectorConnectionStatus](docs/BusinessAgentConnectorConnectionStatus.md)
 - [Zernio::BusinessAgentConnectorInput](docs/BusinessAgentConnectorInput.md)
 - [Zernio::BusinessAgentConnectorInputAuthConfig](docs/BusinessAgentConnectorInputAuthConfig.md)
 - [Zernio::BusinessAgentConnectorInputUserAuthInjectionConfig](docs/BusinessAgentConnectorInputUserAuthInjectionConfig.md)
 - [Zernio::BusinessAgentConnectorTool](docs/BusinessAgentConnectorTool.md)
 - [Zernio::BusinessAgentConnectorToolInput](docs/BusinessAgentConnectorToolInput.md)
 - [Zernio::BusinessAgentConnectorUserAuthInjectionConfig](docs/BusinessAgentConnectorUserAuthInjectionConfig.md)
 - [Zernio::BusinessAgentEventStatus](docs/BusinessAgentEventStatus.md)
 - [Zernio::BusinessAgentFaq](docs/BusinessAgentFaq.md)
 - [Zernio::BusinessAgentFaqInput](docs/BusinessAgentFaqInput.md)
 - [Zernio::BusinessAgentKnowledgeFile](docs/BusinessAgentKnowledgeFile.md)
 - [Zernio::BusinessAgentOAuthClientCredentials](docs/BusinessAgentOAuthClientCredentials.md)
 - [Zernio::BusinessAgentSettings](docs/BusinessAgentSettings.md)
 - [Zernio::BusinessAgentSettingsFollowup](docs/BusinessAgentSettingsFollowup.md)
 - [Zernio::BusinessAgentSettingsHandoff](docs/BusinessAgentSettingsHandoff.md)
 - [Zernio::BusinessAgentSettingsRollout](docs/BusinessAgentSettingsRollout.md)
 - [Zernio::BusinessAgentSkill](docs/BusinessAgentSkill.md)
 - [Zernio::BusinessAgentSkillInput](docs/BusinessAgentSkillInput.md)
 - [Zernio::BusinessAgentStatus](docs/BusinessAgentStatus.md)
 - [Zernio::BusinessAgentStatusManualStepsInner](docs/BusinessAgentStatusManualStepsInner.md)
 - [Zernio::BusinessAgentStatusUnverifiedStepsInner](docs/BusinessAgentStatusUnverifiedStepsInner.md)
 - [Zernio::BusinessAgentTestMessageResponse](docs/BusinessAgentTestMessageResponse.md)
 - [Zernio::BusinessAgentUiSkill](docs/BusinessAgentUiSkill.md)
 - [Zernio::BusinessAgentUiSkillInput](docs/BusinessAgentUiSkillInput.md)
 - [Zernio::BusinessAgentWebsite](docs/BusinessAgentWebsite.md)
 - [Zernio::BusinessAgentWebsiteInput](docs/BusinessAgentWebsiteInput.md)
 - [Zernio::BusinessCenter](docs/BusinessCenter.md)
 - [Zernio::BusyBlock](docs/BusyBlock.md)
 - [Zernio::CPM](docs/CPM.md)
 - [Zernio::Calendar](docs/Calendar.md)
 - [Zernio::CalendarAvailability200Response](docs/CalendarAvailability200Response.md)
 - [Zernio::CalendarAvailability200ResponseData](docs/CalendarAvailability200ResponseData.md)
 - [Zernio::CalendarAvailability200ResponseDataTimeSlotsInner](docs/CalendarAvailability200ResponseDataTimeSlotsInner.md)
 - [Zernio::CalendarAvailabilityRequest](docs/CalendarAvailabilityRequest.md)
 - [Zernio::CalendarAvailabilityRequestBuffer](docs/CalendarAvailabilityRequestBuffer.md)
 - [Zernio::CalendarAvailabilityRequestParticipantsInner](docs/CalendarAvailabilityRequestParticipantsInner.md)
 - [Zernio::CalendarEvent](docs/CalendarEvent.md)
 - [Zernio::CalendarEventConferencing](docs/CalendarEventConferencing.md)
 - [Zernio::CalendarEventFields](docs/CalendarEventFields.md)
 - [Zernio::CalendarEventFieldsParticipantsInner](docs/CalendarEventFieldsParticipantsInner.md)
 - [Zernio::CalendarEventFieldsReminders](docs/CalendarEventFieldsReminders.md)
 - [Zernio::CalendarEventFieldsRemindersOverridesInner](docs/CalendarEventFieldsRemindersOverridesInner.md)
 - [Zernio::CalendarEventParticipantsInner](docs/CalendarEventParticipantsInner.md)
 - [Zernio::CalendarEventReminders](docs/CalendarEventReminders.md)
 - [Zernio::CalendarEventRemindersOverridesInner](docs/CalendarEventRemindersOverridesInner.md)
 - [Zernio::CalendarFreeBusy200Response](docs/CalendarFreeBusy200Response.md)
 - [Zernio::CalendarFreeBusy200ResponseDataInner](docs/CalendarFreeBusy200ResponseDataInner.md)
 - [Zernio::CalendarFreeBusy200ResponseDataInnerCalendarsInner](docs/CalendarFreeBusy200ResponseDataInnerCalendarsInner.md)
 - [Zernio::CalendarFreeBusy200ResponseDataInnerPeopleInner](docs/CalendarFreeBusy200ResponseDataInnerPeopleInner.md)
 - [Zernio::CalendarFreeBusyRequest](docs/CalendarFreeBusyRequest.md)
 - [Zernio::CalendarFreeBusyRequestAccountsInner](docs/CalendarFreeBusyRequestAccountsInner.md)
 - [Zernio::CallRecord](docs/CallRecord.md)
 - [Zernio::CallRecordBilling](docs/CallRecordBilling.md)
 - [Zernio::CallRecordCallErrorsInner](docs/CallRecordCallErrorsInner.md)
 - [Zernio::CallRecordTranscriptInner](docs/CallRecordTranscriptInner.md)
 - [Zernio::CampaignAdjustment](docs/CampaignAdjustment.md)
 - [Zernio::CampaignAnalyticsResponse](docs/CampaignAnalyticsResponse.md)
 - [Zernio::CampaignAnalyticsResponseAnalytics](docs/CampaignAnalyticsResponseAnalytics.md)
 - [Zernio::CampaignAnalyticsResponseAnalyticsBreakdownErrorsInner](docs/CampaignAnalyticsResponseAnalyticsBreakdownErrorsInner.md)
 - [Zernio::CampaignAnalyticsResponseAnalyticsBreakdownsRange](docs/CampaignAnalyticsResponseAnalyticsBreakdownsRange.md)
 - [Zernio::CampaignAnalyticsResponseAnalyticsDailyInner](docs/CampaignAnalyticsResponseAnalyticsDailyInner.md)
 - [Zernio::CampaignAnalyticsResponseAnalyticsImpressionShareCache](docs/CampaignAnalyticsResponseAnalyticsImpressionShareCache.md)
 - [Zernio::CampaignAnalyticsResponseAnalyticsSummary](docs/CampaignAnalyticsResponseAnalyticsSummary.md)
 - [Zernio::CampaignAnalyticsResponseCampaign](docs/CampaignAnalyticsResponseCampaign.md)
 - [Zernio::CampaignBidding](docs/CampaignBidding.md)
 - [Zernio::CampaignBiddingBidSpec](docs/CampaignBiddingBidSpec.md)
 - [Zernio::CampaignBiddingPortfolio](docs/CampaignBiddingPortfolio.md)
 - [Zernio::CampaignDraft](docs/CampaignDraft.md)
 - [Zernio::CampaignDraftCommentsInner](docs/CampaignDraftCommentsInner.md)
 - [Zernio::CampaignDraftCounts](docs/CampaignDraftCounts.md)
 - [Zernio::CampaignLedgerEntry](docs/CampaignLedgerEntry.md)
 - [Zernio::CampaignManagerReportMeta](docs/CampaignManagerReportMeta.md)
 - [Zernio::CampaignMetricRow](docs/CampaignMetricRow.md)
 - [Zernio::CampaignMetricRowDailyInner](docs/CampaignMetricRowDailyInner.md)
 - [Zernio::CampaignMetricsResponse](docs/CampaignMetricsResponse.md)
 - [Zernio::CampaignMetricsResponseMeta](docs/CampaignMetricsResponseMeta.md)
 - [Zernio::CampaignParticipant](docs/CampaignParticipant.md)
 - [Zernio::CampaignParticipantAccountsInner](docs/CampaignParticipantAccountsInner.md)
 - [Zernio::CampaignParticipantBalances](docs/CampaignParticipantBalances.md)
 - [Zernio::CampaignParticipantCreator](docs/CampaignParticipantCreator.md)
 - [Zernio::CampaignParticipantFlagsInner](docs/CampaignParticipantFlagsInner.md)
 - [Zernio::CampaignParticipantPayout](docs/CampaignParticipantPayout.md)
 - [Zernio::CampaignPayable](docs/CampaignPayable.md)
 - [Zernio::CampaignReport](docs/CampaignReport.md)
 - [Zernio::CampaignReportAuthenticityInner](docs/CampaignReportAuthenticityInner.md)
 - [Zernio::CampaignReportParticipantsInner](docs/CampaignReportParticipantsInner.md)
 - [Zernio::CampaignReportSpend](docs/CampaignReportSpend.md)
 - [Zernio::CampaignReportViews](docs/CampaignReportViews.md)
 - [Zernio::CampaignResultMetric](docs/CampaignResultMetric.md)
 - [Zernio::CampaignResultProfit](docs/CampaignResultProfit.md)
 - [Zernio::CampaignSample](docs/CampaignSample.md)
 - [Zernio::CampaignSampleCounts](docs/CampaignSampleCounts.md)
 - [Zernio::CampaignSampleShippingAddress](docs/CampaignSampleShippingAddress.md)
 - [Zernio::CampaignSettlement](docs/CampaignSettlement.md)
 - [Zernio::CampaignSubmission](docs/CampaignSubmission.md)
 - [Zernio::CampaignSubmissionAuthenticity](docs/CampaignSubmissionAuthenticity.md)
 - [Zernio::CampaignSubmissionCounts](docs/CampaignSubmissionCounts.md)
 - [Zernio::CampaignSubmissionDetail](docs/CampaignSubmissionDetail.md)
 - [Zernio::CampaignSubmissionDetailAllOfSamples](docs/CampaignSubmissionDetailAllOfSamples.md)
 - [Zernio::CampaignSubmissionFlag](docs/CampaignSubmissionFlag.md)
 - [Zernio::CampaignSubmissionImpressions](docs/CampaignSubmissionImpressions.md)
 - [Zernio::CampaignSubmissionPost](docs/CampaignSubmissionPost.md)
 - [Zernio::CampaignSubmissionWindow](docs/CampaignSubmissionWindow.md)
 - [Zernio::CancelBroadcast200Response](docs/CancelBroadcast200Response.md)
 - [Zernio::CancelCommerceOrder200Response](docs/CancelCommerceOrder200Response.md)
 - [Zernio::CancelCommerceOrder202Response](docs/CancelCommerceOrder202Response.md)
 - [Zernio::CancelCommerceOrderRequest](docs/CancelCommerceOrderRequest.md)
 - [Zernio::CancelPhoneNumberPortIn200Response](docs/CancelPhoneNumberPortIn200Response.md)
 - [Zernio::ChangeCommerceCollectionChannels200Response](docs/ChangeCommerceCollectionChannels200Response.md)
 - [Zernio::ChangeCommerceCollectionProducts200Response](docs/ChangeCommerceCollectionProducts200Response.md)
 - [Zernio::ChangeCommerceCollectionProductsRequest](docs/ChangeCommerceCollectionProductsRequest.md)
 - [Zernio::ChangeCommerceInventoryRequest](docs/ChangeCommerceInventoryRequest.md)
 - [Zernio::ChangeCommerceInventoryRequestChangesInner](docs/ChangeCommerceInventoryRequestChangesInner.md)
 - [Zernio::ChangeCommerceProductChannels200Response](docs/ChangeCommerceProductChannels200Response.md)
 - [Zernio::ChangeCommerceProductChannelsRequest](docs/ChangeCommerceProductChannelsRequest.md)
 - [Zernio::ChangeCommerceProductState200Response](docs/ChangeCommerceProductState200Response.md)
 - [Zernio::ChangeCommerceProductState200ResponseFailedInner](docs/ChangeCommerceProductState200ResponseFailedInner.md)
 - [Zernio::ChangeCommerceProductStateRequest](docs/ChangeCommerceProductStateRequest.md)
 - [Zernio::ChangeCommerceProductTags200Response](docs/ChangeCommerceProductTags200Response.md)
 - [Zernio::ChangeCommerceProductTags200ResponseFailedInner](docs/ChangeCommerceProductTags200ResponseFailedInner.md)
 - [Zernio::ChangeCommerceProductTagsRequest](docs/ChangeCommerceProductTagsRequest.md)
 - [Zernio::ChangeManagedAdsContactEmail200Response](docs/ChangeManagedAdsContactEmail200Response.md)
 - [Zernio::ChangeManagedAdsContactEmailRequest](docs/ChangeManagedAdsContactEmailRequest.md)
 - [Zernio::ChannelPicker](docs/ChannelPicker.md)
 - [Zernio::ChannelPickerChannelsInner](docs/ChannelPickerChannelsInner.md)
 - [Zernio::ChannelPickerTeam](docs/ChannelPickerTeam.md)
 - [Zernio::ChannelType](docs/ChannelType.md)
 - [Zernio::CheckPartnershipApprovedCreators200Response](docs/CheckPartnershipApprovedCreators200Response.md)
 - [Zernio::CheckPartnershipApprovedCreators200ResponseCreatorsInner](docs/CheckPartnershipApprovedCreators200ResponseCreatorsInner.md)
 - [Zernio::CheckPhoneNumberAvailability200Response](docs/CheckPhoneNumberAvailability200Response.md)
 - [Zernio::CheckPhoneNumberAvailability200ResponseAreaAvailability](docs/CheckPhoneNumberAvailability200ResponseAreaAvailability.md)
 - [Zernio::CheckPhoneNumberAvailability200ResponseAreaAvailabilityInStockInner](docs/CheckPhoneNumberAvailability200ResponseAreaAvailabilityInStockInner.md)
 - [Zernio::CheckPhoneNumberAvailability200ResponseAreaAvailabilityOutOfStockInner](docs/CheckPhoneNumberAvailability200ResponseAreaAvailabilityOutOfStockInner.md)
 - [Zernio::CheckPhoneNumberAvailability200ResponseAreaAvailabilityPreOrderInner](docs/CheckPhoneNumberAvailability200ResponseAreaAvailabilityPreOrderInner.md)
 - [Zernio::CheckPhoneNumberAvailability200ResponseAreaOptionsInner](docs/CheckPhoneNumberAvailability200ResponseAreaOptionsInner.md)
 - [Zernio::CheckPhoneNumberAvailability200ResponseSoldOutAreasInner](docs/CheckPhoneNumberAvailability200ResponseSoldOutAreasInner.md)
 - [Zernio::CheckPhoneNumberPortability200Response](docs/CheckPhoneNumberPortability200Response.md)
 - [Zernio::CheckPhoneNumberPortability200ResponseResultsInner](docs/CheckPhoneNumberPortability200ResponseResultsInner.md)
 - [Zernio::CheckPhoneNumberPortabilityRequest](docs/CheckPhoneNumberPortabilityRequest.md)
 - [Zernio::CheckTrackingSiteTag200Response](docs/CheckTrackingSiteTag200Response.md)
 - [Zernio::CheckTrackingSiteTag200ResponseFailure](docs/CheckTrackingSiteTag200ResponseFailure.md)
 - [Zernio::CheckTrackingSiteTag200ResponsePublishedContainersInner](docs/CheckTrackingSiteTag200ResponsePublishedContainersInner.md)
 - [Zernio::CheckVerification200Response](docs/CheckVerification200Response.md)
 - [Zernio::CheckVerificationRequest](docs/CheckVerificationRequest.md)
 - [Zernio::CheckWhatsAppNumberAvailability200Response](docs/CheckWhatsAppNumberAvailability200Response.md)
 - [Zernio::CheckWhatsAppNumberAvailability200ResponseAreaAvailability](docs/CheckWhatsAppNumberAvailability200ResponseAreaAvailability.md)
 - [Zernio::CoexistenceHistorySync](docs/CoexistenceHistorySync.md)
 - [Zernio::CommentAttachment](docs/CommentAttachment.md)
 - [Zernio::CommentAutomationActions](docs/CommentAutomationActions.md)
 - [Zernio::CommentAutomationAudience](docs/CommentAutomationAudience.md)
 - [Zernio::CommentAutomationCheck](docs/CommentAutomationCheck.md)
 - [Zernio::CommentAutomationDefinition](docs/CommentAutomationDefinition.md)
 - [Zernio::CommentAutomationDefinitionGraph](docs/CommentAutomationDefinitionGraph.md)
 - [Zernio::CommentAutomationDefinitionGraphEdgesInner](docs/CommentAutomationDefinitionGraphEdgesInner.md)
 - [Zernio::CommentAutomationDefinitionGraphNodesInner](docs/CommentAutomationDefinitionGraphNodesInner.md)
 - [Zernio::CommentAutomationDefinitionLimits](docs/CommentAutomationDefinitionLimits.md)
 - [Zernio::CommentAutomationDefinitionLimitsRepeat](docs/CommentAutomationDefinitionLimitsRepeat.md)
 - [Zernio::CommentAutomationDefinitionOrTriggersInner](docs/CommentAutomationDefinitionOrTriggersInner.md)
 - [Zernio::CommentAutomationDefinitionTrigger](docs/CommentAutomationDefinitionTrigger.md)
 - [Zernio::CommentAutomationDmMedia](docs/CommentAutomationDmMedia.md)
 - [Zernio::CommentAutomationFilter](docs/CommentAutomationFilter.md)
 - [Zernio::CommentAutomationFilterLeft](docs/CommentAutomationFilterLeft.md)
 - [Zernio::CommentAutomationFilterRight](docs/CommentAutomationFilterRight.md)
 - [Zernio::CommentAutomationFollowGate](docs/CommentAutomationFollowGate.md)
 - [Zernio::CommentAutomationLog](docs/CommentAutomationLog.md)
 - [Zernio::CommentAutomationLogPlatformError](docs/CommentAutomationLogPlatformError.md)
 - [Zernio::CommentAutomationQuickReply](docs/CommentAutomationQuickReply.md)
 - [Zernio::CommentAutomationRepeatPolicy](docs/CommentAutomationRepeatPolicy.md)
 - [Zernio::CommentAutomationSendCheckoutAction](docs/CommentAutomationSendCheckoutAction.md)
 - [Zernio::CommentAutomationStats](docs/CommentAutomationStats.md)
 - [Zernio::CommentAutomationTemplate](docs/CommentAutomationTemplate.md)
 - [Zernio::CommentAutomationTemplateElement](docs/CommentAutomationTemplateElement.md)
 - [Zernio::CommentAutomationTemplateElementButtonsInner](docs/CommentAutomationTemplateElementButtonsInner.md)
 - [Zernio::CommerceAddress](docs/CommerceAddress.md)
 - [Zernio::CommerceCapability](docs/CommerceCapability.md)
 - [Zernio::CommerceCatalogSync](docs/CommerceCatalogSync.md)
 - [Zernio::CommerceChannel](docs/CommerceChannel.md)
 - [Zernio::CommerceCollection](docs/CommerceCollection.md)
 - [Zernio::CommerceCustomer](docs/CommerceCustomer.md)
 - [Zernio::CommerceDiscount](docs/CommerceDiscount.md)
 - [Zernio::CommerceDiscountAppliesTo](docs/CommerceDiscountAppliesTo.md)
 - [Zernio::CommerceDiscountMinimum](docs/CommerceDiscountMinimum.md)
 - [Zernio::CommerceDiscountValue](docs/CommerceDiscountValue.md)
 - [Zernio::CommerceDiscountValueOneOf](docs/CommerceDiscountValueOneOf.md)
 - [Zernio::CommerceDiscountValueOneOf1](docs/CommerceDiscountValueOneOf1.md)
 - [Zernio::CommerceDraftOrder](docs/CommerceDraftOrder.md)
 - [Zernio::CommerceDraftOrderLineItemsInner](docs/CommerceDraftOrderLineItemsInner.md)
 - [Zernio::CommerceImage](docs/CommerceImage.md)
 - [Zernio::CommerceInventoryItem](docs/CommerceInventoryItem.md)
 - [Zernio::CommerceInventoryItemLevelsInner](docs/CommerceInventoryItemLevelsInner.md)
 - [Zernio::CommerceLocation](docs/CommerceLocation.md)
 - [Zernio::CommerceLocationAddress](docs/CommerceLocationAddress.md)
 - [Zernio::CommerceMarket](docs/CommerceMarket.md)
 - [Zernio::CommerceMenu](docs/CommerceMenu.md)
 - [Zernio::CommerceMenuItem](docs/CommerceMenuItem.md)
 - [Zernio::CommerceMenuItemInput](docs/CommerceMenuItemInput.md)
 - [Zernio::CommerceMessageRef](docs/CommerceMessageRef.md)
 - [Zernio::CommerceMessageRefOneOf](docs/CommerceMessageRefOneOf.md)
 - [Zernio::CommerceMessageRefOneOf1](docs/CommerceMessageRefOneOf1.md)
 - [Zernio::CommerceMessageRefOneOf2](docs/CommerceMessageRefOneOf2.md)
 - [Zernio::CommerceMetafield](docs/CommerceMetafield.md)
 - [Zernio::CommerceMetaobject](docs/CommerceMetaobject.md)
 - [Zernio::CommerceMetaobjectDefinition](docs/CommerceMetaobjectDefinition.md)
 - [Zernio::CommerceMetaobjectDefinitionFieldsInner](docs/CommerceMetaobjectDefinitionFieldsInner.md)
 - [Zernio::CommerceMetaobjectFieldsInner](docs/CommerceMetaobjectFieldsInner.md)
 - [Zernio::CommerceMoney](docs/CommerceMoney.md)
 - [Zernio::CommerceOrder](docs/CommerceOrder.md)
 - [Zernio::CommerceOrderAttribution](docs/CommerceOrderAttribution.md)
 - [Zernio::CommerceOrderChargeLine](docs/CommerceOrderChargeLine.md)
 - [Zernio::CommerceOrderCustomer](docs/CommerceOrderCustomer.md)
 - [Zernio::CommerceOrderEditPreview](docs/CommerceOrderEditPreview.md)
 - [Zernio::CommerceOrderEditPreviewLineItemsInner](docs/CommerceOrderEditPreviewLineItemsInner.md)
 - [Zernio::CommerceOrderFulfillmentsInner](docs/CommerceOrderFulfillmentsInner.md)
 - [Zernio::CommerceOrderLineItemsInner](docs/CommerceOrderLineItemsInner.md)
 - [Zernio::CommerceOrderRefund](docs/CommerceOrderRefund.md)
 - [Zernio::CommerceOrderRefundLineItemsInner](docs/CommerceOrderRefundLineItemsInner.md)
 - [Zernio::CommerceOrderStatus](docs/CommerceOrderStatus.md)
 - [Zernio::CommerceOrderVisit](docs/CommerceOrderVisit.md)
 - [Zernio::CommerceOrderVisitUtm](docs/CommerceOrderVisitUtm.md)
 - [Zernio::CommercePage](docs/CommercePage.md)
 - [Zernio::CommercePriceList](docs/CommercePriceList.md)
 - [Zernio::CommerceProduct](docs/CommerceProduct.md)
 - [Zernio::CommerceProductStatus](docs/CommerceProductStatus.md)
 - [Zernio::CommerceRedirect](docs/CommerceRedirect.md)
 - [Zernio::CommerceRefundPreview](docs/CommerceRefundPreview.md)
 - [Zernio::CommerceRefundPreviewLineItemsInner](docs/CommerceRefundPreviewLineItemsInner.md)
 - [Zernio::CommerceRefundPreviewTransactionsInner](docs/CommerceRefundPreviewTransactionsInner.md)
 - [Zernio::CommerceRefundRequest](docs/CommerceRefundRequest.md)
 - [Zernio::CommerceRefundRequestLineItemsInner](docs/CommerceRefundRequestLineItemsInner.md)
 - [Zernio::CommerceRefundRequestShipping](docs/CommerceRefundRequestShipping.md)
 - [Zernio::CommerceRefundRequestShippingOneOf](docs/CommerceRefundRequestShippingOneOf.md)
 - [Zernio::CommerceRefundRequestShippingOneOf1](docs/CommerceRefundRequestShippingOneOf1.md)
 - [Zernio::CommerceStore](docs/CommerceStore.md)
 - [Zernio::CommerceTaxLine](docs/CommerceTaxLine.md)
 - [Zernio::CommerceVariant](docs/CommerceVariant.md)
 - [Zernio::CompleteGoogleBusinessVerificationRequest](docs/CompleteGoogleBusinessVerificationRequest.md)
 - [Zernio::CompleteTelegramConnect200Response](docs/CompleteTelegramConnect200Response.md)
 - [Zernio::CompleteWhatsAppPhoneSelection200Response](docs/CompleteWhatsAppPhoneSelection200Response.md)
 - [Zernio::CompleteWhatsAppPhoneSelection200ResponseAccount](docs/CompleteWhatsAppPhoneSelection200ResponseAccount.md)
 - [Zernio::CompleteWhatsAppPhoneSelectionRequest](docs/CompleteWhatsAppPhoneSelectionRequest.md)
 - [Zernio::ConfigureTikTokAdsBrandIdentity200Response](docs/ConfigureTikTokAdsBrandIdentity200Response.md)
 - [Zernio::ConfigureTikTokAdsBrandIdentityRequest](docs/ConfigureTikTokAdsBrandIdentityRequest.md)
 - [Zernio::ConfirmBrandedCallingAuthorizerEmailRequest](docs/ConfirmBrandedCallingAuthorizerEmailRequest.md)
 - [Zernio::ConnectAdRollAdsCredentials200Response](docs/ConnectAdRollAdsCredentials200Response.md)
 - [Zernio::ConnectAdRollAdsCredentialsRequest](docs/ConnectAdRollAdsCredentialsRequest.md)
 - [Zernio::ConnectAds200Response](docs/ConnectAds200Response.md)
 - [Zernio::ConnectAds200ResponseOneOf](docs/ConnectAds200ResponseOneOf.md)
 - [Zernio::ConnectAds200ResponseOneOf1](docs/ConnectAds200ResponseOneOf1.md)
 - [Zernio::ConnectAppLovinAdsCredentials200Response](docs/ConnectAppLovinAdsCredentials200Response.md)
 - [Zernio::ConnectAppLovinAdsCredentialsRequest](docs/ConnectAppLovinAdsCredentialsRequest.md)
 - [Zernio::ConnectAttentiveCredentials200Response](docs/ConnectAttentiveCredentials200Response.md)
 - [Zernio::ConnectAttentiveCredentialsRequest](docs/ConnectAttentiveCredentialsRequest.md)
 - [Zernio::ConnectAwinCredentials200Response](docs/ConnectAwinCredentials200Response.md)
 - [Zernio::ConnectAwinCredentialsRequest](docs/ConnectAwinCredentialsRequest.md)
 - [Zernio::ConnectBlueskyCredentials200Response](docs/ConnectBlueskyCredentials200Response.md)
 - [Zernio::ConnectBlueskyCredentialsRequest](docs/ConnectBlueskyCredentialsRequest.md)
 - [Zernio::ConnectChargebeeCredentials200Response](docs/ConnectChargebeeCredentials200Response.md)
 - [Zernio::ConnectChargebeeCredentialsRequest](docs/ConnectChargebeeCredentialsRequest.md)
 - [Zernio::ConnectCriteoAdsCredentials200Response](docs/ConnectCriteoAdsCredentials200Response.md)
 - [Zernio::ConnectCriteoAdsCredentialsRequest](docs/ConnectCriteoAdsCredentialsRequest.md)
 - [Zernio::ConnectCustomDomain](docs/ConnectCustomDomain.md)
 - [Zernio::ConnectCustomDomainRecordsInner](docs/ConnectCustomDomainRecordsInner.md)
 - [Zernio::ConnectCustomEndpointCredentials200Response](docs/ConnectCustomEndpointCredentials200Response.md)
 - [Zernio::ConnectCustomEndpointCredentialsRequest](docs/ConnectCustomEndpointCredentialsRequest.md)
 - [Zernio::ConnectDiscordChannelRequest](docs/ConnectDiscordChannelRequest.md)
 - [Zernio::ConnectHandoff](docs/ConnectHandoff.md)
 - [Zernio::ConnectHandoffAccountsInner](docs/ConnectHandoffAccountsInner.md)
 - [Zernio::ConnectHandoffError](docs/ConnectHandoffError.md)
 - [Zernio::ConnectHandoffLink](docs/ConnectHandoffLink.md)
 - [Zernio::ConnectImpactCredentials200Response](docs/ConnectImpactCredentials200Response.md)
 - [Zernio::ConnectImpactCredentialsRequest](docs/ConnectImpactCredentialsRequest.md)
 - [Zernio::ConnectKlaviyoCredentials200Response](docs/ConnectKlaviyoCredentials200Response.md)
 - [Zernio::ConnectKlaviyoCredentialsRequest](docs/ConnectKlaviyoCredentialsRequest.md)
 - [Zernio::ConnectLineCredentials200Response](docs/ConnectLineCredentials200Response.md)
 - [Zernio::ConnectLineCredentials200ResponseWebhook](docs/ConnectLineCredentials200ResponseWebhook.md)
 - [Zernio::ConnectLineCredentialsRequest](docs/ConnectLineCredentialsRequest.md)
 - [Zernio::ConnectMailchimpCredentials200Response](docs/ConnectMailchimpCredentials200Response.md)
 - [Zernio::ConnectMailchimpCredentialsRequest](docs/ConnectMailchimpCredentialsRequest.md)
 - [Zernio::ConnectManagedAdAccountConversions200Response](docs/ConnectManagedAdAccountConversions200Response.md)
 - [Zernio::ConnectManagedAdAccountPage200Response](docs/ConnectManagedAdAccountPage200Response.md)
 - [Zernio::ConnectManagedAdAccountPageRequest](docs/ConnectManagedAdAccountPageRequest.md)
 - [Zernio::ConnectNextdoorAdsCredentials200Response](docs/ConnectNextdoorAdsCredentials200Response.md)
 - [Zernio::ConnectNextdoorAdsCredentialsRequest](docs/ConnectNextdoorAdsCredentialsRequest.md)
 - [Zernio::ConnectOpenAIAdsCredentials200Response](docs/ConnectOpenAIAdsCredentials200Response.md)
 - [Zernio::ConnectOpenAIAdsCredentialsRequest](docs/ConnectOpenAIAdsCredentialsRequest.md)
 - [Zernio::ConnectOutbrainAdsCredentials200Response](docs/ConnectOutbrainAdsCredentials200Response.md)
 - [Zernio::ConnectOutbrainAdsCredentialsRequest](docs/ConnectOutbrainAdsCredentialsRequest.md)
 - [Zernio::ConnectPaddleCredentials200Response](docs/ConnectPaddleCredentials200Response.md)
 - [Zernio::ConnectPaddleCredentialsRequest](docs/ConnectPaddleCredentialsRequest.md)
 - [Zernio::ConnectQuoraAdsCredentials200Response](docs/ConnectQuoraAdsCredentials200Response.md)
 - [Zernio::ConnectQuoraAdsCredentialsRequest](docs/ConnectQuoraAdsCredentialsRequest.md)
 - [Zernio::ConnectShopifyWithToken200Response](docs/ConnectShopifyWithToken200Response.md)
 - [Zernio::ConnectShopifyWithToken200ResponseAccount](docs/ConnectShopifyWithToken200ResponseAccount.md)
 - [Zernio::ConnectShopifyWithTokenRequest](docs/ConnectShopifyWithTokenRequest.md)
 - [Zernio::ConnectSlackChannelRequest](docs/ConnectSlackChannelRequest.md)
 - [Zernio::ConnectSnapchatAdsCredentials200Response](docs/ConnectSnapchatAdsCredentials200Response.md)
 - [Zernio::ConnectSnapchatAdsCredentialsRequest](docs/ConnectSnapchatAdsCredentialsRequest.md)
 - [Zernio::ConnectSpotifyAdsCredentials200Response](docs/ConnectSpotifyAdsCredentials200Response.md)
 - [Zernio::ConnectSpotifyAdsCredentialsRequest](docs/ConnectSpotifyAdsCredentialsRequest.md)
 - [Zernio::ConnectTaboolaAdsCredentials200Response](docs/ConnectTaboolaAdsCredentials200Response.md)
 - [Zernio::ConnectTaboolaAdsCredentialsRequest](docs/ConnectTaboolaAdsCredentialsRequest.md)
 - [Zernio::ConnectTradeDeskAdsCredentials200Response](docs/ConnectTradeDeskAdsCredentials200Response.md)
 - [Zernio::ConnectTradeDeskAdsCredentialsRequest](docs/ConnectTradeDeskAdsCredentialsRequest.md)
 - [Zernio::ConnectTradeDeskAdsPartner200Response](docs/ConnectTradeDeskAdsPartner200Response.md)
 - [Zernio::ConnectTradeDeskAdsPartner200ResponseAdvertisersInner](docs/ConnectTradeDeskAdsPartner200ResponseAdvertisersInner.md)
 - [Zernio::ConnectTradeDeskAdsPartnerRequest](docs/ConnectTradeDeskAdsPartnerRequest.md)
 - [Zernio::ConnectWebflowWithSiteToken200Response](docs/ConnectWebflowWithSiteToken200Response.md)
 - [Zernio::ConnectWebflowWithSiteToken200ResponseAccount](docs/ConnectWebflowWithSiteToken200ResponseAccount.md)
 - [Zernio::ConnectWebflowWithSiteTokenRequest](docs/ConnectWebflowWithSiteTokenRequest.md)
 - [Zernio::ConnectWechatCredentials200Response](docs/ConnectWechatCredentials200Response.md)
 - [Zernio::ConnectWechatCredentials200ResponseServer](docs/ConnectWechatCredentials200ResponseServer.md)
 - [Zernio::ConnectWechatCredentialsRequest](docs/ConnectWechatCredentialsRequest.md)
 - [Zernio::ConnectWelcomeScreen](docs/ConnectWelcomeScreen.md)
 - [Zernio::ConnectWhatsAppCredentials200Response](docs/ConnectWhatsAppCredentials200Response.md)
 - [Zernio::ConnectWhatsAppCredentials200ResponseAccount](docs/ConnectWhatsAppCredentials200ResponseAccount.md)
 - [Zernio::ConnectWhatsAppCredentialsRequest](docs/ConnectWhatsAppCredentialsRequest.md)
 - [Zernio::ConnectWhatsAppEmbeddedSignup200Response](docs/ConnectWhatsAppEmbeddedSignup200Response.md)
 - [Zernio::ConnectWhatsAppEmbeddedSignup200ResponseAccount](docs/ConnectWhatsAppEmbeddedSignup200ResponseAccount.md)
 - [Zernio::ConnectWhatsAppEmbeddedSignupRequest](docs/ConnectWhatsAppEmbeddedSignupRequest.md)
 - [Zernio::ConnectWhopAdsCredentials200Response](docs/ConnectWhopAdsCredentials200Response.md)
 - [Zernio::ConnectWhopAdsCredentialsRequest](docs/ConnectWhopAdsCredentialsRequest.md)
 - [Zernio::ConnectWordPressWithApplicationPassword200Response](docs/ConnectWordPressWithApplicationPassword200Response.md)
 - [Zernio::ConnectWordPressWithApplicationPassword200ResponseAccount](docs/ConnectWordPressWithApplicationPassword200ResponseAccount.md)
 - [Zernio::ConnectWordPressWithApplicationPasswordRequest](docs/ConnectWordPressWithApplicationPasswordRequest.md)
 - [Zernio::Connected](docs/Connected.md)
 - [Zernio::ConnectedAccount](docs/ConnectedAccount.md)
 - [Zernio::ConnectedApp](docs/ConnectedApp.md)
 - [Zernio::ConnectedMessagingAccount](docs/ConnectedMessagingAccount.md)
 - [Zernio::ConnectedStore](docs/ConnectedStore.md)
 - [Zernio::ConsentDrop](docs/ConsentDrop.md)
 - [Zernio::ContentRetentionResponse](docs/ContentRetentionResponse.md)
 - [Zernio::ConversationAdAttribution](docs/ConversationAdAttribution.md)
 - [Zernio::ConversionAction](docs/ConversionAction.md)
 - [Zernio::ConversionActionTagSnippetsInner](docs/ConversionActionTagSnippetsInner.md)
 - [Zernio::ConversionAuditAnswer](docs/ConversionAuditAnswer.md)
 - [Zernio::ConversionAuditAnswerNetworksInner](docs/ConversionAuditAnswerNetworksInner.md)
 - [Zernio::ConversionAuditAnswerPublicReport](docs/ConversionAuditAnswerPublicReport.md)
 - [Zernio::ConversionAuditAnswerTopFixesInner](docs/ConversionAuditAnswerTopFixesInner.md)
 - [Zernio::ConversionAuditMonitor](docs/ConversionAuditMonitor.md)
 - [Zernio::ConversionAuditMonitorAnswer](docs/ConversionAuditMonitorAnswer.md)
 - [Zernio::ConversionAuditMonitorScoreHistoryInner](docs/ConversionAuditMonitorScoreHistoryInner.md)
 - [Zernio::ConversionAuditReport](docs/ConversionAuditReport.md)
 - [Zernio::ConversionAuditReportChecksInner](docs/ConversionAuditReportChecksInner.md)
 - [Zernio::ConversionAuditReportChecksInnerVerify](docs/ConversionAuditReportChecksInnerVerify.md)
 - [Zernio::ConversionAuditReportConsent](docs/ConversionAuditReportConsent.md)
 - [Zernio::ConversionAuditReportConsentScan](docs/ConversionAuditReportConsentScan.md)
 - [Zernio::ConversionAuditReportOtherNetworksInner](docs/ConversionAuditReportOtherNetworksInner.md)
 - [Zernio::ConversionAuditReportPlatformsInner](docs/ConversionAuditReportPlatformsInner.md)
 - [Zernio::ConversionAuditReportScoreRange](docs/ConversionAuditReportScoreRange.md)
 - [Zernio::ConversionAuditReportServerSide](docs/ConversionAuditReportServerSide.md)
 - [Zernio::ConversionAuditReportServerSideSignalsInner](docs/ConversionAuditReportServerSideSignalsInner.md)
 - [Zernio::ConversionDestination](docs/ConversionDestination.md)
 - [Zernio::ConversionEvent](docs/ConversionEvent.md)
 - [Zernio::ConversionEventCampaign](docs/ConversionEventCampaign.md)
 - [Zernio::ConversionEventItemsInner](docs/ConversionEventItemsInner.md)
 - [Zernio::ConversionEventMessaging](docs/ConversionEventMessaging.md)
 - [Zernio::ConversionEventUser](docs/ConversionEventUser.md)
 - [Zernio::ConversionEventUserClickIds](docs/ConversionEventUserClickIds.md)
 - [Zernio::CountLeads200Response](docs/CountLeads200Response.md)
 - [Zernio::CountLeads200ResponseCounts](docs/CountLeads200ResponseCounts.md)
 - [Zernio::CreateAccountGroup201Response](docs/CreateAccountGroup201Response.md)
 - [Zernio::CreateAccountGroup201ResponseGroup](docs/CreateAccountGroup201ResponseGroup.md)
 - [Zernio::CreateAccountGroupRequest](docs/CreateAccountGroupRequest.md)
 - [Zernio::CreateAdAccount200Response](docs/CreateAdAccount200Response.md)
 - [Zernio::CreateAdAccount201Response](docs/CreateAdAccount201Response.md)
 - [Zernio::CreateAdAccountRequest](docs/CreateAdAccountRequest.md)
 - [Zernio::CreateAdAudience201Response](docs/CreateAdAudience201Response.md)
 - [Zernio::CreateAdAudienceRequest](docs/CreateAdAudienceRequest.md)
 - [Zernio::CreateAdCampaign200Response](docs/CreateAdCampaign200Response.md)
 - [Zernio::CreateAdCampaign201Response](docs/CreateAdCampaign201Response.md)
 - [Zernio::CreateAdCampaignRequest](docs/CreateAdCampaignRequest.md)
 - [Zernio::CreateAdCampaignRequestMetrosInner](docs/CreateAdCampaignRequestMetrosInner.md)
 - [Zernio::CreateAdCampaignRequestPlatformSpecificData](docs/CreateAdCampaignRequestPlatformSpecificData.md)
 - [Zernio::CreateAdCampaignRequestRegionsInner](docs/CreateAdCampaignRequestRegionsInner.md)
 - [Zernio::CreateAdCatalog201Response](docs/CreateAdCatalog201Response.md)
 - [Zernio::CreateAdCatalogFeed201Response](docs/CreateAdCatalogFeed201Response.md)
 - [Zernio::CreateAdCatalogFeedRequest](docs/CreateAdCatalogFeedRequest.md)
 - [Zernio::CreateAdCatalogFeedRequestSchedule](docs/CreateAdCatalogFeedRequestSchedule.md)
 - [Zernio::CreateAdCatalogFeedUpload202Response](docs/CreateAdCatalogFeedUpload202Response.md)
 - [Zernio::CreateAdCatalogFeedUploadRequest](docs/CreateAdCatalogFeedUploadRequest.md)
 - [Zernio::CreateAdCatalogProduct201Response](docs/CreateAdCatalogProduct201Response.md)
 - [Zernio::CreateAdCatalogProductRequest](docs/CreateAdCatalogProductRequest.md)
 - [Zernio::CreateAdCatalogProductRequestProduct](docs/CreateAdCatalogProductRequestProduct.md)
 - [Zernio::CreateAdCatalogProductSet201Response](docs/CreateAdCatalogProductSet201Response.md)
 - [Zernio::CreateAdCatalogProductSetRequest](docs/CreateAdCatalogProductSetRequest.md)
 - [Zernio::CreateAdCatalogRequest](docs/CreateAdCatalogRequest.md)
 - [Zernio::CreateAdConversionDestination201Response](docs/CreateAdConversionDestination201Response.md)
 - [Zernio::CreateAdConversionDestinationRequest](docs/CreateAdConversionDestinationRequest.md)
 - [Zernio::CreateAdConversionDestinationRequestValue](docs/CreateAdConversionDestinationRequestValue.md)
 - [Zernio::CreateAdCreative201Response](docs/CreateAdCreative201Response.md)
 - [Zernio::CreateAdCreativeRequest](docs/CreateAdCreativeRequest.md)
 - [Zernio::CreateAdCreativeRequestCarouselCardsInner](docs/CreateAdCreativeRequestCarouselCardsInner.md)
 - [Zernio::CreateAdCustomConversionRequest](docs/CreateAdCustomConversionRequest.md)
 - [Zernio::CreateAdInsightsReport202Response](docs/CreateAdInsightsReport202Response.md)
 - [Zernio::CreateAdInsightsReportRequest](docs/CreateAdInsightsReportRequest.md)
 - [Zernio::CreateAdInsightsReportRequestFilteringInner](docs/CreateAdInsightsReportRequestFilteringInner.md)
 - [Zernio::CreateAdInsightsReportRequestTimeIncrement](docs/CreateAdInsightsReportRequestTimeIncrement.md)
 - [Zernio::CreateAdLabel201Response](docs/CreateAdLabel201Response.md)
 - [Zernio::CreateAdLabelRequest](docs/CreateAdLabelRequest.md)
 - [Zernio::CreateAdNegativeKeywordList201Response](docs/CreateAdNegativeKeywordList201Response.md)
 - [Zernio::CreateAdNegativeKeywordListRequest](docs/CreateAdNegativeKeywordListRequest.md)
 - [Zernio::CreateAdRule201Response](docs/CreateAdRule201Response.md)
 - [Zernio::CreateAdRuleRequest](docs/CreateAdRuleRequest.md)
 - [Zernio::CreateAdSet201Response](docs/CreateAdSet201Response.md)
 - [Zernio::CreateAdSetRequest](docs/CreateAdSetRequest.md)
 - [Zernio::CreateAdSetRequestPromotedObject](docs/CreateAdSetRequestPromotedObject.md)
 - [Zernio::CreateApiKey201Response](docs/CreateApiKey201Response.md)
 - [Zernio::CreateApiKeyRequest](docs/CreateApiKeyRequest.md)
 - [Zernio::CreateAutomation201Response](docs/CreateAutomation201Response.md)
 - [Zernio::CreateAutomationRequest](docs/CreateAutomationRequest.md)
 - [Zernio::CreateAutomationTemplate201Response](docs/CreateAutomationTemplate201Response.md)
 - [Zernio::CreateAutomationTemplateRequest](docs/CreateAutomationTemplateRequest.md)
 - [Zernio::CreateBidStrategy201Response](docs/CreateBidStrategy201Response.md)
 - [Zernio::CreateBidStrategy201ResponseStrategy](docs/CreateBidStrategy201ResponseStrategy.md)
 - [Zernio::CreateBidStrategyRequest](docs/CreateBidStrategyRequest.md)
 - [Zernio::CreateBlog201Response](docs/CreateBlog201Response.md)
 - [Zernio::CreateBlogArticle201Response](docs/CreateBlogArticle201Response.md)
 - [Zernio::CreateBlogArticleRequest](docs/CreateBlogArticleRequest.md)
 - [Zernio::CreateBlogArticleRequestImage](docs/CreateBlogArticleRequestImage.md)
 - [Zernio::CreateBlogArticleRequestSeo](docs/CreateBlogArticleRequestSeo.md)
 - [Zernio::CreateBlogRequest](docs/CreateBlogRequest.md)
 - [Zernio::CreateBrandedCallingEnterpriseRequest](docs/CreateBrandedCallingEnterpriseRequest.md)
 - [Zernio::CreateBrandedCallingIdentityRequest](docs/CreateBrandedCallingIdentityRequest.md)
 - [Zernio::CreateBrandedCallingIdentityRequestAuthorizer](docs/CreateBrandedCallingIdentityRequestAuthorizer.md)
 - [Zernio::CreateBroadcast200Response](docs/CreateBroadcast200Response.md)
 - [Zernio::CreateBroadcast200ResponseBroadcast](docs/CreateBroadcast200ResponseBroadcast.md)
 - [Zernio::CreateBroadcastRequest](docs/CreateBroadcastRequest.md)
 - [Zernio::CreateBroadcastRequestMessage](docs/CreateBroadcastRequestMessage.md)
 - [Zernio::CreateBroadcastRequestMessageAttachmentsInner](docs/CreateBroadcastRequestMessageAttachmentsInner.md)
 - [Zernio::CreateBroadcastRequestSegmentFilters](docs/CreateBroadcastRequestSegmentFilters.md)
 - [Zernio::CreateBroadcastRequestTemplate](docs/CreateBroadcastRequestTemplate.md)
 - [Zernio::CreateBroadcastRequestTemplateVariableMappingValue](docs/CreateBroadcastRequestTemplateVariableMappingValue.md)
 - [Zernio::CreateCalendarEvent201Response](docs/CreateCalendarEvent201Response.md)
 - [Zernio::CreateCalendarEventRequest](docs/CreateCalendarEventRequest.md)
 - [Zernio::CreateCallAdRequest](docs/CreateCallAdRequest.md)
 - [Zernio::CreateCampaignAdjustment201Response](docs/CreateCampaignAdjustment201Response.md)
 - [Zernio::CreateCampaignAdjustmentRequest](docs/CreateCampaignAdjustmentRequest.md)
 - [Zernio::CreateCampaignInviteLink201Response](docs/CreateCampaignInviteLink201Response.md)
 - [Zernio::CreateCampaignParticipant201Response](docs/CreateCampaignParticipant201Response.md)
 - [Zernio::CreateCampaignParticipantRequest](docs/CreateCampaignParticipantRequest.md)
 - [Zernio::CreateCampaignPayoutBatch201Response](docs/CreateCampaignPayoutBatch201Response.md)
 - [Zernio::CreateCampaignPayoutBatch201ResponsePayment](docs/CreateCampaignPayoutBatch201ResponsePayment.md)
 - [Zernio::CreateCampaignPayoutBatchRequest](docs/CreateCampaignPayoutBatchRequest.md)
 - [Zernio::CreateCommentAutomation200Response](docs/CreateCommentAutomation200Response.md)
 - [Zernio::CreateCommentAutomation200ResponseAutomation](docs/CreateCommentAutomation200ResponseAutomation.md)
 - [Zernio::CreateCommentAutomation409Response](docs/CreateCommentAutomation409Response.md)
 - [Zernio::CreateCommentAutomation409ResponseAllOfDetails](docs/CreateCommentAutomation409ResponseAllOfDetails.md)
 - [Zernio::CreateCommentAutomationRequest](docs/CreateCommentAutomationRequest.md)
 - [Zernio::CreateCommerceCatalogSync202Response](docs/CreateCommerceCatalogSync202Response.md)
 - [Zernio::CreateCommerceCatalogSyncRequest](docs/CreateCommerceCatalogSyncRequest.md)
 - [Zernio::CreateCommerceCollection201Response](docs/CreateCommerceCollection201Response.md)
 - [Zernio::CreateCommerceCollectionRequest](docs/CreateCommerceCollectionRequest.md)
 - [Zernio::CreateCommerceDiscount201Response](docs/CreateCommerceDiscount201Response.md)
 - [Zernio::CreateCommerceDiscountRequest](docs/CreateCommerceDiscountRequest.md)
 - [Zernio::CreateCommerceDraftOrder201Response](docs/CreateCommerceDraftOrder201Response.md)
 - [Zernio::CreateCommerceDraftOrderRequest](docs/CreateCommerceDraftOrderRequest.md)
 - [Zernio::CreateCommerceDraftOrderRequestDiscount](docs/CreateCommerceDraftOrderRequestDiscount.md)
 - [Zernio::CreateCommerceDraftOrderRequestLineItemsInner](docs/CreateCommerceDraftOrderRequestLineItemsInner.md)
 - [Zernio::CreateCommerceDraftOrderRequestShipping](docs/CreateCommerceDraftOrderRequestShipping.md)
 - [Zernio::CreateCommerceDraftOrderRequestShippingAddress](docs/CreateCommerceDraftOrderRequestShippingAddress.md)
 - [Zernio::CreateCommerceMenu201Response](docs/CreateCommerceMenu201Response.md)
 - [Zernio::CreateCommerceMenuRequest](docs/CreateCommerceMenuRequest.md)
 - [Zernio::CreateCommerceMetaobject201Response](docs/CreateCommerceMetaobject201Response.md)
 - [Zernio::CreateCommerceMetaobjectRequest](docs/CreateCommerceMetaobjectRequest.md)
 - [Zernio::CreateCommerceOrderEdit200Response](docs/CreateCommerceOrderEdit200Response.md)
 - [Zernio::CreateCommerceOrderEditRequest](docs/CreateCommerceOrderEditRequest.md)
 - [Zernio::CreateCommerceOrderEditRequestAddInner](docs/CreateCommerceOrderEditRequestAddInner.md)
 - [Zernio::CreateCommerceOrderEditRequestQuantitiesInner](docs/CreateCommerceOrderEditRequestQuantitiesInner.md)
 - [Zernio::CreateCommercePage201Response](docs/CreateCommercePage201Response.md)
 - [Zernio::CreateCommercePageRequest](docs/CreateCommercePageRequest.md)
 - [Zernio::CreateCommerceProduct201Response](docs/CreateCommerceProduct201Response.md)
 - [Zernio::CreateCommerceProductOptionsRequest](docs/CreateCommerceProductOptionsRequest.md)
 - [Zernio::CreateCommerceProductRequest](docs/CreateCommerceProductRequest.md)
 - [Zernio::CreateCommerceProductRequestImagesInner](docs/CreateCommerceProductRequestImagesInner.md)
 - [Zernio::CreateCommerceProductRequestOptionsInner](docs/CreateCommerceProductRequestOptionsInner.md)
 - [Zernio::CreateCommerceProductRequestSeo](docs/CreateCommerceProductRequestSeo.md)
 - [Zernio::CreateCommerceProductRequestVariantsInner](docs/CreateCommerceProductRequestVariantsInner.md)
 - [Zernio::CreateCommerceProductRequestVariantsInnerCompareAtPrice](docs/CreateCommerceProductRequestVariantsInnerCompareAtPrice.md)
 - [Zernio::CreateCommerceProductRequestVariantsInnerOptionsInner](docs/CreateCommerceProductRequestVariantsInnerOptionsInner.md)
 - [Zernio::CreateCommerceProductRequestVariantsInnerPrice](docs/CreateCommerceProductRequestVariantsInnerPrice.md)
 - [Zernio::CreateCommerceProductVariantsRequest](docs/CreateCommerceProductVariantsRequest.md)
 - [Zernio::CreateCommerceProductVariantsRequestVariantsInner](docs/CreateCommerceProductVariantsRequestVariantsInner.md)
 - [Zernio::CreateCommerceProductVariantsRequestVariantsInnerOptionsInner](docs/CreateCommerceProductVariantsRequestVariantsInnerOptionsInner.md)
 - [Zernio::CreateCommerceRedirect201Response](docs/CreateCommerceRedirect201Response.md)
 - [Zernio::CreateCommerceRedirectRequest](docs/CreateCommerceRedirectRequest.md)
 - [Zernio::CreateCommerceRefund200Response](docs/CreateCommerceRefund200Response.md)
 - [Zernio::CreateCommerceRefund201Response](docs/CreateCommerceRefund201Response.md)
 - [Zernio::CreateCommerceRefundRequest](docs/CreateCommerceRefundRequest.md)
 - [Zernio::CreateConnectCustomDomain201Response](docs/CreateConnectCustomDomain201Response.md)
 - [Zernio::CreateConnectCustomDomainRequest](docs/CreateConnectCustomDomainRequest.md)
 - [Zernio::CreateContact200Response](docs/CreateContact200Response.md)
 - [Zernio::CreateContact200ResponseChannel](docs/CreateContact200ResponseChannel.md)
 - [Zernio::CreateContact200ResponseContact](docs/CreateContact200ResponseContact.md)
 - [Zernio::CreateContactRequest](docs/CreateContactRequest.md)
 - [Zernio::CreateConversionAction201Response](docs/CreateConversionAction201Response.md)
 - [Zernio::CreateConversionActionRequest](docs/CreateConversionActionRequest.md)
 - [Zernio::CreateConversionAuditMonitorRequest](docs/CreateConversionAuditMonitorRequest.md)
 - [Zernio::CreateConversionDestinationRequest](docs/CreateConversionDestinationRequest.md)
 - [Zernio::CreateCreatorCampaign201Response](docs/CreateCreatorCampaign201Response.md)
 - [Zernio::CreateCreatorCampaignRequest](docs/CreateCreatorCampaignRequest.md)
 - [Zernio::CreateCreatorPayoutLogin200Response](docs/CreateCreatorPayoutLogin200Response.md)
 - [Zernio::CreateCrmActivity201Response](docs/CreateCrmActivity201Response.md)
 - [Zernio::CreateCrmActivityRequest](docs/CreateCrmActivityRequest.md)
 - [Zernio::CreateCrmContact201Response](docs/CreateCrmContact201Response.md)
 - [Zernio::CreateCrmContactRequest](docs/CreateCrmContactRequest.md)
 - [Zernio::CreateCustomConversionGoalRequest](docs/CreateCustomConversionGoalRequest.md)
 - [Zernio::CreateCustomConversionRequest](docs/CreateCustomConversionRequest.md)
 - [Zernio::CreateCustomField200Response](docs/CreateCustomField200Response.md)
 - [Zernio::CreateCustomFieldRequest](docs/CreateCustomFieldRequest.md)
 - [Zernio::CreateDiscordGuildRole201Response](docs/CreateDiscordGuildRole201Response.md)
 - [Zernio::CreateDiscordGuildRoleRequest](docs/CreateDiscordGuildRoleRequest.md)
 - [Zernio::CreateDiscordScheduledEvent200Response](docs/CreateDiscordScheduledEvent200Response.md)
 - [Zernio::CreateDiscordScheduledEventRequest](docs/CreateDiscordScheduledEventRequest.md)
 - [Zernio::CreateDiscordScheduledEventRequestEntity](docs/CreateDiscordScheduledEventRequestEntity.md)
 - [Zernio::CreateDiscordScheduledEventRequestEntityOneOf](docs/CreateDiscordScheduledEventRequestEntityOneOf.md)
 - [Zernio::CreateDiscordScheduledEventRequestEntityOneOf1](docs/CreateDiscordScheduledEventRequestEntityOneOf1.md)
 - [Zernio::CreateDiscordScheduledEventRequestEntityOneOf2](docs/CreateDiscordScheduledEventRequestEntityOneOf2.md)
 - [Zernio::CreateDiscordThread200Response](docs/CreateDiscordThread200Response.md)
 - [Zernio::CreateDiscordThread200ResponseData](docs/CreateDiscordThread200ResponseData.md)
 - [Zernio::CreateDiscordThreadRequest](docs/CreateDiscordThreadRequest.md)
 - [Zernio::CreateEmailDraft201Response](docs/CreateEmailDraft201Response.md)
 - [Zernio::CreateEmailDraftRequest](docs/CreateEmailDraftRequest.md)
 - [Zernio::CreateEmailLabel200Response](docs/CreateEmailLabel200Response.md)
 - [Zernio::CreateEmailLabelRequest](docs/CreateEmailLabelRequest.md)
 - [Zernio::CreateEmailLabelRequestColor](docs/CreateEmailLabelRequestColor.md)
 - [Zernio::CreateEmailSignature201Response](docs/CreateEmailSignature201Response.md)
 - [Zernio::CreateEmailSignatureRequest](docs/CreateEmailSignatureRequest.md)
 - [Zernio::CreateEventDestination201Response](docs/CreateEventDestination201Response.md)
 - [Zernio::CreateEventDestinationRequest](docs/CreateEventDestinationRequest.md)
 - [Zernio::CreateFacebookDataset200Response](docs/CreateFacebookDataset200Response.md)
 - [Zernio::CreateFacebookDatasetRequest](docs/CreateFacebookDatasetRequest.md)
 - [Zernio::CreateFilePickerSession201Response](docs/CreateFilePickerSession201Response.md)
 - [Zernio::CreateFilePickerSessionRequest](docs/CreateFilePickerSessionRequest.md)
 - [Zernio::CreateFolderRequest](docs/CreateFolderRequest.md)
 - [Zernio::CreateForwardingRule201Response](docs/CreateForwardingRule201Response.md)
 - [Zernio::CreateForwardingRuleRequest](docs/CreateForwardingRuleRequest.md)
 - [Zernio::CreateGoogleAdAccountRequest](docs/CreateGoogleAdAccountRequest.md)
 - [Zernio::CreateGoogleAssetGroup200Response](docs/CreateGoogleAssetGroup200Response.md)
 - [Zernio::CreateGoogleAssetGroup201Response](docs/CreateGoogleAssetGroup201Response.md)
 - [Zernio::CreateGoogleAssetGroup201ResponseAssetGroup](docs/CreateGoogleAssetGroup201ResponseAssetGroup.md)
 - [Zernio::CreateGoogleAssetGroupRequest](docs/CreateGoogleAssetGroupRequest.md)
 - [Zernio::CreateGoogleBusinessLocation200Response](docs/CreateGoogleBusinessLocation200Response.md)
 - [Zernio::CreateGoogleBusinessLocationRequest](docs/CreateGoogleBusinessLocationRequest.md)
 - [Zernio::CreateGoogleBusinessLocationRequestServiceArea](docs/CreateGoogleBusinessLocationRequestServiceArea.md)
 - [Zernio::CreateGoogleBusinessLocationRequestServiceAreaPlaces](docs/CreateGoogleBusinessLocationRequestServiceAreaPlaces.md)
 - [Zernio::CreateGoogleBusinessLocationRequestServiceAreaPlacesPlaceInfosInner](docs/CreateGoogleBusinessLocationRequestServiceAreaPlacesPlaceInfosInner.md)
 - [Zernio::CreateGoogleBusinessLocationRequestStorefrontAddress](docs/CreateGoogleBusinessLocationRequestStorefrontAddress.md)
 - [Zernio::CreateGoogleBusinessMedia200Response](docs/CreateGoogleBusinessMedia200Response.md)
 - [Zernio::CreateGoogleBusinessMediaRequest](docs/CreateGoogleBusinessMediaRequest.md)
 - [Zernio::CreateGoogleBusinessPlaceAction200Response](docs/CreateGoogleBusinessPlaceAction200Response.md)
 - [Zernio::CreateGoogleBusinessPlaceActionRequest](docs/CreateGoogleBusinessPlaceActionRequest.md)
 - [Zernio::CreateGoogleOrgConnection201Response](docs/CreateGoogleOrgConnection201Response.md)
 - [Zernio::CreateGoogleOrgConnectionRequest](docs/CreateGoogleOrgConnectionRequest.md)
 - [Zernio::CreateHighDemandPeriod201Response](docs/CreateHighDemandPeriod201Response.md)
 - [Zernio::CreateHighDemandPeriodRequest](docs/CreateHighDemandPeriodRequest.md)
 - [Zernio::CreateHostedTopup200Response](docs/CreateHostedTopup200Response.md)
 - [Zernio::CreateHostedTopupRequest](docs/CreateHostedTopupRequest.md)
 - [Zernio::CreateImapAccountRequest](docs/CreateImapAccountRequest.md)
 - [Zernio::CreateImapAccountRequestIdentitiesInner](docs/CreateImapAccountRequestIdentitiesInner.md)
 - [Zernio::CreateImapAccountRequestImap](docs/CreateImapAccountRequestImap.md)
 - [Zernio::CreateImapAccountRequestSmtp](docs/CreateImapAccountRequestSmtp.md)
 - [Zernio::CreateImessageGroup202Response](docs/CreateImessageGroup202Response.md)
 - [Zernio::CreateImessageGroupRequest](docs/CreateImessageGroupRequest.md)
 - [Zernio::CreateImessageOptInLink200Response](docs/CreateImessageOptInLink200Response.md)
 - [Zernio::CreateImessageOptInLink200ResponseLink](docs/CreateImessageOptInLink200ResponseLink.md)
 - [Zernio::CreateImessageOptInLinkRequest](docs/CreateImessageOptInLinkRequest.md)
 - [Zernio::CreateInboxConversation201Response](docs/CreateInboxConversation201Response.md)
 - [Zernio::CreateInboxConversation201ResponseData](docs/CreateInboxConversation201ResponseData.md)
 - [Zernio::CreateInboxConversation400Response](docs/CreateInboxConversation400Response.md)
 - [Zernio::CreateInboxConversation400ResponseAnyOf](docs/CreateInboxConversation400ResponseAnyOf.md)
 - [Zernio::CreateInboxConversation404Response](docs/CreateInboxConversation404Response.md)
 - [Zernio::CreateInboxConversation404ResponseAnyOf](docs/CreateInboxConversation404ResponseAnyOf.md)
 - [Zernio::CreateInboxConversation409Response](docs/CreateInboxConversation409Response.md)
 - [Zernio::CreateInboxConversation422Response](docs/CreateInboxConversation422Response.md)
 - [Zernio::CreateInboxConversation422ResponseAnyOf](docs/CreateInboxConversation422ResponseAnyOf.md)
 - [Zernio::CreateInboxConversation429Response](docs/CreateInboxConversation429Response.md)
 - [Zernio::CreateInboxConversation429ResponseOneOf](docs/CreateInboxConversation429ResponseOneOf.md)
 - [Zernio::CreateInboxConversation429ResponseOneOfAnyOf](docs/CreateInboxConversation429ResponseOneOfAnyOf.md)
 - [Zernio::CreateInboxConversation502Response](docs/CreateInboxConversation502Response.md)
 - [Zernio::CreateInboxConversationRequest](docs/CreateInboxConversationRequest.md)
 - [Zernio::CreateInboxConversationRequestHeaderLocation](docs/CreateInboxConversationRequestHeaderLocation.md)
 - [Zernio::CreateInboxConversationRequestHeaderMedia](docs/CreateInboxConversationRequestHeaderMedia.md)
 - [Zernio::CreateInboxConversationRequestTemplateButtonParamsInner](docs/CreateInboxConversationRequestTemplateButtonParamsInner.md)
 - [Zernio::CreateInboxConversationRequestTemplateCardsInner](docs/CreateInboxConversationRequestTemplateCardsInner.md)
 - [Zernio::CreateInboxConversationRequestTemplateCardsInnerButtonsInner](docs/CreateInboxConversationRequestTemplateCardsInnerButtonsInner.md)
 - [Zernio::CreateInboxConversationRequestTemplateCardsInnerHeaderMedia](docs/CreateInboxConversationRequestTemplateCardsInnerHeaderMedia.md)
 - [Zernio::CreateInboxLabel201Response](docs/CreateInboxLabel201Response.md)
 - [Zernio::CreateInboxLabelRequest](docs/CreateInboxLabelRequest.md)
 - [Zernio::CreateInviteToken201Response](docs/CreateInviteToken201Response.md)
 - [Zernio::CreateInviteTokenRequest](docs/CreateInviteTokenRequest.md)
 - [Zernio::CreateLead200Response](docs/CreateLead200Response.md)
 - [Zernio::CreateLead201Response](docs/CreateLead201Response.md)
 - [Zernio::CreateLeadForm200Response](docs/CreateLeadForm200Response.md)
 - [Zernio::CreateLeadFormRequest](docs/CreateLeadFormRequest.md)
 - [Zernio::CreateLeadFormRequestPlatformSpecificData](docs/CreateLeadFormRequestPlatformSpecificData.md)
 - [Zernio::CreateLeadFormRequestQuestionsInner](docs/CreateLeadFormRequestQuestionsInner.md)
 - [Zernio::CreateLeadRequest](docs/CreateLeadRequest.md)
 - [Zernio::CreateManagedAdAccountPagePortfolioRequest](docs/CreateManagedAdAccountPagePortfolioRequest.md)
 - [Zernio::CreateManagedAdsDocumentUpload201Response](docs/CreateManagedAdsDocumentUpload201Response.md)
 - [Zernio::CreateManagedAdsDocumentUploadRequest](docs/CreateManagedAdsDocumentUploadRequest.md)
 - [Zernio::CreateManagedAdsEnrollment201Response](docs/CreateManagedAdsEnrollment201Response.md)
 - [Zernio::CreateManagedAdsEnrollment201ResponseBillingSwitch](docs/CreateManagedAdsEnrollment201ResponseBillingSwitch.md)
 - [Zernio::CreateManagedAdsEnrollment201ResponseNextAction](docs/CreateManagedAdsEnrollment201ResponseNextAction.md)
 - [Zernio::CreateManagedAdsEnrollment201ResponseWarningsInner](docs/CreateManagedAdsEnrollment201ResponseWarningsInner.md)
 - [Zernio::CreateManagedAdsEnrollment202Response](docs/CreateManagedAdsEnrollment202Response.md)
 - [Zernio::CreateManagedAdsEnrollment202ResponseBillingSwitch](docs/CreateManagedAdsEnrollment202ResponseBillingSwitch.md)
 - [Zernio::CreateManagedAdsEnrollmentRequest](docs/CreateManagedAdsEnrollmentRequest.md)
 - [Zernio::CreateMessagingAd201Response](docs/CreateMessagingAd201Response.md)
 - [Zernio::CreateMessagingAdRequest](docs/CreateMessagingAdRequest.md)
 - [Zernio::CreateMetaAdAccountRequest](docs/CreateMetaAdAccountRequest.md)
 - [Zernio::CreateMicrosoftOrgConnectionRequest](docs/CreateMicrosoftOrgConnectionRequest.md)
 - [Zernio::CreateOAuthApp201Response](docs/CreateOAuthApp201Response.md)
 - [Zernio::CreateOAuthAppRequest](docs/CreateOAuthAppRequest.md)
 - [Zernio::CreatePartnershipAdCode201Response](docs/CreatePartnershipAdCode201Response.md)
 - [Zernio::CreatePartnershipAdCodeRequest](docs/CreatePartnershipAdCodeRequest.md)
 - [Zernio::CreatePayeeOnboardingLink200Response](docs/CreatePayeeOnboardingLink200Response.md)
 - [Zernio::CreatePaymentMethodSetupLink201Response](docs/CreatePaymentMethodSetupLink201Response.md)
 - [Zernio::CreatePaymentMethodSetupLinkRequest](docs/CreatePaymentMethodSetupLinkRequest.md)
 - [Zernio::CreatePhoneNumberKycLink200Response](docs/CreatePhoneNumberKycLink200Response.md)
 - [Zernio::CreatePhoneNumberKycLinkRequest](docs/CreatePhoneNumberKycLinkRequest.md)
 - [Zernio::CreatePhoneNumberKycLinkRequestBranding](docs/CreatePhoneNumberKycLinkRequestBranding.md)
 - [Zernio::CreatePhoneNumberPortIn201Response](docs/CreatePhoneNumberPortIn201Response.md)
 - [Zernio::CreatePhoneNumberPortIn201ResponseOrdersInner](docs/CreatePhoneNumberPortIn201ResponseOrdersInner.md)
 - [Zernio::CreatePhoneNumberPortInRequest](docs/CreatePhoneNumberPortInRequest.md)
 - [Zernio::CreatePhoneNumberPortInRequestEndUser](docs/CreatePhoneNumberPortInRequestEndUser.md)
 - [Zernio::CreatePhoneNumberPortInRequestRequirementsInner](docs/CreatePhoneNumberPortInRequestRequirementsInner.md)
 - [Zernio::CreatePhoneNumberStockWatch200Response](docs/CreatePhoneNumberStockWatch200Response.md)
 - [Zernio::CreatePhoneNumberStockWatch201Response](docs/CreatePhoneNumberStockWatch201Response.md)
 - [Zernio::CreatePhoneNumberStockWatchRequest](docs/CreatePhoneNumberStockWatchRequest.md)
 - [Zernio::CreatePinterestBoard201Response](docs/CreatePinterestBoard201Response.md)
 - [Zernio::CreatePinterestBoard201ResponseBoard](docs/CreatePinterestBoard201ResponseBoard.md)
 - [Zernio::CreatePinterestBoardRequest](docs/CreatePinterestBoardRequest.md)
 - [Zernio::CreatePlatformInvite200Response](docs/CreatePlatformInvite200Response.md)
 - [Zernio::CreatePlatformInvite200ResponseInvite](docs/CreatePlatformInvite200ResponseInvite.md)
 - [Zernio::CreatePlatformInviteRequest](docs/CreatePlatformInviteRequest.md)
 - [Zernio::CreatePost200Response](docs/CreatePost200Response.md)
 - [Zernio::CreatePost400Response](docs/CreatePost400Response.md)
 - [Zernio::CreatePost400ResponseDetails](docs/CreatePost400ResponseDetails.md)
 - [Zernio::CreatePost403Response](docs/CreatePost403Response.md)
 - [Zernio::CreatePost404Response](docs/CreatePost404Response.md)
 - [Zernio::CreatePost409Response](docs/CreatePost409Response.md)
 - [Zernio::CreatePost409ResponseDetails](docs/CreatePost409ResponseDetails.md)
 - [Zernio::CreatePost422Response](docs/CreatePost422Response.md)
 - [Zernio::CreatePost422ResponseDetails](docs/CreatePost422ResponseDetails.md)
 - [Zernio::CreatePost429Response](docs/CreatePost429Response.md)
 - [Zernio::CreatePost429ResponseOneOf](docs/CreatePost429ResponseOneOf.md)
 - [Zernio::CreatePostRequest](docs/CreatePostRequest.md)
 - [Zernio::CreatePostRequestPlatformsInner](docs/CreatePostRequestPlatformsInner.md)
 - [Zernio::CreatePostRequestPlatformsInnerPlatformSpecificData](docs/CreatePostRequestPlatformsInnerPlatformSpecificData.md)
 - [Zernio::CreateProfileRequest](docs/CreateProfileRequest.md)
 - [Zernio::CreateQueueSlot201Response](docs/CreateQueueSlot201Response.md)
 - [Zernio::CreateQueueSlotRequest](docs/CreateQueueSlotRequest.md)
 - [Zernio::CreateRcsAgent201Response](docs/CreateRcsAgent201Response.md)
 - [Zernio::CreateRcsAgentRequest](docs/CreateRcsAgentRequest.md)
 - [Zernio::CreateRfPrediction201Response](docs/CreateRfPrediction201Response.md)
 - [Zernio::CreateRfPredictionRequest](docs/CreateRfPredictionRequest.md)
 - [Zernio::CreateSequence200Response](docs/CreateSequence200Response.md)
 - [Zernio::CreateSequence200ResponseSequence](docs/CreateSequence200ResponseSequence.md)
 - [Zernio::CreateSequenceRequest](docs/CreateSequenceRequest.md)
 - [Zernio::CreateSequenceRequestStepsInner](docs/CreateSequenceRequestStepsInner.md)
 - [Zernio::CreateSequenceRequestStepsInnerTemplate](docs/CreateSequenceRequestStepsInnerTemplate.md)
 - [Zernio::CreateSequenceRequestStepsInnerTemplateVariableMappingValue](docs/CreateSequenceRequestStepsInnerTemplateVariableMappingValue.md)
 - [Zernio::CreateSharedBudget201Response](docs/CreateSharedBudget201Response.md)
 - [Zernio::CreateSharedBudget201ResponseBudget](docs/CreateSharedBudget201ResponseBudget.md)
 - [Zernio::CreateSharedBudgetRequest](docs/CreateSharedBudgetRequest.md)
 - [Zernio::CreateSipTrunk201Response](docs/CreateSipTrunk201Response.md)
 - [Zernio::CreateSipTrunk201ResponseTermination](docs/CreateSipTrunk201ResponseTermination.md)
 - [Zernio::CreateSipTrunkRequest](docs/CreateSipTrunkRequest.md)
 - [Zernio::CreateSmsOptOut200Response](docs/CreateSmsOptOut200Response.md)
 - [Zernio::CreateSmsSenderId200Response](docs/CreateSmsSenderId200Response.md)
 - [Zernio::CreateSmsSenderIdRequest](docs/CreateSmsSenderIdRequest.md)
 - [Zernio::CreateStandaloneAd200Response](docs/CreateStandaloneAd200Response.md)
 - [Zernio::CreateStandaloneAd200ResponseResultsInner](docs/CreateStandaloneAd200ResponseResultsInner.md)
 - [Zernio::CreateStandaloneAd201Response](docs/CreateStandaloneAd201Response.md)
 - [Zernio::CreateStandaloneAd201ResponseOneOf](docs/CreateStandaloneAd201ResponseOneOf.md)
 - [Zernio::CreateStandaloneAd201ResponseOneOf1](docs/CreateStandaloneAd201ResponseOneOf1.md)
 - [Zernio::CreateStandaloneAdRequest](docs/CreateStandaloneAdRequest.md)
 - [Zernio::CreateStandaloneAdRequestAdditionalDescriptionsInner](docs/CreateStandaloneAdRequestAdditionalDescriptionsInner.md)
 - [Zernio::CreateStandaloneAdRequestAdditionalHeadlinesInner](docs/CreateStandaloneAdRequestAdditionalHeadlinesInner.md)
 - [Zernio::CreateStandaloneAdRequestAdvantageAudience](docs/CreateStandaloneAdRequestAdvantageAudience.md)
 - [Zernio::CreateStandaloneAdRequestBehaviorsInner](docs/CreateStandaloneAdRequestBehaviorsInner.md)
 - [Zernio::CreateStandaloneAdRequestBrandIdentity](docs/CreateStandaloneAdRequestBrandIdentity.md)
 - [Zernio::CreateStandaloneAdRequestCarouselCardsInner](docs/CreateStandaloneAdRequestCarouselCardsInner.md)
 - [Zernio::CreateStandaloneAdRequestCarouselCardsInnerVideo](docs/CreateStandaloneAdRequestCarouselCardsInnerVideo.md)
 - [Zernio::CreateStandaloneAdRequestCatalogIntroCardsInner](docs/CreateStandaloneAdRequestCatalogIntroCardsInner.md)
 - [Zernio::CreateStandaloneAdRequestCitiesInner](docs/CreateStandaloneAdRequestCitiesInner.md)
 - [Zernio::CreateStandaloneAdRequestCitiesInnerOneOf](docs/CreateStandaloneAdRequestCitiesInnerOneOf.md)
 - [Zernio::CreateStandaloneAdRequestCreativesInner](docs/CreateStandaloneAdRequestCreativesInner.md)
 - [Zernio::CreateStandaloneAdRequestCreativesInnerVideo](docs/CreateStandaloneAdRequestCreativesInnerVideo.md)
 - [Zernio::CreateStandaloneAdRequestCustomLocationsInner](docs/CreateStandaloneAdRequestCustomLocationsInner.md)
 - [Zernio::CreateStandaloneAdRequestDynamicCreative](docs/CreateStandaloneAdRequestDynamicCreative.md)
 - [Zernio::CreateStandaloneAdRequestImages](docs/CreateStandaloneAdRequestImages.md)
 - [Zernio::CreateStandaloneAdRequestMerchantCenter](docs/CreateStandaloneAdRequestMerchantCenter.md)
 - [Zernio::CreateStandaloneAdRequestPlacements](docs/CreateStandaloneAdRequestPlacements.md)
 - [Zernio::CreateStandaloneAdRequestPlatformSpecificData](docs/CreateStandaloneAdRequestPlatformSpecificData.md)
 - [Zernio::CreateStandaloneAdRequestRegionsInner](docs/CreateStandaloneAdRequestRegionsInner.md)
 - [Zernio::CreateStandaloneAdRequestRegionsInnerOneOf](docs/CreateStandaloneAdRequestRegionsInnerOneOf.md)
 - [Zernio::CreateStandaloneAdRequestSitelinksInner](docs/CreateStandaloneAdRequestSitelinksInner.md)
 - [Zernio::CreateStandaloneAdRequestSmartTargeting](docs/CreateStandaloneAdRequestSmartTargeting.md)
 - [Zernio::CreateStandaloneAdRequestStructuredSnippetsInner](docs/CreateStandaloneAdRequestStructuredSnippetsInner.md)
 - [Zernio::CreateStandaloneAdRequestTranslationsInner](docs/CreateStandaloneAdRequestTranslationsInner.md)
 - [Zernio::CreateStandaloneAdRequestVideo](docs/CreateStandaloneAdRequestVideo.md)
 - [Zernio::CreateStandaloneAdRequestZipsInner](docs/CreateStandaloneAdRequestZipsInner.md)
 - [Zernio::CreateTestLead200Response](docs/CreateTestLead200Response.md)
 - [Zernio::CreateTestLead200ResponseTestLead](docs/CreateTestLead200ResponseTestLead.md)
 - [Zernio::CreateTestLeadRequest](docs/CreateTestLeadRequest.md)
 - [Zernio::CreateTestLeadRequestFieldDataInner](docs/CreateTestLeadRequestFieldDataInner.md)
 - [Zernio::CreateTopup201Response](docs/CreateTopup201Response.md)
 - [Zernio::CreateTopupRequest](docs/CreateTopupRequest.md)
 - [Zernio::CreateTrackingLink201Response](docs/CreateTrackingLink201Response.md)
 - [Zernio::CreateTrackingLinkRequest](docs/CreateTrackingLinkRequest.md)
 - [Zernio::CreateTrackingSite201Response](docs/CreateTrackingSite201Response.md)
 - [Zernio::CreateTrackingSiteRequest](docs/CreateTrackingSiteRequest.md)
 - [Zernio::CreateTrackingTag201Response](docs/CreateTrackingTag201Response.md)
 - [Zernio::CreateTrackingTagEvent201Response](docs/CreateTrackingTagEvent201Response.md)
 - [Zernio::CreateTrackingTagEventRequest](docs/CreateTrackingTagEventRequest.md)
 - [Zernio::CreateTrackingTagRequest](docs/CreateTrackingTagRequest.md)
 - [Zernio::CreateTransferRequest](docs/CreateTransferRequest.md)
 - [Zernio::CreateTransferRequestReference](docs/CreateTransferRequestReference.md)
 - [Zernio::CreateValueRuleSet201Response](docs/CreateValueRuleSet201Response.md)
 - [Zernio::CreateValueRuleSetRequest](docs/CreateValueRuleSetRequest.md)
 - [Zernio::CreateVerificationRequest](docs/CreateVerificationRequest.md)
 - [Zernio::CreateVoiceCall200Response](docs/CreateVoiceCall200Response.md)
 - [Zernio::CreateVoiceCallRequest](docs/CreateVoiceCallRequest.md)
 - [Zernio::CreateVoiceWebInboundSession200Response](docs/CreateVoiceWebInboundSession200Response.md)
 - [Zernio::CreateVoiceWebInboundSessionRequest](docs/CreateVoiceWebInboundSessionRequest.md)
 - [Zernio::CreateVoiceWebSession200Response](docs/CreateVoiceWebSession200Response.md)
 - [Zernio::CreateWebhookSettingsRequest](docs/CreateWebhookSettingsRequest.md)
 - [Zernio::CreateWhatsAppDataset200Response](docs/CreateWhatsAppDataset200Response.md)
 - [Zernio::CreateWhatsAppFlow200Response](docs/CreateWhatsAppFlow200Response.md)
 - [Zernio::CreateWhatsAppFlow200ResponseFlow](docs/CreateWhatsAppFlow200ResponseFlow.md)
 - [Zernio::CreateWhatsAppFlowRequest](docs/CreateWhatsAppFlowRequest.md)
 - [Zernio::CreateWhatsAppGroupChat201Response](docs/CreateWhatsAppGroupChat201Response.md)
 - [Zernio::CreateWhatsAppGroupChat201ResponseGroup](docs/CreateWhatsAppGroupChat201ResponseGroup.md)
 - [Zernio::CreateWhatsAppGroupChatRequest](docs/CreateWhatsAppGroupChatRequest.md)
 - [Zernio::CreateWhatsAppGroupInviteLink200Response](docs/CreateWhatsAppGroupInviteLink200Response.md)
 - [Zernio::CreateWhatsAppNumberKycLinkRequest](docs/CreateWhatsAppNumberKycLinkRequest.md)
 - [Zernio::CreateWhatsAppSandboxSession200Response](docs/CreateWhatsAppSandboxSession200Response.md)
 - [Zernio::CreateWhatsAppSandboxSessionRequest](docs/CreateWhatsAppSandboxSessionRequest.md)
 - [Zernio::CreateWhatsAppTemplate200Response](docs/CreateWhatsAppTemplate200Response.md)
 - [Zernio::CreateWhatsAppTemplate200ResponseTemplate](docs/CreateWhatsAppTemplate200ResponseTemplate.md)
 - [Zernio::CreateWhatsAppTemplateRequest](docs/CreateWhatsAppTemplateRequest.md)
 - [Zernio::CreateWhatsAppTemplateRequestLibraryTemplateButtonInputsInner](docs/CreateWhatsAppTemplateRequestLibraryTemplateButtonInputsInner.md)
 - [Zernio::CreateWhatsAppTemplateRequestLibraryTemplateButtonInputsInnerUrl](docs/CreateWhatsAppTemplateRequestLibraryTemplateButtonInputsInnerUrl.md)
 - [Zernio::CreateWorkflow200Response](docs/CreateWorkflow200Response.md)
 - [Zernio::CreateWorkflow200ResponseWorkflow](docs/CreateWorkflow200ResponseWorkflow.md)
 - [Zernio::CreateWorkflowRequest](docs/CreateWorkflowRequest.md)
 - [Zernio::CreateWorkspace201Response](docs/CreateWorkspace201Response.md)
 - [Zernio::CreateWorkspace201ResponseApiKeyError](docs/CreateWorkspace201ResponseApiKeyError.md)
 - [Zernio::CreateWorkspaceApiKey201Response](docs/CreateWorkspaceApiKey201Response.md)
 - [Zernio::CreateWorkspaceApiKeyRequest](docs/CreateWorkspaceApiKeyRequest.md)
 - [Zernio::CreateWorkspaceRequest](docs/CreateWorkspaceRequest.md)
 - [Zernio::CreateWorkspaceRequestApiKey](docs/CreateWorkspaceRequestApiKey.md)
 - [Zernio::CreateYoutubePlaylist201Response](docs/CreateYoutubePlaylist201Response.md)
 - [Zernio::CreateYoutubePlaylist201ResponsePlaylist](docs/CreateYoutubePlaylist201ResponsePlaylist.md)
 - [Zernio::CreateYoutubePlaylistRequest](docs/CreateYoutubePlaylistRequest.md)
 - [Zernio::CreateZernioManagedAdAccountRequest](docs/CreateZernioManagedAdAccountRequest.md)
 - [Zernio::CreatedGoogleAdAccount](docs/CreatedGoogleAdAccount.md)
 - [Zernio::CreatedMetaAdAccount](docs/CreatedMetaAdAccount.md)
 - [Zernio::CreatorCampaign](docs/CreatorCampaign.md)
 - [Zernio::CreatorCampaignAdResultFigures](docs/CreatorCampaignAdResultFigures.md)
 - [Zernio::CreatorCampaignAdResults](docs/CreatorCampaignAdResults.md)
 - [Zernio::CreatorCampaignAdResultsCapabilities](docs/CreatorCampaignAdResultsCapabilities.md)
 - [Zernio::CreatorCampaignAdResultsCreatorsInner](docs/CreatorCampaignAdResultsCreatorsInner.md)
 - [Zernio::CreatorCampaignAdResultsSubmissionsInner](docs/CreatorCampaignAdResultsSubmissionsInner.md)
 - [Zernio::CreatorCampaignAdResultsSubmissionsInnerAdsInner](docs/CreatorCampaignAdResultsSubmissionsInnerAdsInner.md)
 - [Zernio::CreatorCampaignAdResultsSubmissionsInnerCreator](docs/CreatorCampaignAdResultsSubmissionsInnerCreator.md)
 - [Zernio::CreatorCampaignAdResultsSubmissionsInnerLaunchesInner](docs/CreatorCampaignAdResultsSubmissionsInnerLaunchesInner.md)
 - [Zernio::CreatorCampaignAdResultsTotals](docs/CreatorCampaignAdResultsTotals.md)
 - [Zernio::CreatorCampaignAutoPayout](docs/CreatorCampaignAutoPayout.md)
 - [Zernio::CreatorCampaignBranding](docs/CreatorCampaignBranding.md)
 - [Zernio::CreatorCampaignCaps](docs/CreatorCampaignCaps.md)
 - [Zernio::CreatorCampaignCapsInput](docs/CreatorCampaignCapsInput.md)
 - [Zernio::CreatorCampaignCommissionTerms](docs/CreatorCampaignCommissionTerms.md)
 - [Zernio::CreatorCampaignEconomics](docs/CreatorCampaignEconomics.md)
 - [Zernio::CreatorCampaignEconomicsAdPerformance](docs/CreatorCampaignEconomicsAdPerformance.md)
 - [Zernio::CreatorCampaignEconomicsCommission](docs/CreatorCampaignEconomicsCommission.md)
 - [Zernio::CreatorCampaignEconomicsCpm](docs/CreatorCampaignEconomicsCpm.md)
 - [Zernio::CreatorCampaignEconomicsPerPost](docs/CreatorCampaignEconomicsPerPost.md)
 - [Zernio::CreatorCampaignEconomicsPool](docs/CreatorCampaignEconomicsPool.md)
 - [Zernio::CreatorCampaignEconomicsRetainer](docs/CreatorCampaignEconomicsRetainer.md)
 - [Zernio::CreatorCampaignPayTerms](docs/CreatorCampaignPayTerms.md)
 - [Zernio::CreatorCampaignSampleProduct](docs/CreatorCampaignSampleProduct.md)
 - [Zernio::CreatorCampaignSampleProductVariantsInner](docs/CreatorCampaignSampleProductVariantsInner.md)
 - [Zernio::CreatorCampaignViewBonuses](docs/CreatorCampaignViewBonuses.md)
 - [Zernio::CreatorCampaignViewBonusesTiersInner](docs/CreatorCampaignViewBonusesTiersInner.md)
 - [Zernio::CreatorPortalCampaign](docs/CreatorPortalCampaign.md)
 - [Zernio::CreatorPortalDraft](docs/CreatorPortalDraft.md)
 - [Zernio::CreatorPortalDraftCommentsInner](docs/CreatorPortalDraftCommentsInner.md)
 - [Zernio::CreatorPortalEconomics](docs/CreatorPortalEconomics.md)
 - [Zernio::CreatorPortalEconomicsOneOf](docs/CreatorPortalEconomicsOneOf.md)
 - [Zernio::CreatorPortalInvite](docs/CreatorPortalInvite.md)
 - [Zernio::CreatorPortalParticipant](docs/CreatorPortalParticipant.md)
 - [Zernio::CreatorPortalParticipantAccountsInner](docs/CreatorPortalParticipantAccountsInner.md)
 - [Zernio::CreatorPortalParticipantEarnings](docs/CreatorPortalParticipantEarnings.md)
 - [Zernio::CreatorPortalParticipantParticipant](docs/CreatorPortalParticipantParticipant.md)
 - [Zernio::CreatorPortalParticipantRetainer](docs/CreatorPortalParticipantRetainer.md)
 - [Zernio::CreatorPortalPayoutEntry](docs/CreatorPortalPayoutEntry.md)
 - [Zernio::CreatorPortalPayoutSetup](docs/CreatorPortalPayoutSetup.md)
 - [Zernio::CreatorPortalPayoutSetupTransfersInner](docs/CreatorPortalPayoutSetupTransfersInner.md)
 - [Zernio::CreatorPortalReferral](docs/CreatorPortalReferral.md)
 - [Zernio::CreatorPortalReferralOrdersInner](docs/CreatorPortalReferralOrdersInner.md)
 - [Zernio::CreatorPortalReferralTotals](docs/CreatorPortalReferralTotals.md)
 - [Zernio::CreatorPortalSample](docs/CreatorPortalSample.md)
 - [Zernio::CreatorPortalSubmission](docs/CreatorPortalSubmission.md)
 - [Zernio::CrmActivity](docs/CrmActivity.md)
 - [Zernio::CrmContact](docs/CrmContact.md)
 - [Zernio::CrmContactInput](docs/CrmContactInput.md)
 - [Zernio::CrmDeal](docs/CrmDeal.md)
 - [Zernio::CrmNativePropertiesValue](docs/CrmNativePropertiesValue.md)
 - [Zernio::CrmOwner](docs/CrmOwner.md)
 - [Zernio::CrosspostDiscordMessage200Response](docs/CrosspostDiscordMessage200Response.md)
 - [Zernio::CtwaAdRequestBody](docs/CtwaAdRequestBody.md)
 - [Zernio::CtwaAdRequestBodyAdvantageAudience](docs/CtwaAdRequestBodyAdvantageAudience.md)
 - [Zernio::CtwaAdRequestBodyCitiesInner](docs/CtwaAdRequestBodyCitiesInner.md)
 - [Zernio::CtwaAdRequestBodyCreativesInner](docs/CtwaAdRequestBodyCreativesInner.md)
 - [Zernio::CtwaAdRequestBodyCreativesInnerVideo](docs/CtwaAdRequestBodyCreativesInnerVideo.md)
 - [Zernio::CtwaAdRequestBodyCreativesInnerWelcomeMessage](docs/CtwaAdRequestBodyCreativesInnerWelcomeMessage.md)
 - [Zernio::CtwaAdRequestBodyPlacements](docs/CtwaAdRequestBodyPlacements.md)
 - [Zernio::CtwaAdRequestBodyPlacesInner](docs/CtwaAdRequestBodyPlacesInner.md)
 - [Zernio::CtwaAdRequestBodyRegionsInner](docs/CtwaAdRequestBodyRegionsInner.md)
 - [Zernio::CtwaAdRequestBodyVideo](docs/CtwaAdRequestBodyVideo.md)
 - [Zernio::CtwaAdRequestBodyWelcomeMessage](docs/CtwaAdRequestBodyWelcomeMessage.md)
 - [Zernio::CtwaAdRequestBodyWelcomeMessageQuickRepliesInner](docs/CtwaAdRequestBodyWelcomeMessageQuickRepliesInner.md)
 - [Zernio::CtwaAdRequestBodyZipsInner](docs/CtwaAdRequestBodyZipsInner.md)
 - [Zernio::CtwaMultiResponse](docs/CtwaMultiResponse.md)
 - [Zernio::CtwaSingleResponse](docs/CtwaSingleResponse.md)
 - [Zernio::CursorPagination](docs/CursorPagination.md)
 - [Zernio::CustomConversion](docs/CustomConversion.md)
 - [Zernio::CustomConversionResult](docs/CustomConversionResult.md)
 - [Zernio::DaysLive](docs/DaysLive.md)
 - [Zernio::DaysSinceChange](docs/DaysSinceChange.md)
 - [Zernio::DeactivateSmsRegistration200Response](docs/DeactivateSmsRegistration200Response.md)
 - [Zernio::DeclareEmailSendAs200Response](docs/DeclareEmailSendAs200Response.md)
 - [Zernio::DeclareEmailSendAsRequest](docs/DeclareEmailSendAsRequest.md)
 - [Zernio::DeclineCampaignSampleRequest](docs/DeclineCampaignSampleRequest.md)
 - [Zernio::DeleteAccount200Response](docs/DeleteAccount200Response.md)
 - [Zernio::DeleteAccount200ResponseWarning](docs/DeleteAccount200ResponseWarning.md)
 - [Zernio::DeleteAccountGroup200Response](docs/DeleteAccountGroup200Response.md)
 - [Zernio::DeleteAdCampaign200Response](docs/DeleteAdCampaign200Response.md)
 - [Zernio::DeleteAdCampaignRequest](docs/DeleteAdCampaignRequest.md)
 - [Zernio::DeleteAdCatalog200Response](docs/DeleteAdCatalog200Response.md)
 - [Zernio::DeleteAdCatalogProduct200Response](docs/DeleteAdCatalogProduct200Response.md)
 - [Zernio::DeleteAdCatalogProductSet200Response](docs/DeleteAdCatalogProductSet200Response.md)
 - [Zernio::DeleteAdCreative200Response](docs/DeleteAdCreative200Response.md)
 - [Zernio::DeleteAdNegativeKeywordList200Response](docs/DeleteAdNegativeKeywordList200Response.md)
 - [Zernio::DeleteAdSet200Response](docs/DeleteAdSet200Response.md)
 - [Zernio::DeleteAdVideo200Response](docs/DeleteAdVideo200Response.md)
 - [Zernio::DeleteAiProviderKey200Response](docs/DeleteAiProviderKey200Response.md)
 - [Zernio::DeleteApiKey200Response](docs/DeleteApiKey200Response.md)
 - [Zernio::DeleteAutomationTemplate200Response](docs/DeleteAutomationTemplate200Response.md)
 - [Zernio::DeleteBrandedCallingEnterprise200Response](docs/DeleteBrandedCallingEnterprise200Response.md)
 - [Zernio::DeleteCommerceCatalogSync200Response](docs/DeleteCommerceCatalogSync200Response.md)
 - [Zernio::DeleteCommerceCollection200Response](docs/DeleteCommerceCollection200Response.md)
 - [Zernio::DeleteCommerceDiscount200Response](docs/DeleteCommerceDiscount200Response.md)
 - [Zernio::DeleteCommerceMarketingActivity200Response](docs/DeleteCommerceMarketingActivity200Response.md)
 - [Zernio::DeleteCommerceMenu200Response](docs/DeleteCommerceMenu200Response.md)
 - [Zernio::DeleteCommerceMetaobject200Response](docs/DeleteCommerceMetaobject200Response.md)
 - [Zernio::DeleteCommercePage200Response](docs/DeleteCommercePage200Response.md)
 - [Zernio::DeleteCommercePriceListPrices200Response](docs/DeleteCommercePriceListPrices200Response.md)
 - [Zernio::DeleteCommerceProductMetafields200Response](docs/DeleteCommerceProductMetafields200Response.md)
 - [Zernio::DeleteCommerceRedirect200Response](docs/DeleteCommerceRedirect200Response.md)
 - [Zernio::DeleteDiscordScheduledEvent200Response](docs/DeleteDiscordScheduledEvent200Response.md)
 - [Zernio::DeleteEmailDraft200Response](docs/DeleteEmailDraft200Response.md)
 - [Zernio::DeleteEmailDraft200ResponseData](docs/DeleteEmailDraft200ResponseData.md)
 - [Zernio::DeleteEmailSendAs200Response](docs/DeleteEmailSendAs200Response.md)
 - [Zernio::DeleteEmailSendAs200ResponseData](docs/DeleteEmailSendAs200ResponseData.md)
 - [Zernio::DeleteGoogleBusinessMedia200Response](docs/DeleteGoogleBusinessMedia200Response.md)
 - [Zernio::DeleteGoogleBusinessPlaceAction200Response](docs/DeleteGoogleBusinessPlaceAction200Response.md)
 - [Zernio::DeleteGoogleBusinessReviewReply200Response](docs/DeleteGoogleBusinessReviewReply200Response.md)
 - [Zernio::DeleteInboxComment200Response](docs/DeleteInboxComment200Response.md)
 - [Zernio::DeleteInboxConversation200Response](docs/DeleteInboxConversation200Response.md)
 - [Zernio::DeleteInboxConversation200ResponseData](docs/DeleteInboxConversation200ResponseData.md)
 - [Zernio::DeleteInboxReviewReply200Response](docs/DeleteInboxReviewReply200Response.md)
 - [Zernio::DeleteInboxReviewReplyRequest](docs/DeleteInboxReviewReplyRequest.md)
 - [Zernio::DeleteLead200Response](docs/DeleteLead200Response.md)
 - [Zernio::DeleteLead200ResponseDeleted](docs/DeleteLead200ResponseDeleted.md)
 - [Zernio::DeleteOAuthApp200Response](docs/DeleteOAuthApp200Response.md)
 - [Zernio::DeleteOrgConnection200Response](docs/DeleteOrgConnection200Response.md)
 - [Zernio::DeleteOrgConnection200ResponseData](docs/DeleteOrgConnection200ResponseData.md)
 - [Zernio::DeletePartnershipAdCode200Response](docs/DeletePartnershipAdCode200Response.md)
 - [Zernio::DeleteSipTrunk200Response](docs/DeleteSipTrunk200Response.md)
 - [Zernio::DeleteSmsOptOut200Response](docs/DeleteSmsOptOut200Response.md)
 - [Zernio::DeleteSmsSenderId200Response](docs/DeleteSmsSenderId200Response.md)
 - [Zernio::DeleteTestLead200Response](docs/DeleteTestLead200Response.md)
 - [Zernio::DeleteTrackingTagEvent200Response](docs/DeleteTrackingTagEvent200Response.md)
 - [Zernio::DeleteValueRuleSet200Response](docs/DeleteValueRuleSet200Response.md)
 - [Zernio::DeleteWhatsAppTemplate200Response](docs/DeleteWhatsAppTemplate200Response.md)
 - [Zernio::DeleteWhatsAppTemplateById200Response](docs/DeleteWhatsAppTemplateById200Response.md)
 - [Zernio::DeleteWhatsappBusinessUsernameRequest](docs/DeleteWhatsappBusinessUsernameRequest.md)
 - [Zernio::DetachAdLabel200Response](docs/DetachAdLabel200Response.md)
 - [Zernio::DetachBrandedCallingNumbers200Response](docs/DetachBrandedCallingNumbers200Response.md)
 - [Zernio::DetachBrandedCallingNumbersRequest](docs/DetachBrandedCallingNumbersRequest.md)
 - [Zernio::DetachNumberFromSipTrunk200Response](docs/DetachNumberFromSipTrunk200Response.md)
 - [Zernio::DialVoiceWebCall200Response](docs/DialVoiceWebCall200Response.md)
 - [Zernio::DialVoiceWebCallRequest](docs/DialVoiceWebCallRequest.md)
 - [Zernio::DisableSmsOnNumber200Response](docs/DisableSmsOnNumber200Response.md)
 - [Zernio::DisableVoiceOnNumber200Response](docs/DisableVoiceOnNumber200Response.md)
 - [Zernio::DiscordGuildMember](docs/DiscordGuildMember.md)
 - [Zernio::DiscordGuildMemberUser](docs/DiscordGuildMemberUser.md)
 - [Zernio::DiscordPlatformData](docs/DiscordPlatformData.md)
 - [Zernio::DiscordPlatformDataEmbedsInner](docs/DiscordPlatformDataEmbedsInner.md)
 - [Zernio::DiscordPlatformDataEmbedsInnerAuthor](docs/DiscordPlatformDataEmbedsInnerAuthor.md)
 - [Zernio::DiscordPlatformDataEmbedsInnerFieldsInner](docs/DiscordPlatformDataEmbedsInnerFieldsInner.md)
 - [Zernio::DiscordPlatformDataEmbedsInnerFooter](docs/DiscordPlatformDataEmbedsInnerFooter.md)
 - [Zernio::DiscordPlatformDataEmbedsInnerImage](docs/DiscordPlatformDataEmbedsInnerImage.md)
 - [Zernio::DiscordPlatformDataPoll](docs/DiscordPlatformDataPoll.md)
 - [Zernio::DiscordPlatformDataPollAnswersInner](docs/DiscordPlatformDataPollAnswersInner.md)
 - [Zernio::DiscordPlatformDataPollAnswersInnerPollMedia](docs/DiscordPlatformDataPollAnswersInnerPollMedia.md)
 - [Zernio::DiscordPlatformDataPollQuestion](docs/DiscordPlatformDataPollQuestion.md)
 - [Zernio::DiscordPlatformDataThreadFromMessage](docs/DiscordPlatformDataThreadFromMessage.md)
 - [Zernio::DiscordRole](docs/DiscordRole.md)
 - [Zernio::DiscordScheduledEvent](docs/DiscordScheduledEvent.md)
 - [Zernio::DiscordScheduledEventEntityMetadata](docs/DiscordScheduledEventEntityMetadata.md)
 - [Zernio::DiscoverImapSettings200Response](docs/DiscoverImapSettings200Response.md)
 - [Zernio::DiscoverImapSettingsRequest](docs/DiscoverImapSettingsRequest.md)
 - [Zernio::DismissAdsAlert200Response](docs/DismissAdsAlert200Response.md)
 - [Zernio::DismissGoogleRecommendationsRequest](docs/DismissGoogleRecommendationsRequest.md)
 - [Zernio::DisputeManagedAdReview200Response](docs/DisputeManagedAdReview200Response.md)
 - [Zernio::DisputeManagedAdReview200ResponseReview](docs/DisputeManagedAdReview200ResponseReview.md)
 - [Zernio::DisputeManagedAdReviewRequest](docs/DisputeManagedAdReviewRequest.md)
 - [Zernio::DmButton](docs/DmButton.md)
 - [Zernio::DuplicateAd200Response](docs/DuplicateAd200Response.md)
 - [Zernio::DuplicateAdCampaign200Response](docs/DuplicateAdCampaign200Response.md)
 - [Zernio::DuplicateAdCampaignRequest](docs/DuplicateAdCampaignRequest.md)
 - [Zernio::DuplicateAdRequest](docs/DuplicateAdRequest.md)
 - [Zernio::DuplicateAdSet200Response](docs/DuplicateAdSet200Response.md)
 - [Zernio::DuplicateAdSetRequest](docs/DuplicateAdSetRequest.md)
 - [Zernio::DuplicateCommerceProductRequest](docs/DuplicateCommerceProductRequest.md)
 - [Zernio::DuplicateWorkflow200Response](docs/DuplicateWorkflow200Response.md)
 - [Zernio::DuplicateWorkflow200ResponseWorkflow](docs/DuplicateWorkflow200ResponseWorkflow.md)
 - [Zernio::EditAdNegativeKeywordListKeywordsRequest](docs/EditAdNegativeKeywordListKeywordsRequest.md)
 - [Zernio::EditCampaignNegativeKeywordListsRequest](docs/EditCampaignNegativeKeywordListsRequest.md)
 - [Zernio::EditCampaignNegativeKeywords200Response](docs/EditCampaignNegativeKeywords200Response.md)
 - [Zernio::EditCampaignNegativeKeywordsRequest](docs/EditCampaignNegativeKeywordsRequest.md)
 - [Zernio::EditDiscordGuildRoleRequest](docs/EditDiscordGuildRoleRequest.md)
 - [Zernio::EditGoogleAssetGroupAssets200Response](docs/EditGoogleAssetGroupAssets200Response.md)
 - [Zernio::EditGoogleAssetGroupAssetsRequest](docs/EditGoogleAssetGroupAssetsRequest.md)
 - [Zernio::EditInboxComment200Response](docs/EditInboxComment200Response.md)
 - [Zernio::EditInboxCommentRequest](docs/EditInboxCommentRequest.md)
 - [Zernio::EditInboxMessage200Response](docs/EditInboxMessage200Response.md)
 - [Zernio::EditInboxMessage200ResponseData](docs/EditInboxMessage200ResponseData.md)
 - [Zernio::EditInboxMessageRequest](docs/EditInboxMessageRequest.md)
 - [Zernio::EditInboxMessageRequestReplyMarkup](docs/EditInboxMessageRequestReplyMarkup.md)
 - [Zernio::EditInboxMessageRequestReplyMarkupKeyboardInnerInner](docs/EditInboxMessageRequestReplyMarkupKeyboardInnerInner.md)
 - [Zernio::EditPost200Response](docs/EditPost200Response.md)
 - [Zernio::EditPostRequest](docs/EditPostRequest.md)
 - [Zernio::EmailAddress](docs/EmailAddress.md)
 - [Zernio::EmailAttachment](docs/EmailAttachment.md)
 - [Zernio::EmailAttachmentInput](docs/EmailAttachmentInput.md)
 - [Zernio::EmailCapabilities](docs/EmailCapabilities.md)
 - [Zernio::EmailCapabilitiesBounces](docs/EmailCapabilitiesBounces.md)
 - [Zernio::EmailCapabilitiesDrafts](docs/EmailCapabilitiesDrafts.md)
 - [Zernio::EmailCapabilitiesForward](docs/EmailCapabilitiesForward.md)
 - [Zernio::EmailCapabilitiesLabels](docs/EmailCapabilitiesLabels.md)
 - [Zernio::EmailCapabilitiesScheduledSend](docs/EmailCapabilitiesScheduledSend.md)
 - [Zernio::EmailCapabilitiesSendAs](docs/EmailCapabilitiesSendAs.md)
 - [Zernio::EmailCapabilitiesSentItems](docs/EmailCapabilitiesSentItems.md)
 - [Zernio::EmailCapabilitiesSignatures](docs/EmailCapabilitiesSignatures.md)
 - [Zernio::EmailCapabilitiesSync](docs/EmailCapabilitiesSync.md)
 - [Zernio::EmailClean](docs/EmailClean.md)
 - [Zernio::EmailCleanForwarded](docs/EmailCleanForwarded.md)
 - [Zernio::EmailCleanRemoved](docs/EmailCleanRemoved.md)
 - [Zernio::EmailDraft](docs/EmailDraft.md)
 - [Zernio::EmailDraftObject](docs/EmailDraftObject.md)
 - [Zernio::EmailFolder](docs/EmailFolder.md)
 - [Zernio::EmailLabel](docs/EmailLabel.md)
 - [Zernio::EmailLabelColor](docs/EmailLabelColor.md)
 - [Zernio::EmailListMeta](docs/EmailListMeta.md)
 - [Zernio::EmailMessage](docs/EmailMessage.md)
 - [Zernio::EmailMessagePatch](docs/EmailMessagePatch.md)
 - [Zernio::EmailSendAs](docs/EmailSendAs.md)
 - [Zernio::EmailSendAsSignature](docs/EmailSendAsSignature.md)
 - [Zernio::EmailSharedMailbox](docs/EmailSharedMailbox.md)
 - [Zernio::EmailSignature](docs/EmailSignature.md)
 - [Zernio::EmailThread](docs/EmailThread.md)
 - [Zernio::EnableSmsOnNumber200Response](docs/EnableSmsOnNumber200Response.md)
 - [Zernio::EnableSmsOnNumber200ResponseReusable](docs/EnableSmsOnNumber200ResponseReusable.md)
 - [Zernio::EnableVoiceOnNumber200Response](docs/EnableVoiceOnNumber200Response.md)
 - [Zernio::EnableVoiceOnNumber200ResponseBusinessHoursInner](docs/EnableVoiceOnNumber200ResponseBusinessHoursInner.md)
 - [Zernio::EnableVoiceOnNumber200ResponseIvrOptionsInner](docs/EnableVoiceOnNumber200ResponseIvrOptionsInner.md)
 - [Zernio::EnableVoiceOnNumberRequest](docs/EnableVoiceOnNumberRequest.md)
 - [Zernio::EnableVoiceOnNumberRequestBusinessHoursInner](docs/EnableVoiceOnNumberRequestBusinessHoursInner.md)
 - [Zernio::EnableVoiceOnNumberRequestIvrOptionsInner](docs/EnableVoiceOnNumberRequestIvrOptionsInner.md)
 - [Zernio::EnableWhatsAppCallingLegacy200Response](docs/EnableWhatsAppCallingLegacy200Response.md)
 - [Zernio::EnableWhatsAppCallingLegacyRequest](docs/EnableWhatsAppCallingLegacyRequest.md)
 - [Zernio::EndVoiceCall200Response](docs/EndVoiceCall200Response.md)
 - [Zernio::EnrollContacts200Response](docs/EnrollContacts200Response.md)
 - [Zernio::EnrollContacts200ResponseResultsInner](docs/EnrollContacts200ResponseResultsInner.md)
 - [Zernio::EnrollContactsRequest](docs/EnrollContactsRequest.md)
 - [Zernio::ErrorResponse](docs/ErrorResponse.md)
 - [Zernio::ErrorResponseDetails](docs/ErrorResponseDetails.md)
 - [Zernio::ErrorResponseDetailsCreatedObjectsInner](docs/ErrorResponseDetailsCreatedObjectsInner.md)
 - [Zernio::ErrorResponseDetailsUnconfirmedWrite](docs/ErrorResponseDetailsUnconfirmedWrite.md)
 - [Zernio::ErrorResponseProviderError](docs/ErrorResponseProviderError.md)
 - [Zernio::EstimateAdReach200Response](docs/EstimateAdReach200Response.md)
 - [Zernio::EstimateAdReachRequest](docs/EstimateAdReachRequest.md)
 - [Zernio::EventAgent](docs/EventAgent.md)
 - [Zernio::EventAutomationCheck](docs/EventAutomationCheck.md)
 - [Zernio::EventAutomationCheckSubject](docs/EventAutomationCheckSubject.md)
 - [Zernio::EventAutomationDefinition](docs/EventAutomationDefinition.md)
 - [Zernio::EventAutomationDefinitionStepsInner](docs/EventAutomationDefinitionStepsInner.md)
 - [Zernio::EventConsent](docs/EventConsent.md)
 - [Zernio::EventCorrection](docs/EventCorrection.md)
 - [Zernio::EventDestination](docs/EventDestination.md)
 - [Zernio::EventSendWarning](docs/EventSendWarning.md)
 - [Zernio::Expired](docs/Expired.md)
 - [Zernio::ExternalPostMediaItem](docs/ExternalPostMediaItem.md)
 - [Zernio::ExternalPostSummary](docs/ExternalPostSummary.md)
 - [Zernio::ExternalPostSummaryAnalytics](docs/ExternalPostSummaryAnalytics.md)
 - [Zernio::ExternalPostWebhookPost](docs/ExternalPostWebhookPost.md)
 - [Zernio::FacebookAlbum](docs/FacebookAlbum.md)
 - [Zernio::FacebookBlockedUser](docs/FacebookBlockedUser.md)
 - [Zernio::FacebookBlockedUserRef](docs/FacebookBlockedUserRef.md)
 - [Zernio::FacebookOrInstagramPost](docs/FacebookOrInstagramPost.md)
 - [Zernio::FacebookPageImages](docs/FacebookPageImages.md)
 - [Zernio::FacebookPageInfo](docs/FacebookPageInfo.md)
 - [Zernio::FacebookPlatformData](docs/FacebookPlatformData.md)
 - [Zernio::FacebookPlatformDataFailedCollaboratorsInner](docs/FacebookPlatformDataFailedCollaboratorsInner.md)
 - [Zernio::FacebookPostEarningsResponse](docs/FacebookPostEarningsResponse.md)
 - [Zernio::FacebookPostEarningsResponseMetricsValue](docs/FacebookPostEarningsResponseMetricsValue.md)
 - [Zernio::FacebookPostEarningsResponseUnavailableMetricsInner](docs/FacebookPostEarningsResponseUnavailableMetricsInner.md)
 - [Zernio::FacebookSettings](docs/FacebookSettings.md)
 - [Zernio::FacebookSettingsCarouselCardsInner](docs/FacebookSettingsCarouselCardsInner.md)
 - [Zernio::FacebookTaggedPost](docs/FacebookTaggedPost.md)
 - [Zernio::FacebookTaggedPostFrom](docs/FacebookTaggedPostFrom.md)
 - [Zernio::FacebookVisitorPost](docs/FacebookVisitorPost.md)
 - [Zernio::FacebookVisitorPostFrom](docs/FacebookVisitorPostFrom.md)
 - [Zernio::FacebookVisitorPostMedia](docs/FacebookVisitorPostMedia.md)
 - [Zernio::FacebookVisitorPostMediaMediaItemsInner](docs/FacebookVisitorPostMediaMediaItemsInner.md)
 - [Zernio::FeedbackReceipt](docs/FeedbackReceipt.md)
 - [Zernio::FetchGoogleBusinessVerificationOptions200Response](docs/FetchGoogleBusinessVerificationOptions200Response.md)
 - [Zernio::FetchGoogleBusinessVerificationOptions200ResponseOptionsInner](docs/FetchGoogleBusinessVerificationOptions200ResponseOptionsInner.md)
 - [Zernio::FetchGoogleBusinessVerificationOptionsRequest](docs/FetchGoogleBusinessVerificationOptionsRequest.md)
 - [Zernio::FileItem](docs/FileItem.md)
 - [Zernio::FilePickerSession](docs/FilePickerSession.md)
 - [Zernio::FileShareLink](docs/FileShareLink.md)
 - [Zernio::Fixed](docs/Fixed.md)
 - [Zernio::FlowAutomationDefinition](docs/FlowAutomationDefinition.md)
 - [Zernio::FlowAutomationDefinitionGraph](docs/FlowAutomationDefinitionGraph.md)
 - [Zernio::FlowAutomationDefinitionTrigger](docs/FlowAutomationDefinitionTrigger.md)
 - [Zernio::FollowUser200Response](docs/FollowUser200Response.md)
 - [Zernio::FollowUserRequest](docs/FollowUserRequest.md)
 - [Zernio::FollowerStatsResponse](docs/FollowerStatsResponse.md)
 - [Zernio::FollowerStatsResponseDateRange](docs/FollowerStatsResponseDateRange.md)
 - [Zernio::FollowerStatsResponseStatsValueInner](docs/FollowerStatsResponseStatsValueInner.md)
 - [Zernio::FoodMenu](docs/FoodMenu.md)
 - [Zernio::FoodMenuItem](docs/FoodMenuItem.md)
 - [Zernio::FoodMenuItemAttributes](docs/FoodMenuItemAttributes.md)
 - [Zernio::FoodMenuItemOptionsInner](docs/FoodMenuItemOptionsInner.md)
 - [Zernio::FoodMenuLabel](docs/FoodMenuLabel.md)
 - [Zernio::FoodMenuSection](docs/FoodMenuSection.md)
 - [Zernio::ForwardEmailRequest](docs/ForwardEmailRequest.md)
 - [Zernio::ForwardingRule](docs/ForwardingRule.md)
 - [Zernio::ForwardingRuleAgentPolicy](docs/ForwardingRuleAgentPolicy.md)
 - [Zernio::ForwardingRuleEventValue](docs/ForwardingRuleEventValue.md)
 - [Zernio::ForwardingRuleValueCondition](docs/ForwardingRuleValueCondition.md)
 - [Zernio::ForwardingRuleValueOverride](docs/ForwardingRuleValueOverride.md)
 - [Zernio::FreeBusyError](docs/FreeBusyError.md)
 - [Zernio::FromASharedTemplate](docs/FromASharedTemplate.md)
 - [Zernio::FromAZernioTemplate](docs/FromAZernioTemplate.md)
 - [Zernio::FromYourAutomations](docs/FromYourAutomations.md)
 - [Zernio::GbpFreeFormServiceItemLabel](docs/GbpFreeFormServiceItemLabel.md)
 - [Zernio::GbpMoreHoursType](docs/GbpMoreHoursType.md)
 - [Zernio::GbpServiceType](docs/GbpServiceType.md)
 - [Zernio::GbpSpecialHourPeriod](docs/GbpSpecialHourPeriod.md)
 - [Zernio::GbpSpecialHourPeriodStartDate](docs/GbpSpecialHourPeriodStartDate.md)
 - [Zernio::GbpUpdateFreeFormServiceItemLabel](docs/GbpUpdateFreeFormServiceItemLabel.md)
 - [Zernio::GenerateAdPreviews200Response](docs/GenerateAdPreviews200Response.md)
 - [Zernio::GenerateAdPreviews200ResponsePreviewsInner](docs/GenerateAdPreviews200ResponsePreviewsInner.md)
 - [Zernio::GenerateAdPreviewsRequest](docs/GenerateAdPreviewsRequest.md)
 - [Zernio::GenerateKeywordHistoricalMetrics200Response](docs/GenerateKeywordHistoricalMetrics200Response.md)
 - [Zernio::GenerateKeywordHistoricalMetricsRequest](docs/GenerateKeywordHistoricalMetricsRequest.md)
 - [Zernio::GenerateKeywordIdeas200Response](docs/GenerateKeywordIdeas200Response.md)
 - [Zernio::GenerateKeywordIdeas200ResponsePaging](docs/GenerateKeywordIdeas200ResponsePaging.md)
 - [Zernio::GenerateKeywordIdeasRequest](docs/GenerateKeywordIdeasRequest.md)
 - [Zernio::GeoRestriction](docs/GeoRestriction.md)
 - [Zernio::GetAccount200Response](docs/GetAccount200Response.md)
 - [Zernio::GetAccountHealth200Response](docs/GetAccountHealth200Response.md)
 - [Zernio::GetAccountHealth200ResponseLineWebhook](docs/GetAccountHealth200ResponseLineWebhook.md)
 - [Zernio::GetAccountHealth200ResponseMailbox](docs/GetAccountHealth200ResponseMailbox.md)
 - [Zernio::GetAccountHealth200ResponseMessagingRestriction](docs/GetAccountHealth200ResponseMessagingRestriction.md)
 - [Zernio::GetAccountHealth200ResponsePermissions](docs/GetAccountHealth200ResponsePermissions.md)
 - [Zernio::GetAccountHealth200ResponsePermissionsPostingInner](docs/GetAccountHealth200ResponsePermissionsPostingInner.md)
 - [Zernio::GetAccountHealth200ResponsePlatformConnection](docs/GetAccountHealth200ResponsePlatformConnection.md)
 - [Zernio::GetAccountHealth200ResponsePlatformConnectionMessagingBlockersInner](docs/GetAccountHealth200ResponsePlatformConnectionMessagingBlockersInner.md)
 - [Zernio::GetAccountHealth200ResponsePlatformConnectionMetaError](docs/GetAccountHealth200ResponsePlatformConnectionMetaError.md)
 - [Zernio::GetAccountHealth200ResponseSendCap](docs/GetAccountHealth200ResponseSendCap.md)
 - [Zernio::GetAccountHealth200ResponseTokenStatus](docs/GetAccountHealth200ResponseTokenStatus.md)
 - [Zernio::GetAccountPosts200Response](docs/GetAccountPosts200Response.md)
 - [Zernio::GetAccountPosts200ResponsePagination](docs/GetAccountPosts200ResponsePagination.md)
 - [Zernio::GetAccountPosts200ResponsePostsInner](docs/GetAccountPosts200ResponsePostsInner.md)
 - [Zernio::GetAd200Response](docs/GetAd200Response.md)
 - [Zernio::GetAd200ResponseDarkPost](docs/GetAd200ResponseDarkPost.md)
 - [Zernio::GetAdAccountBilling200Response](docs/GetAdAccountBilling200Response.md)
 - [Zernio::GetAdAccountBilling200ResponseAccountBudgetsInner](docs/GetAdAccountBilling200ResponseAccountBudgetsInner.md)
 - [Zernio::GetAdAccountBilling200ResponseBillingSetupsInner](docs/GetAdAccountBilling200ResponseBillingSetupsInner.md)
 - [Zernio::GetAdAccountBilling200ResponsePaymentsAccountsInner](docs/GetAdAccountBilling200ResponsePaymentsAccountsInner.md)
 - [Zernio::GetAdAccountBilling200ResponsePendingBudgetProposalsInner](docs/GetAdAccountBilling200ResponsePendingBudgetProposalsInner.md)
 - [Zernio::GetAdAccountFinance200Response](docs/GetAdAccountFinance200Response.md)
 - [Zernio::GetAdAccountFinance200ResponseFundingSource](docs/GetAdAccountFinance200ResponseFundingSource.md)
 - [Zernio::GetAdAccountHealth200Response](docs/GetAdAccountHealth200Response.md)
 - [Zernio::GetAdAccountHealth200ResponseBlockersInner](docs/GetAdAccountHealth200ResponseBlockersInner.md)
 - [Zernio::GetAdAccountHealth200ResponseBlockersInnerFix](docs/GetAdAccountHealth200ResponseBlockersInnerFix.md)
 - [Zernio::GetAdAccountHealth200ResponseChecksInner](docs/GetAdAccountHealth200ResponseChecksInner.md)
 - [Zernio::GetAdAccountHierarchy200Response](docs/GetAdAccountHierarchy200Response.md)
 - [Zernio::GetAdAccountHierarchy200ResponseDirectCustomersInner](docs/GetAdAccountHierarchy200ResponseDirectCustomersInner.md)
 - [Zernio::GetAdAccountHierarchy200ResponseDirectCustomersInnerPendingInvitationsInner](docs/GetAdAccountHierarchy200ResponseDirectCustomersInnerPendingInvitationsInner.md)
 - [Zernio::GetAdAccountHierarchy200ResponseRootsInner](docs/GetAdAccountHierarchy200ResponseRootsInner.md)
 - [Zernio::GetAdAccountHierarchy200ResponseRootsInnerManagerLinksInner](docs/GetAdAccountHierarchy200ResponseRootsInnerManagerLinksInner.md)
 - [Zernio::GetAdAccountHierarchy200ResponseUnavailableInner](docs/GetAdAccountHierarchy200ResponseUnavailableInner.md)
 - [Zernio::GetAdAccountLiveEntities200Response](docs/GetAdAccountLiveEntities200Response.md)
 - [Zernio::GetAdAccountLiveEntities200ResponseAdSetsInner](docs/GetAdAccountLiveEntities200ResponseAdSetsInner.md)
 - [Zernio::GetAdAccountLiveEntities200ResponseAdSetsInnerBudget](docs/GetAdAccountLiveEntities200ResponseAdSetsInnerBudget.md)
 - [Zernio::GetAdAccountLiveEntities200ResponseAdSetsInnerSchedule](docs/GetAdAccountLiveEntities200ResponseAdSetsInnerSchedule.md)
 - [Zernio::GetAdAccountLiveEntities200ResponseCampaignsInner](docs/GetAdAccountLiveEntities200ResponseCampaignsInner.md)
 - [Zernio::GetAdAccountLiveEntities200ResponseCampaignsInnerBudget](docs/GetAdAccountLiveEntities200ResponseCampaignsInnerBudget.md)
 - [Zernio::GetAdAccountLiveEntities200ResponseCampaignsInnerSchedule](docs/GetAdAccountLiveEntities200ResponseCampaignsInnerSchedule.md)
 - [Zernio::GetAdAccountLiveEntities200ResponsePaging](docs/GetAdAccountLiveEntities200ResponsePaging.md)
 - [Zernio::GetAdAnalytics202Response](docs/GetAdAnalytics202Response.md)
 - [Zernio::GetAdAudience200Response](docs/GetAdAudience200Response.md)
 - [Zernio::GetAdBudget200Response](docs/GetAdBudget200Response.md)
 - [Zernio::GetAdBudget200ResponseAdBudget](docs/GetAdBudget200ResponseAdBudget.md)
 - [Zernio::GetAdBudget200ResponseAdBudgetAccountsInner](docs/GetAdBudget200ResponseAdBudgetAccountsInner.md)
 - [Zernio::GetAdBudget200ResponseAdBudgetAccountsInnerAllOfDailyBudgetLimit](docs/GetAdBudget200ResponseAdBudgetAccountsInnerAllOfDailyBudgetLimit.md)
 - [Zernio::GetAdBudget200ResponseAdBudgetAccountsInnerAllOfPause](docs/GetAdBudget200ResponseAdBudgetAccountsInnerAllOfPause.md)
 - [Zernio::GetAdBudget200ResponseAdBudgetEnrollment](docs/GetAdBudget200ResponseAdBudgetEnrollment.md)
 - [Zernio::GetAdBudget200ResponseAdBudgetNegativeBreakdown](docs/GetAdBudget200ResponseAdBudgetNegativeBreakdown.md)
 - [Zernio::GetAdCampaignDetails200Response](docs/GetAdCampaignDetails200Response.md)
 - [Zernio::GetAdCatalogBatch200Response](docs/GetAdCatalogBatch200Response.md)
 - [Zernio::GetAdCatalogBatch200ResponseBatch](docs/GetAdCatalogBatch200ResponseBatch.md)
 - [Zernio::GetAdCatalogBatch200ResponseBatchErrorsInner](docs/GetAdCatalogBatch200ResponseBatchErrorsInner.md)
 - [Zernio::GetAdChange200Response](docs/GetAdChange200Response.md)
 - [Zernio::GetAdComments200Response](docs/GetAdComments200Response.md)
 - [Zernio::GetAdComments200ResponseMeta](docs/GetAdComments200ResponseMeta.md)
 - [Zernio::GetAdComments200ResponsePagination](docs/GetAdComments200ResponsePagination.md)
 - [Zernio::GetAdConversionDestination200Response](docs/GetAdConversionDestination200Response.md)
 - [Zernio::GetAdConversionMetrics200Response](docs/GetAdConversionMetrics200Response.md)
 - [Zernio::GetAdConversionMetrics200ResponseRowsInner](docs/GetAdConversionMetrics200ResponseRowsInner.md)
 - [Zernio::GetAdConversionMetrics200ResponseRowsInnerMetricsValue](docs/GetAdConversionMetrics200ResponseRowsInnerMetricsValue.md)
 - [Zernio::GetAdCreative200Response](docs/GetAdCreative200Response.md)
 - [Zernio::GetAdInsightsReport200Response](docs/GetAdInsightsReport200Response.md)
 - [Zernio::GetAdInsightsReport200ResponsePaging](docs/GetAdInsightsReport200ResponsePaging.md)
 - [Zernio::GetAdMedia200Response](docs/GetAdMedia200Response.md)
 - [Zernio::GetAdMedia200ResponseMediaInner](docs/GetAdMedia200ResponseMediaInner.md)
 - [Zernio::GetAdNegativeKeywordList200Response](docs/GetAdNegativeKeywordList200Response.md)
 - [Zernio::GetAdNegativeKeywordList200ResponseList](docs/GetAdNegativeKeywordList200ResponseList.md)
 - [Zernio::GetAdPreviews200Response](docs/GetAdPreviews200Response.md)
 - [Zernio::GetAdPreviews200ResponsePreviewsInner](docs/GetAdPreviews200ResponsePreviewsInner.md)
 - [Zernio::GetAdReview200Response](docs/GetAdReview200Response.md)
 - [Zernio::GetAdReview200ResponseReview](docs/GetAdReview200ResponseReview.md)
 - [Zernio::GetAdReview200ResponseReviewAssetGroup](docs/GetAdReview200ResponseReviewAssetGroup.md)
 - [Zernio::GetAdReview200ResponseReviewAssetGroupAssetsInner](docs/GetAdReview200ResponseReviewAssetGroupAssetsInner.md)
 - [Zernio::GetAdReview200ResponseReviewRejectionsInner](docs/GetAdReview200ResponseReviewRejectionsInner.md)
 - [Zernio::GetAdReview200ResponseReviewRejectionsInnerContent](docs/GetAdReview200ResponseReviewRejectionsInnerContent.md)
 - [Zernio::GetAdReview200ResponseReviewReviewFeedback](docs/GetAdReview200ResponseReviewReviewFeedback.md)
 - [Zernio::GetAdRuleHourlyWindows200Response](docs/GetAdRuleHourlyWindows200Response.md)
 - [Zernio::GetAdSetDetails200Response](docs/GetAdSetDetails200Response.md)
 - [Zernio::GetAdSetTargeting200Response](docs/GetAdSetTargeting200Response.md)
 - [Zernio::GetAdSetTargeting200ResponseCreativesInner](docs/GetAdSetTargeting200ResponseCreativesInner.md)
 - [Zernio::GetAdSetTargeting200ResponseCreativesInnerCreative](docs/GetAdSetTargeting200ResponseCreativesInnerCreative.md)
 - [Zernio::GetAdSetTargeting200ResponseUnmappedTargeting](docs/GetAdSetTargeting200ResponseUnmappedTargeting.md)
 - [Zernio::GetAdSetTargeting200ResponseUnmappedTargetingInclude](docs/GetAdSetTargeting200ResponseUnmappedTargetingInclude.md)
 - [Zernio::GetAdSetTargeting200ResponseUnmappedTargetingIncludeAndInner](docs/GetAdSetTargeting200ResponseUnmappedTargetingIncludeAndInner.md)
 - [Zernio::GetAdSpendStatement200Response](docs/GetAdSpendStatement200Response.md)
 - [Zernio::GetAdSpendStatement200ResponseAccountsInner](docs/GetAdSpendStatement200ResponseAccountsInner.md)
 - [Zernio::GetAdSpendStatement200ResponseAccountsInnerDaysInner](docs/GetAdSpendStatement200ResponseAccountsInnerDaysInner.md)
 - [Zernio::GetAdSpendStatement200ResponseBusinessesInner](docs/GetAdSpendStatement200ResponseBusinessesInner.md)
 - [Zernio::GetAdTrackingTags200Response](docs/GetAdTrackingTags200Response.md)
 - [Zernio::GetAdTree202Response](docs/GetAdTree202Response.md)
 - [Zernio::GetAdVideoStatus200Response](docs/GetAdVideoStatus200Response.md)
 - [Zernio::GetAdVideoStatus200ResponseVideo](docs/GetAdVideoStatus200ResponseVideo.md)
 - [Zernio::GetAdsActivityLog200Response](docs/GetAdsActivityLog200Response.md)
 - [Zernio::GetAdsActivityLog200ResponsePaging](docs/GetAdsActivityLog200ResponsePaging.md)
 - [Zernio::GetAdsAddonAccess200Response](docs/GetAdsAddonAccess200Response.md)
 - [Zernio::GetAdsSearchTerms200Response](docs/GetAdsSearchTerms200Response.md)
 - [Zernio::GetAdsSearchTerms200ResponseDataInner](docs/GetAdsSearchTerms200ResponseDataInner.md)
 - [Zernio::GetAdsSearchTerms200ResponsePaging](docs/GetAdsSearchTerms200ResponsePaging.md)
 - [Zernio::GetAdsTimeline202Response](docs/GetAdsTimeline202Response.md)
 - [Zernio::GetAllAccountsHealth200Response](docs/GetAllAccountsHealth200Response.md)
 - [Zernio::GetAllAccountsHealth200ResponseAccountsInner](docs/GetAllAccountsHealth200ResponseAccountsInner.md)
 - [Zernio::GetAllAccountsHealth200ResponseAccountsInnerAnalyticsSync](docs/GetAllAccountsHealth200ResponseAccountsInnerAnalyticsSync.md)
 - [Zernio::GetAllAccountsHealth200ResponseAccountsInnerMessagingRestriction](docs/GetAllAccountsHealth200ResponseAccountsInnerMessagingRestriction.md)
 - [Zernio::GetAllAccountsHealth200ResponseAccountsInnerPublishingRestriction](docs/GetAllAccountsHealth200ResponseAccountsInnerPublishingRestriction.md)
 - [Zernio::GetAllAccountsHealth200ResponseSummary](docs/GetAllAccountsHealth200ResponseSummary.md)
 - [Zernio::GetAmazonAdsConnectUrl200Response](docs/GetAmazonAdsConnectUrl200Response.md)
 - [Zernio::GetAnalytics200Response](docs/GetAnalytics200Response.md)
 - [Zernio::GetAnalytics400Response](docs/GetAnalytics400Response.md)
 - [Zernio::GetAnalytics402Response](docs/GetAnalytics402Response.md)
 - [Zernio::GetAnalyticsAddonAccess200Response](docs/GetAnalyticsAddonAccess200Response.md)
 - [Zernio::GetAnalyticsAddonAccess200ResponseAnalytics](docs/GetAnalyticsAddonAccess200ResponseAnalytics.md)
 - [Zernio::GetAnalyticsAddonAccess200ResponseAppSumoTier](docs/GetAnalyticsAddonAccess200ResponseAppSumoTier.md)
 - [Zernio::GetAnalyticsAddonAccess200ResponsePlan](docs/GetAnalyticsAddonAccess200ResponsePlan.md)
 - [Zernio::GetAnalyticsDashboard200Response](docs/GetAnalyticsDashboard200Response.md)
 - [Zernio::GetAnalyticsDashboard200ResponseDailyInner](docs/GetAnalyticsDashboard200ResponseDailyInner.md)
 - [Zernio::GetAnalyticsDashboard200ResponseDateRange](docs/GetAnalyticsDashboard200ResponseDateRange.md)
 - [Zernio::GetAutomationApproval200Response](docs/GetAutomationApproval200Response.md)
 - [Zernio::GetAutomationCatalog200Response](docs/GetAutomationCatalog200Response.md)
 - [Zernio::GetAutomationCatalog200ResponseSubjectsInner](docs/GetAutomationCatalog200ResponseSubjectsInner.md)
 - [Zernio::GetAutomationCatalog200ResponseSubjectsInnerMetricsInner](docs/GetAutomationCatalog200ResponseSubjectsInnerMetricsInner.md)
 - [Zernio::GetAutomationCatalog200ResponseSubjectsInnerStepsInner](docs/GetAutomationCatalog200ResponseSubjectsInnerStepsInner.md)
 - [Zernio::GetAutomationCatalog200ResponseTriggersInner](docs/GetAutomationCatalog200ResponseTriggersInner.md)
 - [Zernio::GetAutomationCatalog200ResponseTriggersInnerFactsInner](docs/GetAutomationCatalog200ResponseTriggersInnerFactsInner.md)
 - [Zernio::GetAutomationControls200Response](docs/GetAutomationControls200Response.md)
 - [Zernio::GetAutomationRun200Response](docs/GetAutomationRun200Response.md)
 - [Zernio::GetAutomationTestSample200Response](docs/GetAutomationTestSample200Response.md)
 - [Zernio::GetAutomationTestSample200ResponseSample](docs/GetAutomationTestSample200ResponseSample.md)
 - [Zernio::GetBalance200Response](docs/GetBalance200Response.md)
 - [Zernio::GetBalance200ResponseHeld](docs/GetBalance200ResponseHeld.md)
 - [Zernio::GetBalance200ResponseNegativeBreakdown](docs/GetBalance200ResponseNegativeBreakdown.md)
 - [Zernio::GetBalance200ResponsePayoutLocksInner](docs/GetBalance200ResponsePayoutLocksInner.md)
 - [Zernio::GetBalance200ResponsePendingReleasesInner](docs/GetBalance200ResponsePendingReleasesInner.md)
 - [Zernio::GetBalance200ResponseRecentCreditRechargesInner](docs/GetBalance200ResponseRecentCreditRechargesInner.md)
 - [Zernio::GetBestTimeToPost200Response](docs/GetBestTimeToPost200Response.md)
 - [Zernio::GetBestTimeToPost200ResponseSlotsInner](docs/GetBestTimeToPost200ResponseSlotsInner.md)
 - [Zernio::GetBestTimeToPost403Response](docs/GetBestTimeToPost403Response.md)
 - [Zernio::GetBlog200Response](docs/GetBlog200Response.md)
 - [Zernio::GetBlueskySettings200Response](docs/GetBlueskySettings200Response.md)
 - [Zernio::GetBroadcast200Response](docs/GetBroadcast200Response.md)
 - [Zernio::GetBroadcast200ResponseBroadcast](docs/GetBroadcast200ResponseBroadcast.md)
 - [Zernio::GetBroadcast200ResponseBroadcastMessage](docs/GetBroadcast200ResponseBroadcastMessage.md)
 - [Zernio::GetBroadcast200ResponseBroadcastSegmentFilters](docs/GetBroadcast200ResponseBroadcastSegmentFilters.md)
 - [Zernio::GetBroadcast200ResponseBroadcastTemplate](docs/GetBroadcast200ResponseBroadcastTemplate.md)
 - [Zernio::GetBusinessAgentBudget200Response](docs/GetBusinessAgentBudget200Response.md)
 - [Zernio::GetBusinessAgentConnectorLogs200Response](docs/GetBusinessAgentConnectorLogs200Response.md)
 - [Zernio::GetCall200Response](docs/GetCall200Response.md)
 - [Zernio::GetCallsUsage200Response](docs/GetCallsUsage200Response.md)
 - [Zernio::GetCallsUsage200ResponseGroupsInner](docs/GetCallsUsage200ResponseGroupsInner.md)
 - [Zernio::GetCallsUsage200ResponseTotals](docs/GetCallsUsage200ResponseTotals.md)
 - [Zernio::GetCampaignAdResults200Response](docs/GetCampaignAdResults200Response.md)
 - [Zernio::GetCampaignAdSchedule200Response](docs/GetCampaignAdSchedule200Response.md)
 - [Zernio::GetCampaignAdSchedule200ResponsePerformance](docs/GetCampaignAdSchedule200ResponsePerformance.md)
 - [Zernio::GetCampaignAdSchedule200ResponsePerformanceByDayOfWeekInner](docs/GetCampaignAdSchedule200ResponsePerformanceByDayOfWeekInner.md)
 - [Zernio::GetCampaignAdSchedule200ResponsePerformanceByHourInner](docs/GetCampaignAdSchedule200ResponsePerformanceByHourInner.md)
 - [Zernio::GetCampaignAnalytics202Response](docs/GetCampaignAnalytics202Response.md)
 - [Zernio::GetCampaignBidding200Response](docs/GetCampaignBidding200Response.md)
 - [Zernio::GetCampaignConversionGoals200Response](docs/GetCampaignConversionGoals200Response.md)
 - [Zernio::GetCampaignDraft200Response](docs/GetCampaignDraft200Response.md)
 - [Zernio::GetCampaignManagerFloodlightReport200Response](docs/GetCampaignManagerFloodlightReport200Response.md)
 - [Zernio::GetCampaignManagerFloodlightReport200ResponseDataInner](docs/GetCampaignManagerFloodlightReport200ResponseDataInner.md)
 - [Zernio::GetCampaignManagerStandardReport200Response](docs/GetCampaignManagerStandardReport200Response.md)
 - [Zernio::GetCampaignManagerStandardReport200ResponseDataInner](docs/GetCampaignManagerStandardReport200ResponseDataInner.md)
 - [Zernio::GetCampaignParticipant200Response](docs/GetCampaignParticipant200Response.md)
 - [Zernio::GetCampaignReport200Response](docs/GetCampaignReport200Response.md)
 - [Zernio::GetCampaignResultEvents200Response](docs/GetCampaignResultEvents200Response.md)
 - [Zernio::GetCampaignResultsTotals200Response](docs/GetCampaignResultsTotals200Response.md)
 - [Zernio::GetCampaignResultsUpload200Response](docs/GetCampaignResultsUpload200Response.md)
 - [Zernio::GetCampaignResultsUpload200ResponseUnmatchedInner](docs/GetCampaignResultsUpload200ResponseUnmatchedInner.md)
 - [Zernio::GetCampaignSubmission200Response](docs/GetCampaignSubmission200Response.md)
 - [Zernio::GetCampaignTargeting200Response](docs/GetCampaignTargeting200Response.md)
 - [Zernio::GetCampaignTargeting200ResponseDevicesInner](docs/GetCampaignTargeting200ResponseDevicesInner.md)
 - [Zernio::GetCampaignTargeting200ResponseExcludedLocationsInner](docs/GetCampaignTargeting200ResponseExcludedLocationsInner.md)
 - [Zernio::GetCampaignTargeting200ResponseLanguagesInner](docs/GetCampaignTargeting200ResponseLanguagesInner.md)
 - [Zernio::GetCampaignTargeting200ResponseLocationsInner](docs/GetCampaignTargeting200ResponseLocationsInner.md)
 - [Zernio::GetCommentAutomation200Response](docs/GetCommentAutomation200Response.md)
 - [Zernio::GetCommentAutomation200ResponseAutomation](docs/GetCommentAutomation200ResponseAutomation.md)
 - [Zernio::GetCommentLinkTracking200Response](docs/GetCommentLinkTracking200Response.md)
 - [Zernio::GetCommerceCustomer200Response](docs/GetCommerceCustomer200Response.md)
 - [Zernio::GetCommerceOrder200Response](docs/GetCommerceOrder200Response.md)
 - [Zernio::GetCommerceStore200Response](docs/GetCommerceStore200Response.md)
 - [Zernio::GetConnectUrl200Response](docs/GetConnectUrl200Response.md)
 - [Zernio::GetContact200Response](docs/GetContact200Response.md)
 - [Zernio::GetContact200ResponseChannelsInner](docs/GetContact200ResponseChannelsInner.md)
 - [Zernio::GetContact200ResponseContact](docs/GetContact200ResponseContact.md)
 - [Zernio::GetContactChannels200Response](docs/GetContactChannels200Response.md)
 - [Zernio::GetContactChannels200ResponseChannelsInner](docs/GetContactChannels200ResponseChannelsInner.md)
 - [Zernio::GetContentDecay200Response](docs/GetContentDecay200Response.md)
 - [Zernio::GetContentDecay200ResponseBucketsInner](docs/GetContentDecay200ResponseBucketsInner.md)
 - [Zernio::GetContentFormatBreakdown200Response](docs/GetContentFormatBreakdown200Response.md)
 - [Zernio::GetContentFormatBreakdown200ResponseFormatsInner](docs/GetContentFormatBreakdown200ResponseFormatsInner.md)
 - [Zernio::GetContentFormatBreakdown200ResponseOverall](docs/GetContentFormatBreakdown200ResponseOverall.md)
 - [Zernio::GetConversionPaths200Response](docs/GetConversionPaths200Response.md)
 - [Zernio::GetConversionPaths200ResponsePathsInner](docs/GetConversionPaths200ResponsePathsInner.md)
 - [Zernio::GetConversionsQuality200Response](docs/GetConversionsQuality200Response.md)
 - [Zernio::GetConversionsQuality200ResponseRowsInner](docs/GetConversionsQuality200ResponseRowsInner.md)
 - [Zernio::GetConversionsQuality200ResponseRowsInnerMatchKeysInner](docs/GetConversionsQuality200ResponseRowsInnerMatchKeysInner.md)
 - [Zernio::GetCreatorPayouts200Response](docs/GetCreatorPayouts200Response.md)
 - [Zernio::GetCreatorPortal200Response](docs/GetCreatorPortal200Response.md)
 - [Zernio::GetCrmDeal200Response](docs/GetCrmDeal200Response.md)
 - [Zernio::GetCurrentUser200Response](docs/GetCurrentUser200Response.md)
 - [Zernio::GetDailyMetrics200Response](docs/GetDailyMetrics200Response.md)
 - [Zernio::GetDailyMetrics200ResponseDailyDataInner](docs/GetDailyMetrics200ResponseDailyDataInner.md)
 - [Zernio::GetDailyMetrics200ResponseDailyDataInnerMetrics](docs/GetDailyMetrics200ResponseDailyDataInnerMetrics.md)
 - [Zernio::GetDailyMetrics200ResponsePlatformBreakdownInner](docs/GetDailyMetrics200ResponsePlatformBreakdownInner.md)
 - [Zernio::GetDailyMetrics200ResponseTotals](docs/GetDailyMetrics200ResponseTotals.md)
 - [Zernio::GetDiscordChannels200Response](docs/GetDiscordChannels200Response.md)
 - [Zernio::GetDiscordChannels200ResponseChannelsInner](docs/GetDiscordChannels200ResponseChannelsInner.md)
 - [Zernio::GetDiscordGuildMember200Response](docs/GetDiscordGuildMember200Response.md)
 - [Zernio::GetDiscordSettings200Response](docs/GetDiscordSettings200Response.md)
 - [Zernio::GetDiscordSettings200ResponseAccount](docs/GetDiscordSettings200ResponseAccount.md)
 - [Zernio::GetDsaDefaults200Response](docs/GetDsaDefaults200Response.md)
 - [Zernio::GetDsaDefaults200ResponseDsaDefaults](docs/GetDsaDefaults200ResponseDsaDefaults.md)
 - [Zernio::GetDsaRecommendations200Response](docs/GetDsaRecommendations200Response.md)
 - [Zernio::GetEmailConnectUrl200Response](docs/GetEmailConnectUrl200Response.md)
 - [Zernio::GetEmailThread200Response](docs/GetEmailThread200Response.md)
 - [Zernio::GetEmailThread200ResponseData](docs/GetEmailThread200ResponseData.md)
 - [Zernio::GetEvent200Response](docs/GetEvent200Response.md)
 - [Zernio::GetEvent200ResponseAfterInner](docs/GetEvent200ResponseAfterInner.md)
 - [Zernio::GetEvent200ResponseDeliveriesInner](docs/GetEvent200ResponseDeliveriesInner.md)
 - [Zernio::GetEvent200ResponseTouchesInner](docs/GetEvent200ResponseTouchesInner.md)
 - [Zernio::GetEvent200ResponseTouchesInnerDetail](docs/GetEvent200ResponseTouchesInnerDetail.md)
 - [Zernio::GetEventsAccuracy200Response](docs/GetEventsAccuracy200Response.md)
 - [Zernio::GetEventsAccuracy200ResponseDestinationsInner](docs/GetEventsAccuracy200ResponseDestinationsInner.md)
 - [Zernio::GetEventsAccuracy200ResponseDestinationsInnerDeliveries](docs/GetEventsAccuracy200ResponseDestinationsInnerDeliveries.md)
 - [Zernio::GetEventsAccuracy200ResponseDestinationsInnerFailureReasonsInner](docs/GetEventsAccuracy200ResponseDestinationsInnerFailureReasonsInner.md)
 - [Zernio::GetEventsAccuracy200ResponseDestinationsInnerMatch](docs/GetEventsAccuracy200ResponseDestinationsInnerMatch.md)
 - [Zernio::GetEventsOverview200Response](docs/GetEventsOverview200Response.md)
 - [Zernio::GetEventsOverview200ResponseEventNamesInner](docs/GetEventsOverview200ResponseEventNamesInner.md)
 - [Zernio::GetEventsOverview200ResponsePlatformsInner](docs/GetEventsOverview200ResponsePlatformsInner.md)
 - [Zernio::GetEventsOverview200ResponsePlatformsInnerDroppedToday](docs/GetEventsOverview200ResponsePlatformsInnerDroppedToday.md)
 - [Zernio::GetEventsOverview200ResponsePlatformsInnerWarningsInner](docs/GetEventsOverview200ResponsePlatformsInnerWarningsInner.md)
 - [Zernio::GetEventsOverview200ResponseSitesInner](docs/GetEventsOverview200ResponseSitesInner.md)
 - [Zernio::GetEventsOverview200ResponseSitesInnerTotals](docs/GetEventsOverview200ResponseSitesInnerTotals.md)
 - [Zernio::GetEventsOverview200ResponseSourcesInner](docs/GetEventsOverview200ResponseSourcesInner.md)
 - [Zernio::GetEventsOverview200ResponseToday](docs/GetEventsOverview200ResponseToday.md)
 - [Zernio::GetEventsOverview200ResponseWebsite](docs/GetEventsOverview200ResponseWebsite.md)
 - [Zernio::GetEventsOverview200ResponseWebsiteStepsInner](docs/GetEventsOverview200ResponseWebsiteStepsInner.md)
 - [Zernio::GetEventsOverviewDaily200Response](docs/GetEventsOverviewDaily200Response.md)
 - [Zernio::GetEventsOverviewDaily200ResponseBreakdown](docs/GetEventsOverviewDaily200ResponseBreakdown.md)
 - [Zernio::GetEventsOverviewDaily200ResponseBreakdownAssistantsInner](docs/GetEventsOverviewDaily200ResponseBreakdownAssistantsInner.md)
 - [Zernio::GetEventsOverviewDaily200ResponseBreakdownAssistantsInnerCreditValue](docs/GetEventsOverviewDaily200ResponseBreakdownAssistantsInnerCreditValue.md)
 - [Zernio::GetEventsOverviewDaily200ResponseBreakdownCampaignsInner](docs/GetEventsOverviewDaily200ResponseBreakdownCampaignsInner.md)
 - [Zernio::GetEventsOverviewDaily200ResponseBreakdownEventsInner](docs/GetEventsOverviewDaily200ResponseBreakdownEventsInner.md)
 - [Zernio::GetEventsOverviewDaily200ResponseBreakdownSourcesInner](docs/GetEventsOverviewDaily200ResponseBreakdownSourcesInner.md)
 - [Zernio::GetEventsOverviewDaily200ResponseDaysInner](docs/GetEventsOverviewDaily200ResponseDaysInner.md)
 - [Zernio::GetEventsOverviewDaily200ResponseDuplicatesRemoved](docs/GetEventsOverviewDaily200ResponseDuplicatesRemoved.md)
 - [Zernio::GetEventsOverviewDaily200ResponsePixelMissedInner](docs/GetEventsOverviewDaily200ResponsePixelMissedInner.md)
 - [Zernio::GetEventsOverviewDaily200ResponsePixelMissedInnerDaysInner](docs/GetEventsOverviewDaily200ResponsePixelMissedInnerDaysInner.md)
 - [Zernio::GetEventsOverviewDaily200ResponsePlatformsInner](docs/GetEventsOverviewDaily200ResponsePlatformsInner.md)
 - [Zernio::GetEventsOverviewDaily200ResponsePlatformsInnerDaysInner](docs/GetEventsOverviewDaily200ResponsePlatformsInnerDaysInner.md)
 - [Zernio::GetEventsOverviewDaily200ResponsePrevious](docs/GetEventsOverviewDaily200ResponsePrevious.md)
 - [Zernio::GetEventsOverviewDaily200ResponseTotals](docs/GetEventsOverviewDaily200ResponseTotals.md)
 - [Zernio::GetFacebookDemographics200Response](docs/GetFacebookDemographics200Response.md)
 - [Zernio::GetFacebookDemographics200ResponseDemographics](docs/GetFacebookDemographics200ResponseDemographics.md)
 - [Zernio::GetFacebookDemographics200ResponseDemographicsCountryInner](docs/GetFacebookDemographics200ResponseDemographicsCountryInner.md)
 - [Zernio::GetFacebookPages200Response](docs/GetFacebookPages200Response.md)
 - [Zernio::GetFacebookPages200ResponsePagesInner](docs/GetFacebookPages200ResponsePagesInner.md)
 - [Zernio::GetFacebookPages200ResponsePagesInnerInstagramAccount](docs/GetFacebookPages200ResponsePagesInnerInstagramAccount.md)
 - [Zernio::GetFacebookPostReactions200Response](docs/GetFacebookPostReactions200Response.md)
 - [Zernio::GetFacebookPostReactions200ResponseBreakdown](docs/GetFacebookPostReactions200ResponseBreakdown.md)
 - [Zernio::GetFileShareLink200Response](docs/GetFileShareLink200Response.md)
 - [Zernio::GetFollowerStats403Response](docs/GetFollowerStats403Response.md)
 - [Zernio::GetGmbAttributeMetadata200Response](docs/GetGmbAttributeMetadata200Response.md)
 - [Zernio::GetGmbAttributeMetadata200ResponseAttributeMetadataInner](docs/GetGmbAttributeMetadata200ResponseAttributeMetadataInner.md)
 - [Zernio::GetGmbAttributeMetadata200ResponseAttributeMetadataInnerValueMetadataInner](docs/GetGmbAttributeMetadata200ResponseAttributeMetadataInnerValueMetadataInner.md)
 - [Zernio::GetGmbLocations200Response](docs/GetGmbLocations200Response.md)
 - [Zernio::GetGmbLocations200ResponseLocationsInner](docs/GetGmbLocations200ResponseLocationsInner.md)
 - [Zernio::GetGohighlevelConnectUrl200Response](docs/GetGohighlevelConnectUrl200Response.md)
 - [Zernio::GetGohighlevelSettings200Response](docs/GetGohighlevelSettings200Response.md)
 - [Zernio::GetGoogleAnalyticsConnectUrl200Response](docs/GetGoogleAnalyticsConnectUrl200Response.md)
 - [Zernio::GetGoogleAnalyticsMetadata200Response](docs/GetGoogleAnalyticsMetadata200Response.md)
 - [Zernio::GetGoogleAnalyticsMetadata200ResponseDimensionsInner](docs/GetGoogleAnalyticsMetadata200ResponseDimensionsInner.md)
 - [Zernio::GetGoogleAnalyticsMetadata200ResponseMetricsInner](docs/GetGoogleAnalyticsMetadata200ResponseMetricsInner.md)
 - [Zernio::GetGoogleAssetGroup200Response](docs/GetGoogleAssetGroup200Response.md)
 - [Zernio::GetGoogleBusinessAttributes200Response](docs/GetGoogleBusinessAttributes200Response.md)
 - [Zernio::GetGoogleBusinessAttributes200ResponseAttributesInner](docs/GetGoogleBusinessAttributes200ResponseAttributesInner.md)
 - [Zernio::GetGoogleBusinessAttributes200ResponseAttributesInnerRepeatedEnumValue](docs/GetGoogleBusinessAttributes200ResponseAttributesInnerRepeatedEnumValue.md)
 - [Zernio::GetGoogleBusinessFoodMenus200Response](docs/GetGoogleBusinessFoodMenus200Response.md)
 - [Zernio::GetGoogleBusinessLocationDetails200Response](docs/GetGoogleBusinessLocationDetails200Response.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseAdWordsLocationExtensions](docs/GetGoogleBusinessLocationDetails200ResponseAdWordsLocationExtensions.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseCategories](docs/GetGoogleBusinessLocationDetails200ResponseCategories.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseCategoriesAdditionalCategoriesInner](docs/GetGoogleBusinessLocationDetails200ResponseCategoriesAdditionalCategoriesInner.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseCategoriesPrimaryCategory](docs/GetGoogleBusinessLocationDetails200ResponseCategoriesPrimaryCategory.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseLatlng](docs/GetGoogleBusinessLocationDetails200ResponseLatlng.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseLocation](docs/GetGoogleBusinessLocationDetails200ResponseLocation.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseMetadata](docs/GetGoogleBusinessLocationDetails200ResponseMetadata.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseMoreHoursInner](docs/GetGoogleBusinessLocationDetails200ResponseMoreHoursInner.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseMoreHoursInnerPeriodsInner](docs/GetGoogleBusinessLocationDetails200ResponseMoreHoursInnerPeriodsInner.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseMoreHoursInnerPeriodsInnerOpenTime](docs/GetGoogleBusinessLocationDetails200ResponseMoreHoursInnerPeriodsInnerOpenTime.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseOpenInfo](docs/GetGoogleBusinessLocationDetails200ResponseOpenInfo.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponsePhoneNumbers](docs/GetGoogleBusinessLocationDetails200ResponsePhoneNumbers.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseProfile](docs/GetGoogleBusinessLocationDetails200ResponseProfile.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseRegularHours](docs/GetGoogleBusinessLocationDetails200ResponseRegularHours.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseRegularHoursPeriodsInner](docs/GetGoogleBusinessLocationDetails200ResponseRegularHoursPeriodsInner.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseRelationshipData](docs/GetGoogleBusinessLocationDetails200ResponseRelationshipData.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseRelationshipDataParentLocation](docs/GetGoogleBusinessLocationDetails200ResponseRelationshipDataParentLocation.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseServiceArea](docs/GetGoogleBusinessLocationDetails200ResponseServiceArea.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseServiceAreaPlaces](docs/GetGoogleBusinessLocationDetails200ResponseServiceAreaPlaces.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseServiceAreaPlacesPlaceInfosInner](docs/GetGoogleBusinessLocationDetails200ResponseServiceAreaPlacesPlaceInfosInner.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseServiceItemsInner](docs/GetGoogleBusinessLocationDetails200ResponseServiceItemsInner.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseServiceItemsInnerFreeFormServiceItem](docs/GetGoogleBusinessLocationDetails200ResponseServiceItemsInnerFreeFormServiceItem.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseServiceItemsInnerPrice](docs/GetGoogleBusinessLocationDetails200ResponseServiceItemsInnerPrice.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseServiceItemsInnerStructuredServiceItem](docs/GetGoogleBusinessLocationDetails200ResponseServiceItemsInnerStructuredServiceItem.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseSpecialHours](docs/GetGoogleBusinessLocationDetails200ResponseSpecialHours.md)
 - [Zernio::GetGoogleBusinessLocationDetails200ResponseStorefrontAddress](docs/GetGoogleBusinessLocationDetails200ResponseStorefrontAddress.md)
 - [Zernio::GetGoogleBusinessPerformance200Response](docs/GetGoogleBusinessPerformance200Response.md)
 - [Zernio::GetGoogleBusinessPerformance200ResponseDateRange](docs/GetGoogleBusinessPerformance200ResponseDateRange.md)
 - [Zernio::GetGoogleBusinessPerformance200ResponseMetricsValue](docs/GetGoogleBusinessPerformance200ResponseMetricsValue.md)
 - [Zernio::GetGoogleBusinessPerformance200ResponseMetricsValueValuesInner](docs/GetGoogleBusinessPerformance200ResponseMetricsValueValuesInner.md)
 - [Zernio::GetGoogleBusinessPerformance400Response](docs/GetGoogleBusinessPerformance400Response.md)
 - [Zernio::GetGoogleBusinessReview200Response](docs/GetGoogleBusinessReview200Response.md)
 - [Zernio::GetGoogleBusinessReviews200Response](docs/GetGoogleBusinessReviews200Response.md)
 - [Zernio::GetGoogleBusinessSearchKeywords200Response](docs/GetGoogleBusinessSearchKeywords200Response.md)
 - [Zernio::GetGoogleBusinessSearchKeywords200ResponseKeywordsInner](docs/GetGoogleBusinessSearchKeywords200ResponseKeywordsInner.md)
 - [Zernio::GetGoogleBusinessSearchKeywords200ResponseMonthRange](docs/GetGoogleBusinessSearchKeywords200ResponseMonthRange.md)
 - [Zernio::GetGoogleBusinessSearchKeywords400Response](docs/GetGoogleBusinessSearchKeywords400Response.md)
 - [Zernio::GetGoogleBusinessServices200Response](docs/GetGoogleBusinessServices200Response.md)
 - [Zernio::GetGoogleBusinessServices200ResponseServicesInner](docs/GetGoogleBusinessServices200ResponseServicesInner.md)
 - [Zernio::GetGoogleBusinessServices200ResponseServicesInnerFreeFormServiceItem](docs/GetGoogleBusinessServices200ResponseServicesInnerFreeFormServiceItem.md)
 - [Zernio::GetGoogleBusinessServices200ResponseServicesInnerFreeFormServiceItemLabel](docs/GetGoogleBusinessServices200ResponseServicesInnerFreeFormServiceItemLabel.md)
 - [Zernio::GetGoogleBusinessServices200ResponseServicesInnerPrice](docs/GetGoogleBusinessServices200ResponseServicesInnerPrice.md)
 - [Zernio::GetGoogleBusinessVerifications200Response](docs/GetGoogleBusinessVerifications200Response.md)
 - [Zernio::GetGoogleBusinessVerifications200ResponseVerificationsInner](docs/GetGoogleBusinessVerifications200ResponseVerificationsInner.md)
 - [Zernio::GetGoogleBusinessVerifications200ResponseVoiceOfMerchantState](docs/GetGoogleBusinessVerifications200ResponseVoiceOfMerchantState.md)
 - [Zernio::GetGoogleBusinessVerifications200ResponseVoiceOfMerchantStateVerify](docs/GetGoogleBusinessVerifications200ResponseVoiceOfMerchantStateVerify.md)
 - [Zernio::GetHubSpotConnectUrl200Response](docs/GetHubSpotConnectUrl200Response.md)
 - [Zernio::GetHubSpotSettings200Response](docs/GetHubSpotSettings200Response.md)
 - [Zernio::GetImessageGroup200Response](docs/GetImessageGroup200Response.md)
 - [Zernio::GetImessageGroup200ResponseGroup](docs/GetImessageGroup200ResponseGroup.md)
 - [Zernio::GetImessageSender200Response](docs/GetImessageSender200Response.md)
 - [Zernio::GetImessageSender200ResponseHealth](docs/GetImessageSender200ResponseHealth.md)
 - [Zernio::GetInboxAddonAccess200Response](docs/GetInboxAddonAccess200Response.md)
 - [Zernio::GetInboxAddonAccess200ResponseSubscription](docs/GetInboxAddonAccess200ResponseSubscription.md)
 - [Zernio::GetInboxConversation200Response](docs/GetInboxConversation200Response.md)
 - [Zernio::GetInboxConversation200ResponseData](docs/GetInboxConversation200ResponseData.md)
 - [Zernio::GetInboxConversationAnalytics200Response](docs/GetInboxConversationAnalytics200Response.md)
 - [Zernio::GetInboxConversationAnalytics200ResponseBySourceInner](docs/GetInboxConversationAnalytics200ResponseBySourceInner.md)
 - [Zernio::GetInboxConversationAnalytics200ResponseSummary](docs/GetInboxConversationAnalytics200ResponseSummary.md)
 - [Zernio::GetInboxConversationAnalytics404Response](docs/GetInboxConversationAnalytics404Response.md)
 - [Zernio::GetInboxConversationMessages200Response](docs/GetInboxConversationMessages200Response.md)
 - [Zernio::GetInboxConversationMessages200ResponseMessagesInner](docs/GetInboxConversationMessages200ResponseMessagesInner.md)
 - [Zernio::GetInboxConversationMessages200ResponseMessagesInnerAttachmentsInner](docs/GetInboxConversationMessages200ResponseMessagesInnerAttachmentsInner.md)
 - [Zernio::GetInboxConversationMessages200ResponseMessagesInnerDeliveryError](docs/GetInboxConversationMessages200ResponseMessagesInnerDeliveryError.md)
 - [Zernio::GetInboxConversationMessages200ResponseMessagesInnerReactionsInner](docs/GetInboxConversationMessages200ResponseMessagesInnerReactionsInner.md)
 - [Zernio::GetInboxConversationMessages200ResponseMessagesInnerStoryReply](docs/GetInboxConversationMessages200ResponseMessagesInnerStoryReply.md)
 - [Zernio::GetInboxConversationMessages200ResponsePagination](docs/GetInboxConversationMessages200ResponsePagination.md)
 - [Zernio::GetInboxHeatmap200Response](docs/GetInboxHeatmap200Response.md)
 - [Zernio::GetInboxHeatmap200ResponseBucketsInner](docs/GetInboxHeatmap200ResponseBucketsInner.md)
 - [Zernio::GetInboxPostComments200Response](docs/GetInboxPostComments200Response.md)
 - [Zernio::GetInboxPostComments200ResponseCommentsInner](docs/GetInboxPostComments200ResponseCommentsInner.md)
 - [Zernio::GetInboxPostComments200ResponseCommentsInnerFrom](docs/GetInboxPostComments200ResponseCommentsInnerFrom.md)
 - [Zernio::GetInboxPostComments200ResponseMeta](docs/GetInboxPostComments200ResponseMeta.md)
 - [Zernio::GetInboxPostComments200ResponseMetaAdComments](docs/GetInboxPostComments200ResponseMetaAdComments.md)
 - [Zernio::GetInboxPostComments200ResponsePagination](docs/GetInboxPostComments200ResponsePagination.md)
 - [Zernio::GetInboxPostComments200ResponsePost](docs/GetInboxPostComments200ResponsePost.md)
 - [Zernio::GetInboxResponseTime200Response](docs/GetInboxResponseTime200Response.md)
 - [Zernio::GetInboxResponseTime200ResponseHistogramInner](docs/GetInboxResponseTime200ResponseHistogramInner.md)
 - [Zernio::GetInboxResponseTime200ResponseSummary](docs/GetInboxResponseTime200ResponseSummary.md)
 - [Zernio::GetInboxSourceBreakdown200Response](docs/GetInboxSourceBreakdown200Response.md)
 - [Zernio::GetInboxSourceBreakdown200ResponseSourcesInner](docs/GetInboxSourceBreakdown200ResponseSourcesInner.md)
 - [Zernio::GetInboxSourceBreakdown200ResponseSourcesInnerByPlatformInner](docs/GetInboxSourceBreakdown200ResponseSourcesInnerByPlatformInner.md)
 - [Zernio::GetInboxTopAccounts200Response](docs/GetInboxTopAccounts200Response.md)
 - [Zernio::GetInboxTopAccounts200ResponseAccountsInner](docs/GetInboxTopAccounts200ResponseAccountsInner.md)
 - [Zernio::GetInboxUnreadCount200Response](docs/GetInboxUnreadCount200Response.md)
 - [Zernio::GetInboxUnreadCount200ResponseData](docs/GetInboxUnreadCount200ResponseData.md)
 - [Zernio::GetInboxUnreadCount200ResponseMeta](docs/GetInboxUnreadCount200ResponseMeta.md)
 - [Zernio::GetInboxVolume200Response](docs/GetInboxVolume200Response.md)
 - [Zernio::GetInboxVolume200ResponseByPlatformInner](docs/GetInboxVolume200ResponseByPlatformInner.md)
 - [Zernio::GetInboxVolume200ResponseSummary](docs/GetInboxVolume200ResponseSummary.md)
 - [Zernio::GetInboxVolume200ResponseTimeseriesInner](docs/GetInboxVolume200ResponseTimeseriesInner.md)
 - [Zernio::GetInboxVolume400Response](docs/GetInboxVolume400Response.md)
 - [Zernio::GetInsightMetrics401Response](docs/GetInsightMetrics401Response.md)
 - [Zernio::GetInstagramAccountInsights404Response](docs/GetInstagramAccountInsights404Response.md)
 - [Zernio::GetInstagramAudio200Response](docs/GetInstagramAudio200Response.md)
 - [Zernio::GetInstagramFollowStatus200Response](docs/GetInstagramFollowStatus200Response.md)
 - [Zernio::GetInstagramOnlineFollowers200Response](docs/GetInstagramOnlineFollowers200Response.md)
 - [Zernio::GetInstagramOnlineFollowers200ResponseDaysInner](docs/GetInstagramOnlineFollowers200ResponseDaysInner.md)
 - [Zernio::GetInstagramPublishingLimit200Response](docs/GetInstagramPublishingLimit200Response.md)
 - [Zernio::GetInstagramStoryInsights200Response](docs/GetInstagramStoryInsights200Response.md)
 - [Zernio::GetInstagramStoryInsights200ResponseData](docs/GetInstagramStoryInsights200ResponseData.md)
 - [Zernio::GetInstagramStoryInsights200ResponseDataMetrics](docs/GetInstagramStoryInsights200ResponseDataMetrics.md)
 - [Zernio::GetIosFourteenCampaignLimits200Response](docs/GetIosFourteenCampaignLimits200Response.md)
 - [Zernio::GetIosFourteenCampaignLimits200ResponseLimits](docs/GetIosFourteenCampaignLimits200ResponseLimits.md)
 - [Zernio::GetLatestConversionAudit200Response](docs/GetLatestConversionAudit200Response.md)
 - [Zernio::GetLeadForm200Response](docs/GetLeadForm200Response.md)
 - [Zernio::GetLeadForm200ResponseForm](docs/GetLeadForm200ResponseForm.md)
 - [Zernio::GetLedgerBalances200Response](docs/GetLedgerBalances200Response.md)
 - [Zernio::GetLinkedInAggregateAnalytics200Response](docs/GetLinkedInAggregateAnalytics200Response.md)
 - [Zernio::GetLinkedInAggregateAnalytics400Response](docs/GetLinkedInAggregateAnalytics400Response.md)
 - [Zernio::GetLinkedInAggregateAnalytics403Response](docs/GetLinkedInAggregateAnalytics403Response.md)
 - [Zernio::GetLinkedInBidPricing200Response](docs/GetLinkedInBidPricing200Response.md)
 - [Zernio::GetLinkedInBidPricing200ResponsePricing](docs/GetLinkedInBidPricing200ResponsePricing.md)
 - [Zernio::GetLinkedInBidPricing200ResponsePricingBidLimits](docs/GetLinkedInBidPricing200ResponsePricingBidLimits.md)
 - [Zernio::GetLinkedInBidPricing200ResponsePricingSuggestedBid](docs/GetLinkedInBidPricing200ResponsePricingSuggestedBid.md)
 - [Zernio::GetLinkedInBidPricingRequest](docs/GetLinkedInBidPricingRequest.md)
 - [Zernio::GetLinkedInDemographics200Response](docs/GetLinkedInDemographics200Response.md)
 - [Zernio::GetLinkedInDemographics200ResponseDemographicsValueInner](docs/GetLinkedInDemographics200ResponseDemographicsValueInner.md)
 - [Zernio::GetLinkedInDemographics412Response](docs/GetLinkedInDemographics412Response.md)
 - [Zernio::GetLinkedInMentions200Response](docs/GetLinkedInMentions200Response.md)
 - [Zernio::GetLinkedInOrganizations200Response](docs/GetLinkedInOrganizations200Response.md)
 - [Zernio::GetLinkedInOrganizations200ResponseOrganizationsInner](docs/GetLinkedInOrganizations200ResponseOrganizationsInner.md)
 - [Zernio::GetLinkedInPostAnalytics200Response](docs/GetLinkedInPostAnalytics200Response.md)
 - [Zernio::GetLinkedInPostAnalytics200ResponseAnalytics](docs/GetLinkedInPostAnalytics200ResponseAnalytics.md)
 - [Zernio::GetLinkedInPostAnalytics400Response](docs/GetLinkedInPostAnalytics400Response.md)
 - [Zernio::GetLinkedInPostAnalytics403Response](docs/GetLinkedInPostAnalytics403Response.md)
 - [Zernio::GetLinkedInPostReactions200Response](docs/GetLinkedInPostReactions200Response.md)
 - [Zernio::GetLinkedInPostReactions200ResponsePagination](docs/GetLinkedInPostReactions200ResponsePagination.md)
 - [Zernio::GetLinkedInPostReactions200ResponseReactionsInner](docs/GetLinkedInPostReactions200ResponseReactionsInner.md)
 - [Zernio::GetLinkedInPostReactions200ResponseReactionsInnerFrom](docs/GetLinkedInPostReactions200ResponseReactionsInnerFrom.md)
 - [Zernio::GetLinkedInSupplyForecast200Response](docs/GetLinkedInSupplyForecast200Response.md)
 - [Zernio::GetLinkedInSupplyForecast200ResponseForecastInner](docs/GetLinkedInSupplyForecast200ResponseForecastInner.md)
 - [Zernio::GetLinkedInSupplyForecast200ResponseForecastInnerTimeSeriesInner](docs/GetLinkedInSupplyForecast200ResponseForecastInnerTimeSeriesInner.md)
 - [Zernio::GetLinkedInSupplyForecast200ResponseForecastInnerTimeSeriesInnerAdForecastRange](docs/GetLinkedInSupplyForecast200ResponseForecastInnerTimeSeriesInnerAdForecastRange.md)
 - [Zernio::GetLinkedInSupplyForecastRequest](docs/GetLinkedInSupplyForecastRequest.md)
 - [Zernio::GetLinkedInSupplyForecastRequestCompetingBid](docs/GetLinkedInSupplyForecastRequestCompetingBid.md)
 - [Zernio::GetLogFacets200Response](docs/GetLogFacets200Response.md)
 - [Zernio::GetLogFacets200ResponseFacets](docs/GetLogFacets200ResponseFacets.md)
 - [Zernio::GetLtvCohorts200Response](docs/GetLtvCohorts200Response.md)
 - [Zernio::GetLtvCohorts200ResponseCohortsInner](docs/GetLtvCohorts200ResponseCohortsInner.md)
 - [Zernio::GetLtvCohorts200ResponseCohortsInnerRevenue](docs/GetLtvCohorts200ResponseCohortsInnerRevenue.md)
 - [Zernio::GetManagedAdAccountPage200Response](docs/GetManagedAdAccountPage200Response.md)
 - [Zernio::GetManagedAdAccountPage200ResponseCandidatesInner](docs/GetManagedAdAccountPage200ResponseCandidatesInner.md)
 - [Zernio::GetManagedAdsCapabilities200Response](docs/GetManagedAdsCapabilities200Response.md)
 - [Zernio::GetManagedAdsCapabilities200ResponseCapabilities](docs/GetManagedAdsCapabilities200ResponseCapabilities.md)
 - [Zernio::GetManagedAdsCapabilities200ResponseCapabilitiesReservedBuying](docs/GetManagedAdsCapabilities200ResponseCapabilitiesReservedBuying.md)
 - [Zernio::GetManagedAdsCapabilities200ResponseCapabilitiesUnavailableCountriesInner](docs/GetManagedAdsCapabilities200ResponseCapabilitiesUnavailableCountriesInner.md)
 - [Zernio::GetManagedAdsEnrollment200Response](docs/GetManagedAdsEnrollment200Response.md)
 - [Zernio::GetManagedAdsEnrollment200ResponseGoogleVerificationsInner](docs/GetManagedAdsEnrollment200ResponseGoogleVerificationsInner.md)
 - [Zernio::GetManagedAdsEnrollment200ResponsePagination](docs/GetManagedAdsEnrollment200ResponsePagination.md)
 - [Zernio::GetManagedAdsEnrollment200ResponsePrefill](docs/GetManagedAdsEnrollment200ResponsePrefill.md)
 - [Zernio::GetManagedAppAuthorization200Response](docs/GetManagedAppAuthorization200Response.md)
 - [Zernio::GetManagedAppAuthorization200ResponseAuthorization](docs/GetManagedAppAuthorization200ResponseAuthorization.md)
 - [Zernio::GetManagedMerchantCenter200Response](docs/GetManagedMerchantCenter200Response.md)
 - [Zernio::GetMediaPresignedUrl200Response](docs/GetMediaPresignedUrl200Response.md)
 - [Zernio::GetMediaPresignedUrlRequest](docs/GetMediaPresignedUrlRequest.md)
 - [Zernio::GetMessageAttachment200Response](docs/GetMessageAttachment200Response.md)
 - [Zernio::GetMessengerContact200Response](docs/GetMessengerContact200Response.md)
 - [Zernio::GetMessengerContact200ResponseData](docs/GetMessengerContact200ResponseData.md)
 - [Zernio::GetMessengerGetStarted200Response](docs/GetMessengerGetStarted200Response.md)
 - [Zernio::GetMessengerGetStarted200ResponseData](docs/GetMessengerGetStarted200ResponseData.md)
 - [Zernio::GetMessengerGreeting200Response](docs/GetMessengerGreeting200Response.md)
 - [Zernio::GetMessengerIceBreakers200Response](docs/GetMessengerIceBreakers200Response.md)
 - [Zernio::GetMessengerMenu200Response](docs/GetMessengerMenu200Response.md)
 - [Zernio::GetMetaSavedAudience200Response](docs/GetMetaSavedAudience200Response.md)
 - [Zernio::GetOAuthUserInfo200Response](docs/GetOAuthUserInfo200Response.md)
 - [Zernio::GetPaddleSettings200Response](docs/GetPaddleSettings200Response.md)
 - [Zernio::GetPageWebhookSubscription200Response](docs/GetPageWebhookSubscription200Response.md)
 - [Zernio::GetPaymentMethodSetupLink200Response](docs/GetPaymentMethodSetupLink200Response.md)
 - [Zernio::GetPaymentMethodSetupLink200ResponseVerification](docs/GetPaymentMethodSetupLink200ResponseVerification.md)
 - [Zernio::GetPayoutBatch200Response](docs/GetPayoutBatch200Response.md)
 - [Zernio::GetPendingOAuthData200Response](docs/GetPendingOAuthData200Response.md)
 - [Zernio::GetPendingOAuthData200ResponseOrganizationsInner](docs/GetPendingOAuthData200ResponseOrganizationsInner.md)
 - [Zernio::GetPhoneNumber200Response](docs/GetPhoneNumber200Response.md)
 - [Zernio::GetPhoneNumber200ResponsePhoneNumber](docs/GetPhoneNumber200ResponsePhoneNumber.md)
 - [Zernio::GetPhoneNumberClaim200Response](docs/GetPhoneNumberClaim200Response.md)
 - [Zernio::GetPhoneNumberClaim200ResponseArea](docs/GetPhoneNumberClaim200ResponseArea.md)
 - [Zernio::GetPhoneNumberClaim200ResponseCountry](docs/GetPhoneNumberClaim200ResponseCountry.md)
 - [Zernio::GetPhoneNumberKycForm200Response](docs/GetPhoneNumberKycForm200Response.md)
 - [Zernio::GetPhoneNumberKycForm200ResponseFieldsInner](docs/GetPhoneNumberKycForm200ResponseFieldsInner.md)
 - [Zernio::GetPhoneNumberKycForm200ResponseReusable](docs/GetPhoneNumberKycForm200ResponseReusable.md)
 - [Zernio::GetPhoneNumberKycForm200ResponseReusableDetailsInner](docs/GetPhoneNumberKycForm200ResponseReusableDetailsInner.md)
 - [Zernio::GetPhoneNumberKycForm200ResponseReusableOptionsInner](docs/GetPhoneNumberKycForm200ResponseReusableOptionsInner.md)
 - [Zernio::GetPhoneNumberKycForm200ResponseReusableOptionsInnerDetailsInner](docs/GetPhoneNumberKycForm200ResponseReusableOptionsInnerDetailsInner.md)
 - [Zernio::GetPhoneNumberPortClaim200Response](docs/GetPhoneNumberPortClaim200Response.md)
 - [Zernio::GetPhoneNumberPortInOrderRequirements200Response](docs/GetPhoneNumberPortInOrderRequirements200Response.md)
 - [Zernio::GetPhoneNumberPortInOrderRequirements200ResponseRequirementsInner](docs/GetPhoneNumberPortInOrderRequirements200ResponseRequirementsInner.md)
 - [Zernio::GetPhoneNumberPortInRequirements200Response](docs/GetPhoneNumberPortInRequirements200Response.md)
 - [Zernio::GetPhoneNumberPortInRequirements200ResponseFieldsInner](docs/GetPhoneNumberPortInRequirements200ResponseFieldsInner.md)
 - [Zernio::GetPhoneNumberRemediation200Response](docs/GetPhoneNumberRemediation200Response.md)
 - [Zernio::GetPinterestBoards200Response](docs/GetPinterestBoards200Response.md)
 - [Zernio::GetPinterestBoards200ResponseBoardsInner](docs/GetPinterestBoards200ResponseBoardsInner.md)
 - [Zernio::GetPostSamples200Response](docs/GetPostSamples200Response.md)
 - [Zernio::GetPostTimeline200Response](docs/GetPostTimeline200Response.md)
 - [Zernio::GetPostTimeline200ResponseTimelineInner](docs/GetPostTimeline200ResponseTimelineInner.md)
 - [Zernio::GetPostTimeline400Response](docs/GetPostTimeline400Response.md)
 - [Zernio::GetPostTimeline403Response](docs/GetPostTimeline403Response.md)
 - [Zernio::GetPostTimeline404Response](docs/GetPostTimeline404Response.md)
 - [Zernio::GetPostingFrequency200Response](docs/GetPostingFrequency200Response.md)
 - [Zernio::GetPostingFrequency200ResponseFrequencyInner](docs/GetPostingFrequency200ResponseFrequencyInner.md)
 - [Zernio::GetProduct200Response](docs/GetProduct200Response.md)
 - [Zernio::GetRcsCapabilities200Response](docs/GetRcsCapabilities200Response.md)
 - [Zernio::GetRedditFlairs200Response](docs/GetRedditFlairs200Response.md)
 - [Zernio::GetRedditFlairs200ResponseFlairsInner](docs/GetRedditFlairs200ResponseFlairsInner.md)
 - [Zernio::GetRedditPostComments200Response](docs/GetRedditPostComments200Response.md)
 - [Zernio::GetRedditSubreddits200Response](docs/GetRedditSubreddits200Response.md)
 - [Zernio::GetRedditSubreddits200ResponseSubredditsInner](docs/GetRedditSubreddits200ResponseSubredditsInner.md)
 - [Zernio::GetSalesforceConnectUrl200Response](docs/GetSalesforceConnectUrl200Response.md)
 - [Zernio::GetSalesforceSettings200Response](docs/GetSalesforceSettings200Response.md)
 - [Zernio::GetSequence200Response](docs/GetSequence200Response.md)
 - [Zernio::GetSequence200ResponseSequence](docs/GetSequence200ResponseSequence.md)
 - [Zernio::GetSequence200ResponseSequenceStepsInner](docs/GetSequence200ResponseSequenceStepsInner.md)
 - [Zernio::GetSequence200ResponseSequenceStepsInnerTemplate](docs/GetSequence200ResponseSequenceStepsInnerTemplate.md)
 - [Zernio::GetShopifyConnectUrl200Response](docs/GetShopifyConnectUrl200Response.md)
 - [Zernio::GetSipTrunk200Response](docs/GetSipTrunk200Response.md)
 - [Zernio::GetSipTrunk200ResponseNumbersInner](docs/GetSipTrunk200ResponseNumbersInner.md)
 - [Zernio::GetSlackSettings200Response](docs/GetSlackSettings200Response.md)
 - [Zernio::GetSlackSettings200ResponseAccount](docs/GetSlackSettings200ResponseAccount.md)
 - [Zernio::GetSmsRegistration200Response](docs/GetSmsRegistration200Response.md)
 - [Zernio::GetSmsRegistration200ResponseCampaignContent](docs/GetSmsRegistration200ResponseCampaignContent.md)
 - [Zernio::GetSmsUsage200Response](docs/GetSmsUsage200Response.md)
 - [Zernio::GetSmsUsage200ResponseGroupsInner](docs/GetSmsUsage200ResponseGroupsInner.md)
 - [Zernio::GetSmsUsage200ResponseTotals](docs/GetSmsUsage200ResponseTotals.md)
 - [Zernio::GetStoreSettings200Response](docs/GetStoreSettings200Response.md)
 - [Zernio::GetStripeConnectUrl200Response](docs/GetStripeConnectUrl200Response.md)
 - [Zernio::GetStripeSettings200Response](docs/GetStripeSettings200Response.md)
 - [Zernio::GetSubredditRules200Response](docs/GetSubredditRules200Response.md)
 - [Zernio::GetSubredditRules200ResponseRulesInner](docs/GetSubredditRules200ResponseRulesInner.md)
 - [Zernio::GetSurveyAnswers200Response](docs/GetSurveyAnswers200Response.md)
 - [Zernio::GetSurveyAnswers200ResponseAnswersInner](docs/GetSurveyAnswers200ResponseAnswersInner.md)
 - [Zernio::GetSurveyAnswers200ResponseOther](docs/GetSurveyAnswers200ResponseOther.md)
 - [Zernio::GetTagNewAds200Response](docs/GetTagNewAds200Response.md)
 - [Zernio::GetTelegramCommands200Response](docs/GetTelegramCommands200Response.md)
 - [Zernio::GetTelegramCommands200ResponseDataInner](docs/GetTelegramCommands200ResponseDataInner.md)
 - [Zernio::GetTelegramConnectStatus200Response](docs/GetTelegramConnectStatus200Response.md)
 - [Zernio::GetTikTokCreatorInfo200Response](docs/GetTikTokCreatorInfo200Response.md)
 - [Zernio::GetTikTokCreatorInfo200ResponseCommercialContentTypesInner](docs/GetTikTokCreatorInfo200ResponseCommercialContentTypesInner.md)
 - [Zernio::GetTikTokCreatorInfo200ResponseCreator](docs/GetTikTokCreatorInfo200ResponseCreator.md)
 - [Zernio::GetTikTokCreatorInfo200ResponsePostingLimits](docs/GetTikTokCreatorInfo200ResponsePostingLimits.md)
 - [Zernio::GetTikTokCreatorInfo200ResponsePostingLimitsInteractionSettings](docs/GetTikTokCreatorInfo200ResponsePostingLimitsInteractionSettings.md)
 - [Zernio::GetTikTokCreatorInfo200ResponsePostingLimitsInteractionSettingsAllowComment](docs/GetTikTokCreatorInfo200ResponsePostingLimitsInteractionSettingsAllowComment.md)
 - [Zernio::GetTikTokCreatorInfo200ResponsePostingLimitsInteractionSettingsAllowDuet](docs/GetTikTokCreatorInfo200ResponsePostingLimitsInteractionSettingsAllowDuet.md)
 - [Zernio::GetTikTokCreatorInfo200ResponsePostingLimitsInteractionSettingsAllowStitch](docs/GetTikTokCreatorInfo200ResponsePostingLimitsInteractionSettingsAllowStitch.md)
 - [Zernio::GetTikTokCreatorInfo200ResponsePrivacyLevelsInner](docs/GetTikTokCreatorInfo200ResponsePrivacyLevelsInner.md)
 - [Zernio::GetTikTokCreatorInfo429Response](docs/GetTikTokCreatorInfo429Response.md)
 - [Zernio::GetTikTokDemographics200Response](docs/GetTikTokDemographics200Response.md)
 - [Zernio::GetTikTokDemographics200ResponseDemographicsValueInner](docs/GetTikTokDemographics200ResponseDemographicsValueInner.md)
 - [Zernio::GetTikTokDemographics412Response](docs/GetTikTokDemographics412Response.md)
 - [Zernio::GetTikTokDemographics412ResponseScopeStatus](docs/GetTikTokDemographics412ResponseScopeStatus.md)
 - [Zernio::GetTikTokSmartPlusAdReview200Response](docs/GetTikTokSmartPlusAdReview200Response.md)
 - [Zernio::GetTikTokSmartPlusMaterialReport200Response](docs/GetTikTokSmartPlusMaterialReport200Response.md)
 - [Zernio::GetTikTokSmartPlusMaterialReport200ResponseRowsInner](docs/GetTikTokSmartPlusMaterialReport200ResponseRowsInner.md)
 - [Zernio::GetTikTokSmartPlusMaterialReport200ResponseRowsInnerMetrics](docs/GetTikTokSmartPlusMaterialReport200ResponseRowsInnerMetrics.md)
 - [Zernio::GetTopupInvoice200Response](docs/GetTopupInvoice200Response.md)
 - [Zernio::GetTopupReceipt200Response](docs/GetTopupReceipt200Response.md)
 - [Zernio::GetTrackingSiteDnsSetup200Response](docs/GetTrackingSiteDnsSetup200Response.md)
 - [Zernio::GetTrackingTag200Response](docs/GetTrackingTag200Response.md)
 - [Zernio::GetTrackingTagDiagnostics200Response](docs/GetTrackingTagDiagnostics200Response.md)
 - [Zernio::GetTrackingTagStats200Response](docs/GetTrackingTagStats200Response.md)
 - [Zernio::GetTrackingTagStats200ResponseStats](docs/GetTrackingTagStats200ResponseStats.md)
 - [Zernio::GetTrackingTagStoreInstall200Response](docs/GetTrackingTagStoreInstall200Response.md)
 - [Zernio::GetTrackingTagStoreInstall200ResponseInstall](docs/GetTrackingTagStoreInstall200ResponseInstall.md)
 - [Zernio::GetTrackingTagStoreInstall200ResponseInstallAllOfPreflight](docs/GetTrackingTagStoreInstall200ResponseInstallAllOfPreflight.md)
 - [Zernio::GetTweet200Response](docs/GetTweet200Response.md)
 - [Zernio::GetTweet200ResponseTweet](docs/GetTweet200ResponseTweet.md)
 - [Zernio::GetUsage200Response](docs/GetUsage200Response.md)
 - [Zernio::GetUsage429Response](docs/GetUsage429Response.md)
 - [Zernio::GetUser200Response](docs/GetUser200Response.md)
 - [Zernio::GetUser200ResponseUser](docs/GetUser200ResponseUser.md)
 - [Zernio::GetValueRuleSet200Response](docs/GetValueRuleSet200Response.md)
 - [Zernio::GetVoiceCall200Response](docs/GetVoiceCall200Response.md)
 - [Zernio::GetVoiceCallEstimate200Response](docs/GetVoiceCallEstimate200Response.md)
 - [Zernio::GetVoiceCallEstimate200ResponseBillingIncrementSeconds](docs/GetVoiceCallEstimate200ResponseBillingIncrementSeconds.md)
 - [Zernio::GetVoiceCallEstimate200ResponseBreakdown](docs/GetVoiceCallEstimate200ResponseBreakdown.md)
 - [Zernio::GetVoiceCallEstimate200ResponseRates](docs/GetVoiceCallEstimate200ResponseRates.md)
 - [Zernio::GetVoiceCallEstimate200ResponseTrunk](docs/GetVoiceCallEstimate200ResponseTrunk.md)
 - [Zernio::GetWebflowConnectUrl200Response](docs/GetWebflowConnectUrl200Response.md)
 - [Zernio::GetWebhookDeliveryStats200Response](docs/GetWebhookDeliveryStats200Response.md)
 - [Zernio::GetWebhookDeliveryStats200ResponseStatsValue](docs/GetWebhookDeliveryStats200ResponseStatsValue.md)
 - [Zernio::GetWebhookLogFacets200Response](docs/GetWebhookLogFacets200Response.md)
 - [Zernio::GetWebhookLogFacets200ResponseFacets](docs/GetWebhookLogFacets200ResponseFacets.md)
 - [Zernio::GetWebhookLogHistogram200Response](docs/GetWebhookLogHistogram200Response.md)
 - [Zernio::GetWebhookLogs200Response](docs/GetWebhookLogs200Response.md)
 - [Zernio::GetWebhookLogs200ResponsePagination](docs/GetWebhookLogs200ResponsePagination.md)
 - [Zernio::GetWebhookSettings200Response](docs/GetWebhookSettings200Response.md)
 - [Zernio::GetWechatConnectUrl200Response](docs/GetWechatConnectUrl200Response.md)
 - [Zernio::GetWechatIpWhitelist200Response](docs/GetWechatIpWhitelist200Response.md)
 - [Zernio::GetWechatServerConfig200Response](docs/GetWechatServerConfig200Response.md)
 - [Zernio::GetWechatServerConfig200ResponseServer](docs/GetWechatServerConfig200ResponseServer.md)
 - [Zernio::GetWhatsAppBlockStatus200Response](docs/GetWhatsAppBlockStatus200Response.md)
 - [Zernio::GetWhatsAppBlockedUsers200Response](docs/GetWhatsAppBlockedUsers200Response.md)
 - [Zernio::GetWhatsAppBlockedUsers200ResponseBlockedUsersInner](docs/GetWhatsAppBlockedUsers200ResponseBlockedUsersInner.md)
 - [Zernio::GetWhatsAppBusinessProfile200Response](docs/GetWhatsAppBusinessProfile200Response.md)
 - [Zernio::GetWhatsAppBusinessProfile200ResponseBusinessProfile](docs/GetWhatsAppBusinessProfile200ResponseBusinessProfile.md)
 - [Zernio::GetWhatsAppCall200Response](docs/GetWhatsAppCall200Response.md)
 - [Zernio::GetWhatsAppCallEstimate200Response](docs/GetWhatsAppCallEstimate200Response.md)
 - [Zernio::GetWhatsAppCallEstimate200ResponseBreakdown](docs/GetWhatsAppCallEstimate200ResponseBreakdown.md)
 - [Zernio::GetWhatsAppCallPermissions200Response](docs/GetWhatsAppCallPermissions200Response.md)
 - [Zernio::GetWhatsAppCallPermissions200ResponseActionsInner](docs/GetWhatsAppCallPermissions200ResponseActionsInner.md)
 - [Zernio::GetWhatsAppCallPermissions200ResponsePermission](docs/GetWhatsAppCallPermissions200ResponsePermission.md)
 - [Zernio::GetWhatsAppCallRecording200Response](docs/GetWhatsAppCallRecording200Response.md)
 - [Zernio::GetWhatsAppCalling200Response](docs/GetWhatsAppCalling200Response.md)
 - [Zernio::GetWhatsAppCallingConfig200Response](docs/GetWhatsAppCallingConfig200Response.md)
 - [Zernio::GetWhatsAppCommerceSettings200Response](docs/GetWhatsAppCommerceSettings200Response.md)
 - [Zernio::GetWhatsAppConversationalAutomation200Response](docs/GetWhatsAppConversationalAutomation200Response.md)
 - [Zernio::GetWhatsAppDataset200Response](docs/GetWhatsAppDataset200Response.md)
 - [Zernio::GetWhatsAppDisplayName200Response](docs/GetWhatsAppDisplayName200Response.md)
 - [Zernio::GetWhatsAppDisplayName200ResponseDisplayName](docs/GetWhatsAppDisplayName200ResponseDisplayName.md)
 - [Zernio::GetWhatsAppFlow200Response](docs/GetWhatsAppFlow200Response.md)
 - [Zernio::GetWhatsAppFlow200ResponseFlow](docs/GetWhatsAppFlow200ResponseFlow.md)
 - [Zernio::GetWhatsAppFlow200ResponseFlowPreview](docs/GetWhatsAppFlow200ResponseFlowPreview.md)
 - [Zernio::GetWhatsAppFlowJson200Response](docs/GetWhatsAppFlowJson200Response.md)
 - [Zernio::GetWhatsAppFlowJson200ResponseAssetsInner](docs/GetWhatsAppFlowJson200ResponseAssetsInner.md)
 - [Zernio::GetWhatsAppFlowPreview200Response](docs/GetWhatsAppFlowPreview200Response.md)
 - [Zernio::GetWhatsAppFlowsEncryptionKey200Response](docs/GetWhatsAppFlowsEncryptionKey200Response.md)
 - [Zernio::GetWhatsAppGroupChat200Response](docs/GetWhatsAppGroupChat200Response.md)
 - [Zernio::GetWhatsAppGroupChat200ResponseGroup](docs/GetWhatsAppGroupChat200ResponseGroup.md)
 - [Zernio::GetWhatsAppGroupChat200ResponseGroupParticipantsInner](docs/GetWhatsAppGroupChat200ResponseGroupParticipantsInner.md)
 - [Zernio::GetWhatsAppLibraryTemplate200Response](docs/GetWhatsAppLibraryTemplate200Response.md)
 - [Zernio::GetWhatsAppLibraryTemplate200ResponseTemplate](docs/GetWhatsAppLibraryTemplate200ResponseTemplate.md)
 - [Zernio::GetWhatsAppLibraryTemplate200ResponseTemplateButtonsInner](docs/GetWhatsAppLibraryTemplate200ResponseTemplateButtonsInner.md)
 - [Zernio::GetWhatsAppNumberInfo200Response](docs/GetWhatsAppNumberInfo200Response.md)
 - [Zernio::GetWhatsAppNumberInfo200ResponsePhone](docs/GetWhatsAppNumberInfo200ResponsePhone.md)
 - [Zernio::GetWhatsAppNumberInfo200ResponsePhoneThroughput](docs/GetWhatsAppNumberInfo200ResponsePhoneThroughput.md)
 - [Zernio::GetWhatsAppNumberInfo200ResponseWaba](docs/GetWhatsAppNumberInfo200ResponseWaba.md)
 - [Zernio::GetWhatsAppNumberKycForm200Response](docs/GetWhatsAppNumberKycForm200Response.md)
 - [Zernio::GetWhatsAppNumberKycForm200ResponseFieldsInner](docs/GetWhatsAppNumberKycForm200ResponseFieldsInner.md)
 - [Zernio::GetWhatsAppNumberRemediation200Response](docs/GetWhatsAppNumberRemediation200Response.md)
 - [Zernio::GetWhatsAppPricingAnalytics200Response](docs/GetWhatsAppPricingAnalytics200Response.md)
 - [Zernio::GetWhatsAppPricingAnalytics200ResponseDataPointsInner](docs/GetWhatsAppPricingAnalytics200ResponseDataPointsInner.md)
 - [Zernio::GetWhatsAppSdkConfig200Response](docs/GetWhatsAppSdkConfig200Response.md)
 - [Zernio::GetWhatsAppSdkConfig200ResponseBranding](docs/GetWhatsAppSdkConfig200ResponseBranding.md)
 - [Zernio::GetWhatsAppTemplate200Response](docs/GetWhatsAppTemplate200Response.md)
 - [Zernio::GetWhatsAppTemplate200ResponseTemplate](docs/GetWhatsAppTemplate200ResponseTemplate.md)
 - [Zernio::GetWhatsAppTemplate409Response](docs/GetWhatsAppTemplate409Response.md)
 - [Zernio::GetWhatsAppTemplate409ResponseDetails](docs/GetWhatsAppTemplate409ResponseDetails.md)
 - [Zernio::GetWhatsAppTemplates200Response](docs/GetWhatsAppTemplates200Response.md)
 - [Zernio::GetWhatsAppTemplates200ResponseTemplatesInner](docs/GetWhatsAppTemplates200ResponseTemplatesInner.md)
 - [Zernio::GetWhatsappBusinessUsername200Response](docs/GetWhatsappBusinessUsername200Response.md)
 - [Zernio::GetWhatsappBusinessUsernameSuggestions200Response](docs/GetWhatsappBusinessUsernameSuggestions200Response.md)
 - [Zernio::GetWixConnectUrl200Response](docs/GetWixConnectUrl200Response.md)
 - [Zernio::GetWordPressAuthUrl200Response](docs/GetWordPressAuthUrl200Response.md)
 - [Zernio::GetWorkflow200Response](docs/GetWorkflow200Response.md)
 - [Zernio::GetWorkflow200ResponseWorkflow](docs/GetWorkflow200ResponseWorkflow.md)
 - [Zernio::GetWorkflowVersion200Response](docs/GetWorkflowVersion200Response.md)
 - [Zernio::GetWorkflowVersion200ResponseVersion](docs/GetWorkflowVersion200ResponseVersion.md)
 - [Zernio::GetWorkspace200Response](docs/GetWorkspace200Response.md)
 - [Zernio::GetYouTubeDailyViews400Response](docs/GetYouTubeDailyViews400Response.md)
 - [Zernio::GetYouTubeDailyViews403Response](docs/GetYouTubeDailyViews403Response.md)
 - [Zernio::GetYouTubeDailyViews500Response](docs/GetYouTubeDailyViews500Response.md)
 - [Zernio::GetYouTubeDemographics412Response](docs/GetYouTubeDemographics412Response.md)
 - [Zernio::GetYouTubeDemographics412ResponseScopeStatus](docs/GetYouTubeDemographics412ResponseScopeStatus.md)
 - [Zernio::GetYouTubeVideoRetention404Response](docs/GetYouTubeVideoRetention404Response.md)
 - [Zernio::GetYoutubeCaptions200Response](docs/GetYoutubeCaptions200Response.md)
 - [Zernio::GetYoutubeCaptions200ResponseAvailableTracksInner](docs/GetYoutubeCaptions200ResponseAvailableTracksInner.md)
 - [Zernio::GetYoutubeCaptions200ResponseCuesInner](docs/GetYoutubeCaptions200ResponseCuesInner.md)
 - [Zernio::GetYoutubePlaylists200Response](docs/GetYoutubePlaylists200Response.md)
 - [Zernio::GetYoutubePlaylists200ResponsePlaylistsInner](docs/GetYoutubePlaylists200ResponsePlaylistsInner.md)
 - [Zernio::GohighlevelAudienceSync](docs/GohighlevelAudienceSync.md)
 - [Zernio::GohighlevelAudienceSyncAudiencesInner](docs/GohighlevelAudienceSyncAudiencesInner.md)
 - [Zernio::GohighlevelAudienceSyncOverview](docs/GohighlevelAudienceSyncOverview.md)
 - [Zernio::GohighlevelAudienceSyncOverviewTargetChoicesInner](docs/GohighlevelAudienceSyncOverviewTargetChoicesInner.md)
 - [Zernio::GohighlevelFunnelTracking](docs/GohighlevelFunnelTracking.md)
 - [Zernio::GohighlevelFunnelTrackingFunnelsInner](docs/GohighlevelFunnelTrackingFunnelsInner.md)
 - [Zernio::GohighlevelFunnelTrackingVerified](docs/GohighlevelFunnelTrackingVerified.md)
 - [Zernio::GohighlevelSettings](docs/GohighlevelSettings.md)
 - [Zernio::GohighlevelSettingsAdsSetup](docs/GohighlevelSettingsAdsSetup.md)
 - [Zernio::GohighlevelSettingsAdsSetupAdAccountsToChooseInner](docs/GohighlevelSettingsAdsSetupAdAccountsToChooseInner.md)
 - [Zernio::GoogleAdLabel](docs/GoogleAdLabel.md)
 - [Zernio::GoogleAdLabelAssignments](docs/GoogleAdLabelAssignments.md)
 - [Zernio::GoogleAdsAccessRole](docs/GoogleAdsAccessRole.md)
 - [Zernio::GoogleAdsHierarchyClient](docs/GoogleAdsHierarchyClient.md)
 - [Zernio::GoogleAdsManagerLink](docs/GoogleAdsManagerLink.md)
 - [Zernio::GoogleAdsPlatformQueryBody](docs/GoogleAdsPlatformQueryBody.md)
 - [Zernio::GoogleAdsUserAccessInvitation](docs/GoogleAdsUserAccessInvitation.md)
 - [Zernio::GoogleAdsUserAccessInvitationResult](docs/GoogleAdsUserAccessInvitationResult.md)
 - [Zernio::GoogleAdsUserInvitationApproval](docs/GoogleAdsUserInvitationApproval.md)
 - [Zernio::GoogleAnalyticsPlatformQueryBody](docs/GoogleAnalyticsPlatformQueryBody.md)
 - [Zernio::GoogleAnalyticsPlatformQueryBodyOneOf](docs/GoogleAnalyticsPlatformQueryBodyOneOf.md)
 - [Zernio::GoogleAnalyticsPlatformQueryBodyOneOf1](docs/GoogleAnalyticsPlatformQueryBodyOneOf1.md)
 - [Zernio::GoogleAnalyticsPlatformQueryBodyOneOf1MinuteRangesInner](docs/GoogleAnalyticsPlatformQueryBodyOneOf1MinuteRangesInner.md)
 - [Zernio::GoogleAnalyticsPlatformQueryBodyOneOfDateRangesInner](docs/GoogleAnalyticsPlatformQueryBodyOneOfDateRangesInner.md)
 - [Zernio::GoogleAnalyticsReport](docs/GoogleAnalyticsReport.md)
 - [Zernio::GoogleAnalyticsReportDimensionHeadersInner](docs/GoogleAnalyticsReportDimensionHeadersInner.md)
 - [Zernio::GoogleAnalyticsReportFields](docs/GoogleAnalyticsReportFields.md)
 - [Zernio::GoogleAnalyticsReportMetricHeadersInner](docs/GoogleAnalyticsReportMetricHeadersInner.md)
 - [Zernio::GoogleAnalyticsReportRowsInner](docs/GoogleAnalyticsReportRowsInner.md)
 - [Zernio::GoogleAnalyticsReportRowsInnerDimensionValuesInner](docs/GoogleAnalyticsReportRowsInnerDimensionValuesInner.md)
 - [Zernio::GoogleAssetGroupAssetLink](docs/GoogleAssetGroupAssetLink.md)
 - [Zernio::GoogleAssetGroupAssetUnlink](docs/GoogleAssetGroupAssetUnlink.md)
 - [Zernio::GoogleAssetUpdate](docs/GoogleAssetUpdate.md)
 - [Zernio::GoogleAssetUpdateSitelinkAsset](docs/GoogleAssetUpdateSitelinkAsset.md)
 - [Zernio::GoogleBiddableGoalInput](docs/GoogleBiddableGoalInput.md)
 - [Zernio::GoogleBusinessAssetReview](docs/GoogleBusinessAssetReview.md)
 - [Zernio::GoogleBusinessPlatformData](docs/GoogleBusinessPlatformData.md)
 - [Zernio::GoogleBusinessPlatformDataCallToAction](docs/GoogleBusinessPlatformDataCallToAction.md)
 - [Zernio::GoogleBusinessPlatformDataEvent](docs/GoogleBusinessPlatformDataEvent.md)
 - [Zernio::GoogleBusinessPlatformDataEventSchedule](docs/GoogleBusinessPlatformDataEventSchedule.md)
 - [Zernio::GoogleBusinessPlatformDataEventScheduleEndDate](docs/GoogleBusinessPlatformDataEventScheduleEndDate.md)
 - [Zernio::GoogleBusinessPlatformDataEventScheduleEndTime](docs/GoogleBusinessPlatformDataEventScheduleEndTime.md)
 - [Zernio::GoogleBusinessPlatformDataEventScheduleStartDate](docs/GoogleBusinessPlatformDataEventScheduleStartDate.md)
 - [Zernio::GoogleBusinessPlatformDataEventScheduleStartTime](docs/GoogleBusinessPlatformDataEventScheduleStartTime.md)
 - [Zernio::GoogleBusinessPlatformDataOffer](docs/GoogleBusinessPlatformDataOffer.md)
 - [Zernio::GoogleBusinessReview](docs/GoogleBusinessReview.md)
 - [Zernio::GoogleBusinessReviewReviewReply](docs/GoogleBusinessReviewReviewReply.md)
 - [Zernio::GoogleBusinessReviewReviewer](docs/GoogleBusinessReviewReviewer.md)
 - [Zernio::GoogleCallAsset](docs/GoogleCallAsset.md)
 - [Zernio::GoogleCallAssetScheduleWindow](docs/GoogleCallAssetScheduleWindow.md)
 - [Zernio::GoogleCampaignConversionGoals](docs/GoogleCampaignConversionGoals.md)
 - [Zernio::GoogleCampaignConversionGoalsGoalsInner](docs/GoogleCampaignConversionGoalsGoalsInner.md)
 - [Zernio::GoogleCustomConversionGoal](docs/GoogleCustomConversionGoal.md)
 - [Zernio::GoogleCustomerConversionGoal](docs/GoogleCustomerConversionGoal.md)
 - [Zernio::GoogleCustomerConversionGoalConversionActionsInner](docs/GoogleCustomerConversionGoalConversionActionsInner.md)
 - [Zernio::GoogleDemandGenAudience](docs/GoogleDemandGenAudience.md)
 - [Zernio::GoogleDemandGenAudienceAgeRangesInner](docs/GoogleDemandGenAudienceAgeRangesInner.md)
 - [Zernio::GoogleDemandGenInput](docs/GoogleDemandGenInput.md)
 - [Zernio::GoogleDemandGenInputCarouselCardsInner](docs/GoogleDemandGenInputCarouselCardsInner.md)
 - [Zernio::GoogleDemandGenInputCarouselCardsInnerImages](docs/GoogleDemandGenInputCarouselCardsInnerImages.md)
 - [Zernio::GoogleDemandGenInputImages](docs/GoogleDemandGenInputImages.md)
 - [Zernio::GoogleDemandGenUpdate](docs/GoogleDemandGenUpdate.md)
 - [Zernio::GoogleDemandGenUpdateImages](docs/GoogleDemandGenUpdateImages.md)
 - [Zernio::GoogleLinkedAsset](docs/GoogleLinkedAsset.md)
 - [Zernio::GoogleListedCallAsset](docs/GoogleListedCallAsset.md)
 - [Zernio::GoogleListingGroupDimension](docs/GoogleListingGroupDimension.md)
 - [Zernio::GoogleListingGroupDimensionProductCategory](docs/GoogleListingGroupDimensionProductCategory.md)
 - [Zernio::GoogleListingGroupDimensionProductChannel](docs/GoogleListingGroupDimensionProductChannel.md)
 - [Zernio::GoogleListingGroupDimensionProductCondition](docs/GoogleListingGroupDimensionProductCondition.md)
 - [Zernio::GoogleListingGroupDimensionProductCustomAttribute](docs/GoogleListingGroupDimensionProductCustomAttribute.md)
 - [Zernio::GoogleListingGroupDimensionProductType](docs/GoogleListingGroupDimensionProductType.md)
 - [Zernio::GoogleListingGroupFilterNode](docs/GoogleListingGroupFilterNode.md)
 - [Zernio::GoogleListingGroupNode](docs/GoogleListingGroupNode.md)
 - [Zernio::GoogleListingGroupTree](docs/GoogleListingGroupTree.md)
 - [Zernio::GoogleLocationTargetingType](docs/GoogleLocationTargetingType.md)
 - [Zernio::GoogleManualCpc](docs/GoogleManualCpc.md)
 - [Zernio::GoogleNetworkSettings](docs/GoogleNetworkSettings.md)
 - [Zernio::GooglePmaxAssetGroup](docs/GooglePmaxAssetGroup.md)
 - [Zernio::GooglePmaxAssetGroupAssetsInner](docs/GooglePmaxAssetGroupAssetsInner.md)
 - [Zernio::GooglePmaxAssetGroupAssetsInnerPolicySummary](docs/GooglePmaxAssetGroupAssetsInnerPolicySummary.md)
 - [Zernio::GooglePmaxAssetGroupDetail](docs/GooglePmaxAssetGroupDetail.md)
 - [Zernio::GooglePmaxAssetGroupInput](docs/GooglePmaxAssetGroupInput.md)
 - [Zernio::GooglePmaxAssetGroupInputImages](docs/GooglePmaxAssetGroupInputImages.md)
 - [Zernio::GooglePmaxAssetGroupUpdate](docs/GooglePmaxAssetGroupUpdate.md)
 - [Zernio::GooglePmaxAssetGroupUpdateImages](docs/GooglePmaxAssetGroupUpdateImages.md)
 - [Zernio::GooglePolicyTopicEntry](docs/GooglePolicyTopicEntry.md)
 - [Zernio::GoogleRecommendation](docs/GoogleRecommendation.md)
 - [Zernio::GoogleRecommendationImpact](docs/GoogleRecommendationImpact.md)
 - [Zernio::GoogleRecommendationMetrics](docs/GoogleRecommendationMetrics.md)
 - [Zernio::GoogleRecommendationResult](docs/GoogleRecommendationResult.md)
 - [Zernio::GoogleRsaDescription](docs/GoogleRsaDescription.md)
 - [Zernio::GoogleRsaHeadline](docs/GoogleRsaHeadline.md)
 - [Zernio::GoogleSitelink](docs/GoogleSitelink.md)
 - [Zernio::GoogleStructuredSnippet](docs/GoogleStructuredSnippet.md)
 - [Zernio::GoogleTargetImpressionShare](docs/GoogleTargetImpressionShare.md)
 - [Zernio::GrantBusinessPartner200Response](docs/GrantBusinessPartner200Response.md)
 - [Zernio::GrantBusinessPartner200ResponsePartner](docs/GrantBusinessPartner200ResponsePartner.md)
 - [Zernio::GrantBusinessPartner201Response](docs/GrantBusinessPartner201Response.md)
 - [Zernio::GrantBusinessPartner201ResponsePartner](docs/GrantBusinessPartner201ResponsePartner.md)
 - [Zernio::GrantBusinessPartnerRequest](docs/GrantBusinessPartnerRequest.md)
 - [Zernio::GraphAutomationDefinition](docs/GraphAutomationDefinition.md)
 - [Zernio::GscDimensionFilter](docs/GscDimensionFilter.md)
 - [Zernio::GscDimensionFilterList](docs/GscDimensionFilterList.md)
 - [Zernio::HandleOAuthCallbackRequest](docs/HandleOAuthCallbackRequest.md)
 - [Zernio::HideAdComment200Response](docs/HideAdComment200Response.md)
 - [Zernio::HideAdCommentRequest](docs/HideAdCommentRequest.md)
 - [Zernio::HideInboxComment200Response](docs/HideInboxComment200Response.md)
 - [Zernio::HideInboxCommentRequest](docs/HideInboxCommentRequest.md)
 - [Zernio::HidePost200Response](docs/HidePost200Response.md)
 - [Zernio::HubSpotContactProperty](docs/HubSpotContactProperty.md)
 - [Zernio::HubSpotContactPropertyOptionsInner](docs/HubSpotContactPropertyOptionsInner.md)
 - [Zernio::HubSpotQualifiedLeads](docs/HubSpotQualifiedLeads.md)
 - [Zernio::HubSpotSettings](docs/HubSpotSettings.md)
 - [Zernio::HubSpotSettingsSyncIssue](docs/HubSpotSettingsSyncIssue.md)
 - [Zernio::Ids](docs/Ids.md)
 - [Zernio::ImapConnectResult](docs/ImapConnectResult.md)
 - [Zernio::ImapConnectResultAccount](docs/ImapConnectResultAccount.md)
 - [Zernio::ImapConnectResultFolders](docs/ImapConnectResultFolders.md)
 - [Zernio::ImapConnectResultSettings](docs/ImapConnectResultSettings.md)
 - [Zernio::ImapConnectResultStages](docs/ImapConnectResultStages.md)
 - [Zernio::ImapDiscovery](docs/ImapDiscovery.md)
 - [Zernio::ImapDiscoveryAuth](docs/ImapDiscoveryAuth.md)
 - [Zernio::ImapDiscoveryHostReplacementsInner](docs/ImapDiscoveryHostReplacementsInner.md)
 - [Zernio::ImapDiscoveryImap](docs/ImapDiscoveryImap.md)
 - [Zernio::ImapDiscoveryPreflightInner](docs/ImapDiscoveryPreflightInner.md)
 - [Zernio::ImapDiscoveryProvider](docs/ImapDiscoveryProvider.md)
 - [Zernio::ImapDiscoverySmtp](docs/ImapDiscoverySmtp.md)
 - [Zernio::ImessageAudienceContact](docs/ImessageAudienceContact.md)
 - [Zernio::ImessageAudienceContactOptIn](docs/ImessageAudienceContactOptIn.md)
 - [Zernio::ImessageSandboxContact](docs/ImessageSandboxContact.md)
 - [Zernio::ImessageSender](docs/ImessageSender.md)
 - [Zernio::ImessageSenderLifecycle](docs/ImessageSenderLifecycle.md)
 - [Zernio::InboundActivity](docs/InboundActivity.md)
 - [Zernio::InboxConversationAdMetadata](docs/InboxConversationAdMetadata.md)
 - [Zernio::InboxMessageEditAttachment](docs/InboxMessageEditAttachment.md)
 - [Zernio::InboxMessageEditHistoryEntry](docs/InboxMessageEditHistoryEntry.md)
 - [Zernio::InboxMetricRow](docs/InboxMetricRow.md)
 - [Zernio::InboxMetricRowAccount](docs/InboxMetricRowAccount.md)
 - [Zernio::InboxMetricRowConversation](docs/InboxMetricRowConversation.md)
 - [Zernio::InboxMetricsResponse](docs/InboxMetricsResponse.md)
 - [Zernio::InboxMetricsResponseMeta](docs/InboxMetricsResponseMeta.md)
 - [Zernio::InboxWebhookAccount](docs/InboxWebhookAccount.md)
 - [Zernio::InboxWebhookConversation](docs/InboxWebhookConversation.md)
 - [Zernio::InboxWebhookConversationDetail](docs/InboxWebhookConversationDetail.md)
 - [Zernio::InboxWebhookMessage](docs/InboxWebhookMessage.md)
 - [Zernio::InboxWebhookMessageAttachmentsInner](docs/InboxWebhookMessageAttachmentsInner.md)
 - [Zernio::InboxWebhookMessageAttachmentsInnerPayload](docs/InboxWebhookMessageAttachmentsInnerPayload.md)
 - [Zernio::InboxWebhookMessageSender](docs/InboxWebhookMessageSender.md)
 - [Zernio::InboxWebhookMessageSenderInstagramProfile](docs/InboxWebhookMessageSenderInstagramProfile.md)
 - [Zernio::InitiateTelegramConnect200Response](docs/InitiateTelegramConnect200Response.md)
 - [Zernio::InitiateTelegramConnect200ResponseAccount](docs/InitiateTelegramConnect200ResponseAccount.md)
 - [Zernio::InitiateTelegramConnectRequest](docs/InitiateTelegramConnectRequest.md)
 - [Zernio::InitiateWhatsAppCall200Response](docs/InitiateWhatsAppCall200Response.md)
 - [Zernio::InitiateWhatsAppCallRequest](docs/InitiateWhatsAppCallRequest.md)
 - [Zernio::InlineObject](docs/InlineObject.md)
 - [Zernio::InlineObject1](docs/InlineObject1.md)
 - [Zernio::InlineObject10](docs/InlineObject10.md)
 - [Zernio::InlineObject11](docs/InlineObject11.md)
 - [Zernio::InlineObject2](docs/InlineObject2.md)
 - [Zernio::InlineObject3](docs/InlineObject3.md)
 - [Zernio::InlineObject3Data](docs/InlineObject3Data.md)
 - [Zernio::InlineObject4](docs/InlineObject4.md)
 - [Zernio::InlineObject5](docs/InlineObject5.md)
 - [Zernio::InlineObject6](docs/InlineObject6.md)
 - [Zernio::InlineObject7](docs/InlineObject7.md)
 - [Zernio::InlineObject8](docs/InlineObject8.md)
 - [Zernio::InlineObject8Details](docs/InlineObject8Details.md)
 - [Zernio::InlineObject9](docs/InlineObject9.md)
 - [Zernio::InlineObject9Details](docs/InlineObject9Details.md)
 - [Zernio::InlineObjectOneOf](docs/InlineObjectOneOf.md)
 - [Zernio::InlineObjectOneOfAllOfDetails](docs/InlineObjectOneOfAllOfDetails.md)
 - [Zernio::InsightMetricRow](docs/InsightMetricRow.md)
 - [Zernio::InsightMetricsResponse](docs/InsightMetricsResponse.md)
 - [Zernio::InsightMetricsResponseMeta](docs/InsightMetricsResponseMeta.md)
 - [Zernio::InsightMetricsResponseMetaUnavailableMetricsInner](docs/InsightMetricsResponseMetaUnavailableMetricsInner.md)
 - [Zernio::InsightMetricsResponseMetaUnitsValue](docs/InsightMetricsResponseMetaUnitsValue.md)
 - [Zernio::InsightRetentionCurve](docs/InsightRetentionCurve.md)
 - [Zernio::InsightRetentionPoint](docs/InsightRetentionPoint.md)
 - [Zernio::InspectGoogleSearchConsoleUrl200Response](docs/InspectGoogleSearchConsoleUrl200Response.md)
 - [Zernio::InspectGoogleSearchConsoleUrl200ResponseData](docs/InspectGoogleSearchConsoleUrl200ResponseData.md)
 - [Zernio::InspectGoogleSearchConsoleUrlRequest](docs/InspectGoogleSearchConsoleUrlRequest.md)
 - [Zernio::InstagramAccountInsightsResponse](docs/InstagramAccountInsightsResponse.md)
 - [Zernio::InstagramAccountInsightsResponseDateRange](docs/InstagramAccountInsightsResponseDateRange.md)
 - [Zernio::InstagramAccountInsightsResponseMetricsValue](docs/InstagramAccountInsightsResponseMetricsValue.md)
 - [Zernio::InstagramAccountInsightsResponseMetricsValueBreakdownsInner](docs/InstagramAccountInsightsResponseMetricsValueBreakdownsInner.md)
 - [Zernio::InstagramAccountInsightsResponseMetricsValueValuesInner](docs/InstagramAccountInsightsResponseMetricsValueValuesInner.md)
 - [Zernio::InstagramAccountInsightsResponseUnavailableMetricsInner](docs/InstagramAccountInsightsResponseUnavailableMetricsInner.md)
 - [Zernio::InstagramAudioAsset](docs/InstagramAudioAsset.md)
 - [Zernio::InstagramBusinessDiscovery](docs/InstagramBusinessDiscovery.md)
 - [Zernio::InstagramBusinessDiscoveryMediaInner](docs/InstagramBusinessDiscoveryMediaInner.md)
 - [Zernio::InstagramBusinessDiscoveryMediaInnerChildrenInner](docs/InstagramBusinessDiscoveryMediaInnerChildrenInner.md)
 - [Zernio::InstagramBusinessDiscoveryProfile](docs/InstagramBusinessDiscoveryProfile.md)
 - [Zernio::InstagramCollaborationInvite](docs/InstagramCollaborationInvite.md)
 - [Zernio::InstagramDemographicsResponse](docs/InstagramDemographicsResponse.md)
 - [Zernio::InstagramDemographicsResponseDemographicsValueInner](docs/InstagramDemographicsResponseDemographicsValueInner.md)
 - [Zernio::InstagramHashtagMedia](docs/InstagramHashtagMedia.md)
 - [Zernio::InstagramHashtagResearch](docs/InstagramHashtagResearch.md)
 - [Zernio::InstagramHashtagResearchHashtag](docs/InstagramHashtagResearchHashtag.md)
 - [Zernio::InstagramLiveMedia](docs/InstagramLiveMedia.md)
 - [Zernio::InstagramMediaCollaborator](docs/InstagramMediaCollaborator.md)
 - [Zernio::InstagramMentionedComment](docs/InstagramMentionedComment.md)
 - [Zernio::InstagramMentionedCommentMedia](docs/InstagramMentionedCommentMedia.md)
 - [Zernio::InstagramMentionedMedia](docs/InstagramMentionedMedia.md)
 - [Zernio::InstagramPlatformData](docs/InstagramPlatformData.md)
 - [Zernio::InstagramPlatformDataAudioConfiguration](docs/InstagramPlatformDataAudioConfiguration.md)
 - [Zernio::InstagramPlatformDataDroppedCollaboratorsInner](docs/InstagramPlatformDataDroppedCollaboratorsInner.md)
 - [Zernio::InstagramPlatformDataPoll](docs/InstagramPlatformDataPoll.md)
 - [Zernio::InstagramPlatformDataTrialParams](docs/InstagramPlatformDataTrialParams.md)
 - [Zernio::InstagramPlatformDataUserTagsInner](docs/InstagramPlatformDataUserTagsInner.md)
 - [Zernio::InstagramTaggedMedia](docs/InstagramTaggedMedia.md)
 - [Zernio::InstagramVideoFallback](docs/InstagramVideoFallback.md)
 - [Zernio::InstagramVideoFallbackPlatformError](docs/InstagramVideoFallbackPlatformError.md)
 - [Zernio::InstallAutomationTemplate207Response](docs/InstallAutomationTemplate207Response.md)
 - [Zernio::InstallAutomationTemplate400Response](docs/InstallAutomationTemplate400Response.md)
 - [Zernio::InstallTrackingSiteWithTagManagerRequest](docs/InstallTrackingSiteWithTagManagerRequest.md)
 - [Zernio::InstallTrackingTagOnStore200Response](docs/InstallTrackingTagOnStore200Response.md)
 - [Zernio::InstallTrackingTagOnStore200ResponseInstall](docs/InstallTrackingTagOnStore200ResponseInstall.md)
 - [Zernio::InstallTrackingTagOnStore422Response](docs/InstallTrackingTagOnStore422Response.md)
 - [Zernio::InstallTrackingTagOnStore422ResponseDetails](docs/InstallTrackingTagOnStore422ResponseDetails.md)
 - [Zernio::InstallTrackingTagOnStoreRequest](docs/InstallTrackingTagOnStoreRequest.md)
 - [Zernio::InviteAdAccountToManagerRequest](docs/InviteAdAccountToManagerRequest.md)
 - [Zernio::InviteAdAccountUserRequest](docs/InviteAdAccountUserRequest.md)
 - [Zernio::JoinCreatorCampaign201Response](docs/JoinCreatorCampaign201Response.md)
 - [Zernio::JoinCreatorCampaignRequest](docs/JoinCreatorCampaignRequest.md)
 - [Zernio::KeywordEntry](docs/KeywordEntry.md)
 - [Zernio::KeywordEntryOneOf](docs/KeywordEntryOneOf.md)
 - [Zernio::LaunchCampaignAds200Response](docs/LaunchCampaignAds200Response.md)
 - [Zernio::LaunchCampaignAds200ResponseResultsInner](docs/LaunchCampaignAds200ResponseResultsInner.md)
 - [Zernio::LaunchCampaignAdsRequest](docs/LaunchCampaignAdsRequest.md)
 - [Zernio::LeadFormMeta](docs/LeadFormMeta.md)
 - [Zernio::LedgerAccountSide](docs/LedgerAccountSide.md)
 - [Zernio::LikeInboxComment200Response](docs/LikeInboxComment200Response.md)
 - [Zernio::LikeInboxCommentRequest](docs/LikeInboxCommentRequest.md)
 - [Zernio::LikePost200Response](docs/LikePost200Response.md)
 - [Zernio::LikePostRequest](docs/LikePostRequest.md)
 - [Zernio::LinkTrackingSiteAdAccount201Response](docs/LinkTrackingSiteAdAccount201Response.md)
 - [Zernio::LinkTrackingSiteAdAccountRequest](docs/LinkTrackingSiteAdAccountRequest.md)
 - [Zernio::LinkWhatsAppCatalogRequest](docs/LinkWhatsAppCatalogRequest.md)
 - [Zernio::LinkedInAdsPlatformData](docs/LinkedInAdsPlatformData.md)
 - [Zernio::LinkedInAdsPlatformDataCarousel](docs/LinkedInAdsPlatformDataCarousel.md)
 - [Zernio::LinkedInAdsPlatformDataCarouselCardsInner](docs/LinkedInAdsPlatformDataCarouselCardsInner.md)
 - [Zernio::LinkedInAdsPlatformDataConversation](docs/LinkedInAdsPlatformDataConversation.md)
 - [Zernio::LinkedInAdsPlatformDataConversationMessagesInner](docs/LinkedInAdsPlatformDataConversationMessagesInner.md)
 - [Zernio::LinkedInAdsPlatformDataConversationMessagesInnerButtonsInner](docs/LinkedInAdsPlatformDataConversationMessagesInnerButtonsInner.md)
 - [Zernio::LinkedInAdsPlatformDataDocument](docs/LinkedInAdsPlatformDataDocument.md)
 - [Zernio::LinkedInAdsPlatformDataEvent](docs/LinkedInAdsPlatformDataEvent.md)
 - [Zernio::LinkedInAdsPlatformDataFollower](docs/LinkedInAdsPlatformDataFollower.md)
 - [Zernio::LinkedInAdsPlatformDataFollowerDescription](docs/LinkedInAdsPlatformDataFollowerDescription.md)
 - [Zernio::LinkedInAdsPlatformDataFollowerHeadline](docs/LinkedInAdsPlatformDataFollowerHeadline.md)
 - [Zernio::LinkedInAdsPlatformDataJobs](docs/LinkedInAdsPlatformDataJobs.md)
 - [Zernio::LinkedInAdsPlatformDataJobsButtonLabel](docs/LinkedInAdsPlatformDataJobsButtonLabel.md)
 - [Zernio::LinkedInAdsPlatformDataJobsHeadline](docs/LinkedInAdsPlatformDataJobsHeadline.md)
 - [Zernio::LinkedInAdsPlatformDataSpotlight](docs/LinkedInAdsPlatformDataSpotlight.md)
 - [Zernio::LinkedInAdsPlatformDataTextAd](docs/LinkedInAdsPlatformDataTextAd.md)
 - [Zernio::LinkedInAdsPlatformDataThoughtLeader](docs/LinkedInAdsPlatformDataThoughtLeader.md)
 - [Zernio::LinkedInAggregateAnalyticsDailyResponse](docs/LinkedInAggregateAnalyticsDailyResponse.md)
 - [Zernio::LinkedInAggregateAnalyticsDailyResponseAnalytics](docs/LinkedInAggregateAnalyticsDailyResponseAnalytics.md)
 - [Zernio::LinkedInAggregateAnalyticsDailyResponseAnalyticsImpressionsInner](docs/LinkedInAggregateAnalyticsDailyResponseAnalyticsImpressionsInner.md)
 - [Zernio::LinkedInAggregateAnalyticsTotalResponse](docs/LinkedInAggregateAnalyticsTotalResponse.md)
 - [Zernio::LinkedInAggregateAnalyticsTotalResponseAnalytics](docs/LinkedInAggregateAnalyticsTotalResponseAnalytics.md)
 - [Zernio::LinkedInLeadForm](docs/LinkedInLeadForm.md)
 - [Zernio::LinkedInLeadFormId](docs/LinkedInLeadFormId.md)
 - [Zernio::LinkedInLeadFormOwner](docs/LinkedInLeadFormOwner.md)
 - [Zernio::LinkedInLeadFormPlatformData](docs/LinkedInLeadFormPlatformData.md)
 - [Zernio::LinkedInLeadFormPlatformDataConsentsInner](docs/LinkedInLeadFormPlatformDataConsentsInner.md)
 - [Zernio::LinkedInLeadFormPlatformDataLocale](docs/LinkedInLeadFormPlatformDataLocale.md)
 - [Zernio::LinkedInLeadFormPlatformDataQuestionsInner](docs/LinkedInLeadFormPlatformDataQuestionsInner.md)
 - [Zernio::LinkedInLeadFormPlatformDataQuestionsInnerOneOf](docs/LinkedInLeadFormPlatformDataQuestionsInnerOneOf.md)
 - [Zernio::LinkedInLeadFormPlatformDataQuestionsInnerOneOf1](docs/LinkedInLeadFormPlatformDataQuestionsInnerOneOf1.md)
 - [Zernio::LinkedInLeadFormPlatformDataQuestionsInnerOneOf1ChoicesInner](docs/LinkedInLeadFormPlatformDataQuestionsInnerOneOf1ChoicesInner.md)
 - [Zernio::LinkedInMentionIssue](docs/LinkedInMentionIssue.md)
 - [Zernio::LinkedInPlatformData](docs/LinkedInPlatformData.md)
 - [Zernio::LinkedInPlatformDataAudience](docs/LinkedInPlatformDataAudience.md)
 - [Zernio::LinkedInPlatformDataAudienceInterfaceLocalesInner](docs/LinkedInPlatformDataAudienceInterfaceLocalesInner.md)
 - [Zernio::LinkedInPlatformDataPoll](docs/LinkedInPlatformDataPoll.md)
 - [Zernio::ListAccountCallAssets200Response](docs/ListAccountCallAssets200Response.md)
 - [Zernio::ListAccountCallAssets200ResponseCallAssetsInner](docs/ListAccountCallAssets200ResponseCallAssetsInner.md)
 - [Zernio::ListAccountCallouts200Response](docs/ListAccountCallouts200Response.md)
 - [Zernio::ListAccountCallouts200ResponseCalloutsInner](docs/ListAccountCallouts200ResponseCalloutsInner.md)
 - [Zernio::ListAccountGroups200Response](docs/ListAccountGroups200Response.md)
 - [Zernio::ListAccountGroups200ResponseGroupsInner](docs/ListAccountGroups200ResponseGroupsInner.md)
 - [Zernio::ListAccountSitelinks200Response](docs/ListAccountSitelinks200Response.md)
 - [Zernio::ListAccountSitelinks200ResponseSitelinksInner](docs/ListAccountSitelinks200ResponseSitelinksInner.md)
 - [Zernio::ListAccountStructuredSnippets200Response](docs/ListAccountStructuredSnippets200Response.md)
 - [Zernio::ListAccountStructuredSnippets200ResponseStructuredSnippetsInner](docs/ListAccountStructuredSnippets200ResponseStructuredSnippetsInner.md)
 - [Zernio::ListAdAccountRuleAlerts200Response](docs/ListAdAccountRuleAlerts200Response.md)
 - [Zernio::ListAdAccountRuleAlerts200ResponseAlertsInner](docs/ListAdAccountRuleAlerts200ResponseAlertsInner.md)
 - [Zernio::ListAdAccountUserInvitationApprovals200Response](docs/ListAdAccountUserInvitationApprovals200Response.md)
 - [Zernio::ListAdAccountUserInvitations200Response](docs/ListAdAccountUserInvitations200Response.md)
 - [Zernio::ListAdAccountUsers200Response](docs/ListAdAccountUsers200Response.md)
 - [Zernio::ListAdAccounts200Response](docs/ListAdAccounts200Response.md)
 - [Zernio::ListAdAccounts200ResponseAccountsInner](docs/ListAdAccounts200ResponseAccountsInner.md)
 - [Zernio::ListAdAccounts200ResponseAccountsInnerFundingSourceDetails](docs/ListAdAccounts200ResponseAccountsInnerFundingSourceDetails.md)
 - [Zernio::ListAdAudiences200Response](docs/ListAdAudiences200Response.md)
 - [Zernio::ListAdAudiences200ResponseAudiencesInner](docs/ListAdAudiences200ResponseAudiencesInner.md)
 - [Zernio::ListAdCampaigns200Response](docs/ListAdCampaigns200Response.md)
 - [Zernio::ListAdCatalogFeedUploads200Response](docs/ListAdCatalogFeedUploads200Response.md)
 - [Zernio::ListAdCatalogFeeds200Response](docs/ListAdCatalogFeeds200Response.md)
 - [Zernio::ListAdCatalogProductSets200Response](docs/ListAdCatalogProductSets200Response.md)
 - [Zernio::ListAdCatalogProductSets200ResponseProductSetsInner](docs/ListAdCatalogProductSets200ResponseProductSetsInner.md)
 - [Zernio::ListAdCatalogProducts200Response](docs/ListAdCatalogProducts200Response.md)
 - [Zernio::ListAdCatalogs200Response](docs/ListAdCatalogs200Response.md)
 - [Zernio::ListAdChanges200Response](docs/ListAdChanges200Response.md)
 - [Zernio::ListAdConversionAssociations200Response](docs/ListAdConversionAssociations200Response.md)
 - [Zernio::ListAdConversionAssociations200ResponseAssociationsInner](docs/ListAdConversionAssociations200ResponseAssociationsInner.md)
 - [Zernio::ListAdConversionDestinations200Response](docs/ListAdConversionDestinations200Response.md)
 - [Zernio::ListAdConversionDestinations200ResponseDestinationsInner](docs/ListAdConversionDestinations200ResponseDestinationsInner.md)
 - [Zernio::ListAdConversionDestinations200ResponseDestinationsInnerConversionEventsInner](docs/ListAdConversionDestinations200ResponseDestinationsInnerConversionEventsInner.md)
 - [Zernio::ListAdConversionGoals200Response](docs/ListAdConversionGoals200Response.md)
 - [Zernio::ListAdCreatives200Response](docs/ListAdCreatives200Response.md)
 - [Zernio::ListAdCustomConversions200Response](docs/ListAdCustomConversions200Response.md)
 - [Zernio::ListAdGroupAssets200Response](docs/ListAdGroupAssets200Response.md)
 - [Zernio::ListAdGroupAssets200ResponseCallAssetsInner](docs/ListAdGroupAssets200ResponseCallAssetsInner.md)
 - [Zernio::ListAdGroupAssets200ResponseCalloutsInner](docs/ListAdGroupAssets200ResponseCalloutsInner.md)
 - [Zernio::ListAdGroupAssets200ResponseImagesInner](docs/ListAdGroupAssets200ResponseImagesInner.md)
 - [Zernio::ListAdGroupAssets200ResponseOtherAssetsInner](docs/ListAdGroupAssets200ResponseOtherAssetsInner.md)
 - [Zernio::ListAdGroupAssets200ResponseSitelinksInner](docs/ListAdGroupAssets200ResponseSitelinksInner.md)
 - [Zernio::ListAdGroupAssets200ResponseStructuredSnippetsInner](docs/ListAdGroupAssets200ResponseStructuredSnippetsInner.md)
 - [Zernio::ListAdImages200Response](docs/ListAdImages200Response.md)
 - [Zernio::ListAdKeywords200Response](docs/ListAdKeywords200Response.md)
 - [Zernio::ListAdLabels200Response](docs/ListAdLabels200Response.md)
 - [Zernio::ListAdLabels200ResponseDataInner](docs/ListAdLabels200ResponseDataInner.md)
 - [Zernio::ListAdLabels200ResponseDataInnerAnyOf](docs/ListAdLabels200ResponseDataInnerAnyOf.md)
 - [Zernio::ListAdLabels200ResponsePaging](docs/ListAdLabels200ResponsePaging.md)
 - [Zernio::ListAdNegativeKeywordLists200Response](docs/ListAdNegativeKeywordLists200Response.md)
 - [Zernio::ListAdPresets200Response](docs/ListAdPresets200Response.md)
 - [Zernio::ListAdPresets200ResponsePresetsInner](docs/ListAdPresets200ResponsePresetsInner.md)
 - [Zernio::ListAdPresets200ResponsePresetsInnerWelcomeMessage](docs/ListAdPresets200ResponsePresetsInnerWelcomeMessage.md)
 - [Zernio::ListAdRuleActivity200Response](docs/ListAdRuleActivity200Response.md)
 - [Zernio::ListAdRuleAlerts200Response](docs/ListAdRuleAlerts200Response.md)
 - [Zernio::ListAdRuleAlerts200ResponseAlertsInner](docs/ListAdRuleAlerts200ResponseAlertsInner.md)
 - [Zernio::ListAdRuleRuns200Response](docs/ListAdRuleRuns200Response.md)
 - [Zernio::ListAdRuleTemplates200Response](docs/ListAdRuleTemplates200Response.md)
 - [Zernio::ListAdRuleTemplates200ResponseTemplatesInner](docs/ListAdRuleTemplates200ResponseTemplatesInner.md)
 - [Zernio::ListAdRules200Response](docs/ListAdRules200Response.md)
 - [Zernio::ListAdSets200Response](docs/ListAdSets200Response.md)
 - [Zernio::ListAdSets200ResponseAdSetsInner](docs/ListAdSets200ResponseAdSetsInner.md)
 - [Zernio::ListAdSets200ResponseAdSetsInnerBudget](docs/ListAdSets200ResponseAdSetsInnerBudget.md)
 - [Zernio::ListAdSets200ResponseAdSetsInnerSchedule](docs/ListAdSets200ResponseAdSetsInnerSchedule.md)
 - [Zernio::ListAdSets200ResponseAdSetsInnerTargeting](docs/ListAdSets200ResponseAdSetsInnerTargeting.md)
 - [Zernio::ListAdStudies200Response](docs/ListAdStudies200Response.md)
 - [Zernio::ListAdVideos200Response](docs/ListAdVideos200Response.md)
 - [Zernio::ListAds202Response](docs/ListAds202Response.md)
 - [Zernio::ListAdsAlerts200Response](docs/ListAdsAlerts200Response.md)
 - [Zernio::ListAdsAlerts200ResponseCounts](docs/ListAdsAlerts200ResponseCounts.md)
 - [Zernio::ListAdsBusinessCenters200Response](docs/ListAdsBusinessCenters200Response.md)
 - [Zernio::ListAdsByPerformance202Response](docs/ListAdsByPerformance202Response.md)
 - [Zernio::ListAdsInstagramAccounts200Response](docs/ListAdsInstagramAccounts200Response.md)
 - [Zernio::ListAdsInstagramAccounts200ResponseAccountsInner](docs/ListAdsInstagramAccounts200ResponseAccountsInner.md)
 - [Zernio::ListAdsInstagramAccounts200ResponsePagesInner](docs/ListAdsInstagramAccounts200ResponsePagesInner.md)
 - [Zernio::ListAdsInstagramAccounts200ResponseResolved](docs/ListAdsInstagramAccounts200ResponseResolved.md)
 - [Zernio::ListAdsInstagramPosts200Response](docs/ListAdsInstagramPosts200Response.md)
 - [Zernio::ListAdsInstagramPosts200ResponsePaging](docs/ListAdsInstagramPosts200ResponsePaging.md)
 - [Zernio::ListAdsInstagramPosts200ResponsePostsInner](docs/ListAdsInstagramPosts200ResponsePostsInner.md)
 - [Zernio::ListAdsTikTokIdentities200Response](docs/ListAdsTikTokIdentities200Response.md)
 - [Zernio::ListAdsTikTokIdentities200ResponseIdentitiesInner](docs/ListAdsTikTokIdentities200ResponseIdentitiesInner.md)
 - [Zernio::ListAdvertisableApplications200Response](docs/ListAdvertisableApplications200Response.md)
 - [Zernio::ListAdvertisableApplications200ResponseApplicationsInner](docs/ListAdvertisableApplications200ResponseApplicationsInner.md)
 - [Zernio::ListAiProviderKeys200Response](docs/ListAiProviderKeys200Response.md)
 - [Zernio::ListAiProviderKeys200ResponseProviders](docs/ListAiProviderKeys200ResponseProviders.md)
 - [Zernio::ListApiKeys200Response](docs/ListApiKeys200Response.md)
 - [Zernio::ListAutomationActions200Response](docs/ListAutomationActions200Response.md)
 - [Zernio::ListAutomationApprovals200Response](docs/ListAutomationApprovals200Response.md)
 - [Zernio::ListAutomationChecks200Response](docs/ListAutomationChecks200Response.md)
 - [Zernio::ListAutomationRuns200Response](docs/ListAutomationRuns200Response.md)
 - [Zernio::ListAutomationTemplates200Response](docs/ListAutomationTemplates200Response.md)
 - [Zernio::ListAutomations200Response](docs/ListAutomations200Response.md)
 - [Zernio::ListBidStrategies200Response](docs/ListBidStrategies200Response.md)
 - [Zernio::ListBlogArticles200Response](docs/ListBlogArticles200Response.md)
 - [Zernio::ListBlogs200Response](docs/ListBlogs200Response.md)
 - [Zernio::ListBrandedCallingCallReasons200Response](docs/ListBrandedCallingCallReasons200Response.md)
 - [Zernio::ListBrandedCallingEnterprises200Response](docs/ListBrandedCallingEnterprises200Response.md)
 - [Zernio::ListBrandedCallingIdentities200Response](docs/ListBrandedCallingIdentities200Response.md)
 - [Zernio::ListBrandedCallingIdentityNumbers200Response](docs/ListBrandedCallingIdentityNumbers200Response.md)
 - [Zernio::ListBroadcastRecipients200Response](docs/ListBroadcastRecipients200Response.md)
 - [Zernio::ListBroadcastRecipients200ResponseRecipientsInner](docs/ListBroadcastRecipients200ResponseRecipientsInner.md)
 - [Zernio::ListBroadcastRecipients200ResponseSummary](docs/ListBroadcastRecipients200ResponseSummary.md)
 - [Zernio::ListBroadcasts200Response](docs/ListBroadcasts200Response.md)
 - [Zernio::ListBroadcasts200ResponseBroadcastsInner](docs/ListBroadcasts200ResponseBroadcastsInner.md)
 - [Zernio::ListBusinessAgentAllowlist200Response](docs/ListBusinessAgentAllowlist200Response.md)
 - [Zernio::ListBusinessAgentConnectorTools200Response](docs/ListBusinessAgentConnectorTools200Response.md)
 - [Zernio::ListBusinessAgentConnectors200Response](docs/ListBusinessAgentConnectors200Response.md)
 - [Zernio::ListBusinessAgentFaqs200Response](docs/ListBusinessAgentFaqs200Response.md)
 - [Zernio::ListBusinessAgentFiles200Response](docs/ListBusinessAgentFiles200Response.md)
 - [Zernio::ListBusinessAgentSettings200Response](docs/ListBusinessAgentSettings200Response.md)
 - [Zernio::ListBusinessAgentSkills200Response](docs/ListBusinessAgentSkills200Response.md)
 - [Zernio::ListBusinessAgentUiSkills200Response](docs/ListBusinessAgentUiSkills200Response.md)
 - [Zernio::ListBusinessAgentWebsites200Response](docs/ListBusinessAgentWebsites200Response.md)
 - [Zernio::ListBusinessPartners200Response](docs/ListBusinessPartners200Response.md)
 - [Zernio::ListCalendarEventInstances200Response](docs/ListCalendarEventInstances200Response.md)
 - [Zernio::ListCalendarEventInstances200ResponsePagination](docs/ListCalendarEventInstances200ResponsePagination.md)
 - [Zernio::ListCalendarEvents200Response](docs/ListCalendarEvents200Response.md)
 - [Zernio::ListCalendars200Response](docs/ListCalendars200Response.md)
 - [Zernio::ListCalls200Response](docs/ListCalls200Response.md)
 - [Zernio::ListCalls200ResponseCallsInner](docs/ListCalls200ResponseCallsInner.md)
 - [Zernio::ListCampaignAssets200Response](docs/ListCampaignAssets200Response.md)
 - [Zernio::ListCampaignAssets200ResponseBusinessLogosInner](docs/ListCampaignAssets200ResponseBusinessLogosInner.md)
 - [Zernio::ListCampaignAssets200ResponseBusinessNamesInner](docs/ListCampaignAssets200ResponseBusinessNamesInner.md)
 - [Zernio::ListCampaignAssets200ResponseCallAssetsInner](docs/ListCampaignAssets200ResponseCallAssetsInner.md)
 - [Zernio::ListCampaignAssets200ResponseCalloutsInner](docs/ListCampaignAssets200ResponseCalloutsInner.md)
 - [Zernio::ListCampaignAssets200ResponseImagesInner](docs/ListCampaignAssets200ResponseImagesInner.md)
 - [Zernio::ListCampaignAssets200ResponseOtherAssetsInner](docs/ListCampaignAssets200ResponseOtherAssetsInner.md)
 - [Zernio::ListCampaignAssets200ResponseSitelinksInner](docs/ListCampaignAssets200ResponseSitelinksInner.md)
 - [Zernio::ListCampaignAssets200ResponseStructuredSnippetsInner](docs/ListCampaignAssets200ResponseStructuredSnippetsInner.md)
 - [Zernio::ListCampaignDrafts200Response](docs/ListCampaignDrafts200Response.md)
 - [Zernio::ListCampaignLedger200Response](docs/ListCampaignLedger200Response.md)
 - [Zernio::ListCampaignLedger200ResponsePagination](docs/ListCampaignLedger200ResponsePagination.md)
 - [Zernio::ListCampaignManagerProfiles200Response](docs/ListCampaignManagerProfiles200Response.md)
 - [Zernio::ListCampaignManagerProfiles200ResponseProfilesInner](docs/ListCampaignManagerProfiles200ResponseProfilesInner.md)
 - [Zernio::ListCampaignNegativeKeywords200Response](docs/ListCampaignNegativeKeywords200Response.md)
 - [Zernio::ListCampaignNegativeKeywords200ResponseKeywordsInner](docs/ListCampaignNegativeKeywords200ResponseKeywordsInner.md)
 - [Zernio::ListCampaignOrders200Response](docs/ListCampaignOrders200Response.md)
 - [Zernio::ListCampaignOrders200ResponseOrdersInner](docs/ListCampaignOrders200ResponseOrdersInner.md)
 - [Zernio::ListCampaignOrders200ResponseReferralsInner](docs/ListCampaignOrders200ResponseReferralsInner.md)
 - [Zernio::ListCampaignParticipants200Response](docs/ListCampaignParticipants200Response.md)
 - [Zernio::ListCampaignPayables200Response](docs/ListCampaignPayables200Response.md)
 - [Zernio::ListCampaignPayoutBatches200Response](docs/ListCampaignPayoutBatches200Response.md)
 - [Zernio::ListCampaignResultConversionActions200Response](docs/ListCampaignResultConversionActions200Response.md)
 - [Zernio::ListCampaignResultConversionActions200ResponseConversionActionsInner](docs/ListCampaignResultConversionActions200ResponseConversionActionsInner.md)
 - [Zernio::ListCampaignResultMetrics200Response](docs/ListCampaignResultMetrics200Response.md)
 - [Zernio::ListCampaignResults200Response](docs/ListCampaignResults200Response.md)
 - [Zernio::ListCampaignResults200ResponseCampaignsInner](docs/ListCampaignResults200ResponseCampaignsInner.md)
 - [Zernio::ListCampaignSamples200Response](docs/ListCampaignSamples200Response.md)
 - [Zernio::ListCampaignSubmissions200Response](docs/ListCampaignSubmissions200Response.md)
 - [Zernio::ListChangelog200Response](docs/ListChangelog200Response.md)
 - [Zernio::ListCommentAutomationLogs200Response](docs/ListCommentAutomationLogs200Response.md)
 - [Zernio::ListCommentAutomationLogs200ResponseMisses](docs/ListCommentAutomationLogs200ResponseMisses.md)
 - [Zernio::ListCommentAutomationLogs200ResponseMissesSamplesInner](docs/ListCommentAutomationLogs200ResponseMissesSamplesInner.md)
 - [Zernio::ListCommentAutomations200Response](docs/ListCommentAutomations200Response.md)
 - [Zernio::ListCommentAutomations200ResponseAutomationsInner](docs/ListCommentAutomations200ResponseAutomationsInner.md)
 - [Zernio::ListCommerceCatalogSyncs200Response](docs/ListCommerceCatalogSyncs200Response.md)
 - [Zernio::ListCommerceChannels200Response](docs/ListCommerceChannels200Response.md)
 - [Zernio::ListCommerceCollections200Response](docs/ListCommerceCollections200Response.md)
 - [Zernio::ListCommerceCustomers200Response](docs/ListCommerceCustomers200Response.md)
 - [Zernio::ListCommerceDiscounts200Response](docs/ListCommerceDiscounts200Response.md)
 - [Zernio::ListCommerceInventory200Response](docs/ListCommerceInventory200Response.md)
 - [Zernio::ListCommerceLocations200Response](docs/ListCommerceLocations200Response.md)
 - [Zernio::ListCommerceMarkets200Response](docs/ListCommerceMarkets200Response.md)
 - [Zernio::ListCommerceMenus200Response](docs/ListCommerceMenus200Response.md)
 - [Zernio::ListCommerceMetaobjectDefinitions200Response](docs/ListCommerceMetaobjectDefinitions200Response.md)
 - [Zernio::ListCommerceMetaobjects200Response](docs/ListCommerceMetaobjects200Response.md)
 - [Zernio::ListCommerceOrders200Response](docs/ListCommerceOrders200Response.md)
 - [Zernio::ListCommercePages200Response](docs/ListCommercePages200Response.md)
 - [Zernio::ListCommercePriceLists200Response](docs/ListCommercePriceLists200Response.md)
 - [Zernio::ListCommerceProductMetafields200Response](docs/ListCommerceProductMetafields200Response.md)
 - [Zernio::ListCommerceProducts200Response](docs/ListCommerceProducts200Response.md)
 - [Zernio::ListCommerceRedirects200Response](docs/ListCommerceRedirects200Response.md)
 - [Zernio::ListConnectCustomDomains200Response](docs/ListConnectCustomDomains200Response.md)
 - [Zernio::ListConnectedApps200Response](docs/ListConnectedApps200Response.md)
 - [Zernio::ListContactGroups200Response](docs/ListContactGroups200Response.md)
 - [Zernio::ListContactGroups200ResponseDataInner](docs/ListContactGroups200ResponseDataInner.md)
 - [Zernio::ListContactGroups200ResponseMeta](docs/ListContactGroups200ResponseMeta.md)
 - [Zernio::ListContacts200Response](docs/ListContacts200Response.md)
 - [Zernio::ListContacts200ResponseContactsInner](docs/ListContacts200ResponseContactsInner.md)
 - [Zernio::ListContacts200ResponseFilters](docs/ListContacts200ResponseFilters.md)
 - [Zernio::ListConversionActions200Response](docs/ListConversionActions200Response.md)
 - [Zernio::ListConversionAuditMonitors200Response](docs/ListConversionAuditMonitors200Response.md)
 - [Zernio::ListConversionDestinations200Response](docs/ListConversionDestinations200Response.md)
 - [Zernio::ListConversionDestinations200ResponseDestinationsInner](docs/ListConversionDestinations200ResponseDestinationsInner.md)
 - [Zernio::ListCreatorCampaigns200Response](docs/ListCreatorCampaigns200Response.md)
 - [Zernio::ListCrmDeals200Response](docs/ListCrmDeals200Response.md)
 - [Zernio::ListCrmOwners200Response](docs/ListCrmOwners200Response.md)
 - [Zernio::ListCustomConversionGoals200Response](docs/ListCustomConversionGoals200Response.md)
 - [Zernio::ListCustomFields200Response](docs/ListCustomFields200Response.md)
 - [Zernio::ListCustomFields200ResponseFieldsInner](docs/ListCustomFields200ResponseFieldsInner.md)
 - [Zernio::ListDiscordGuildMembers200Response](docs/ListDiscordGuildMembers200Response.md)
 - [Zernio::ListDiscordGuildMembers200ResponsePagination](docs/ListDiscordGuildMembers200ResponsePagination.md)
 - [Zernio::ListDiscordGuildRoles200Response](docs/ListDiscordGuildRoles200Response.md)
 - [Zernio::ListDiscordGuildRoles200ResponseDataInner](docs/ListDiscordGuildRoles200ResponseDataInner.md)
 - [Zernio::ListDiscordPinnedMessages200Response](docs/ListDiscordPinnedMessages200Response.md)
 - [Zernio::ListDiscordPinnedMessages200ResponseDataInner](docs/ListDiscordPinnedMessages200ResponseDataInner.md)
 - [Zernio::ListDiscordScheduledEvents200Response](docs/ListDiscordScheduledEvents200Response.md)
 - [Zernio::ListEmailDrafts200Response](docs/ListEmailDrafts200Response.md)
 - [Zernio::ListEmailFolders200Response](docs/ListEmailFolders200Response.md)
 - [Zernio::ListEmailLabels200Response](docs/ListEmailLabels200Response.md)
 - [Zernio::ListEmailMessages200Response](docs/ListEmailMessages200Response.md)
 - [Zernio::ListEmailSendAs200Response](docs/ListEmailSendAs200Response.md)
 - [Zernio::ListEmailSendAs200ResponseMeta](docs/ListEmailSendAs200ResponseMeta.md)
 - [Zernio::ListEmailSharedMailboxes200Response](docs/ListEmailSharedMailboxes200Response.md)
 - [Zernio::ListEmailSignatures200Response](docs/ListEmailSignatures200Response.md)
 - [Zernio::ListEmailThreads200Response](docs/ListEmailThreads200Response.md)
 - [Zernio::ListEventDestinations200Response](docs/ListEventDestinations200Response.md)
 - [Zernio::ListEventNames200Response](docs/ListEventNames200Response.md)
 - [Zernio::ListEventNames200ResponseNamesInner](docs/ListEventNames200ResponseNamesInner.md)
 - [Zernio::ListEvents200Response](docs/ListEvents200Response.md)
 - [Zernio::ListEvents200ResponseEventsInner](docs/ListEvents200ResponseEventsInner.md)
 - [Zernio::ListEvents200ResponseEventsInnerAllOfDeliveriesInner](docs/ListEvents200ResponseEventsInnerAllOfDeliveriesInner.md)
 - [Zernio::ListExternalPosts200Response](docs/ListExternalPosts200Response.md)
 - [Zernio::ListExternalPosts200ResponsePostsInner](docs/ListExternalPosts200ResponsePostsInner.md)
 - [Zernio::ListFacebookAlbums200Response](docs/ListFacebookAlbums200Response.md)
 - [Zernio::ListFacebookBlockedUsers200Response](docs/ListFacebookBlockedUsers200Response.md)
 - [Zernio::ListFacebookPages200Response](docs/ListFacebookPages200Response.md)
 - [Zernio::ListFacebookPages200ResponsePagesInner](docs/ListFacebookPages200ResponsePagesInner.md)
 - [Zernio::ListFacebookTaggedPosts200Response](docs/ListFacebookTaggedPosts200Response.md)
 - [Zernio::ListFacebookVisitorPosts200Response](docs/ListFacebookVisitorPosts200Response.md)
 - [Zernio::ListFiles200Response](docs/ListFiles200Response.md)
 - [Zernio::ListFormLeads200Response](docs/ListFormLeads200Response.md)
 - [Zernio::ListFormLeads200ResponseLeadsInner](docs/ListFormLeads200ResponseLeadsInner.md)
 - [Zernio::ListFormLeads200ResponseMeta](docs/ListFormLeads200ResponseMeta.md)
 - [Zernio::ListFormLeads200ResponsePagination](docs/ListFormLeads200ResponsePagination.md)
 - [Zernio::ListForwardingRules200Response](docs/ListForwardingRules200Response.md)
 - [Zernio::ListGoogleAnalyticsProperties200Response](docs/ListGoogleAnalyticsProperties200Response.md)
 - [Zernio::ListGoogleAnalyticsProperties200ResponsePropertiesInner](docs/ListGoogleAnalyticsProperties200ResponsePropertiesInner.md)
 - [Zernio::ListGoogleAssetGroups200Response](docs/ListGoogleAssetGroups200Response.md)
 - [Zernio::ListGoogleBusinessCategories200Response](docs/ListGoogleBusinessCategories200Response.md)
 - [Zernio::ListGoogleBusinessCategories200ResponseCategoriesInner](docs/ListGoogleBusinessCategories200ResponseCategoriesInner.md)
 - [Zernio::ListGoogleBusinessLocations200Response](docs/ListGoogleBusinessLocations200Response.md)
 - [Zernio::ListGoogleBusinessLocations200ResponseLocationsInner](docs/ListGoogleBusinessLocations200ResponseLocationsInner.md)
 - [Zernio::ListGoogleBusinessMedia200Response](docs/ListGoogleBusinessMedia200Response.md)
 - [Zernio::ListGoogleBusinessMedia200ResponseMediaItemsInner](docs/ListGoogleBusinessMedia200ResponseMediaItemsInner.md)
 - [Zernio::ListGoogleBusinessMedia200ResponseMediaItemsInnerLocationAssociation](docs/ListGoogleBusinessMedia200ResponseMediaItemsInnerLocationAssociation.md)
 - [Zernio::ListGoogleBusinessPlaceActions200Response](docs/ListGoogleBusinessPlaceActions200Response.md)
 - [Zernio::ListGoogleBusinessPlaceActions200ResponsePlaceActionLinksInner](docs/ListGoogleBusinessPlaceActions200ResponsePlaceActionLinksInner.md)
 - [Zernio::ListGoogleRecommendations200Response](docs/ListGoogleRecommendations200Response.md)
 - [Zernio::ListGoogleSearchConsoleSitemaps200Response](docs/ListGoogleSearchConsoleSitemaps200Response.md)
 - [Zernio::ListGoogleSearchConsoleSitemaps200ResponseDataInner](docs/ListGoogleSearchConsoleSitemaps200ResponseDataInner.md)
 - [Zernio::ListGoogleSearchConsoleSitemaps200ResponseDataInnerContentsInner](docs/ListGoogleSearchConsoleSitemaps200ResponseDataInnerContentsInner.md)
 - [Zernio::ListGoogleSearchConsoleSitemaps200ResponseMeta](docs/ListGoogleSearchConsoleSitemaps200ResponseMeta.md)
 - [Zernio::ListGoogleSearchConsoleSites200Response](docs/ListGoogleSearchConsoleSites200Response.md)
 - [Zernio::ListGoogleSearchConsoleSites200ResponseSitesInner](docs/ListGoogleSearchConsoleSites200ResponseSitesInner.md)
 - [Zernio::ListHighDemandPeriods200Response](docs/ListHighDemandPeriods200Response.md)
 - [Zernio::ListHubSpotContactProperties200Response](docs/ListHubSpotContactProperties200Response.md)
 - [Zernio::ListImessageAudience200Response](docs/ListImessageAudience200Response.md)
 - [Zernio::ListImessageAvailableNumbers200Response](docs/ListImessageAvailableNumbers200Response.md)
 - [Zernio::ListImessageAvailableNumbers200ResponseNumbersInner](docs/ListImessageAvailableNumbers200ResponseNumbersInner.md)
 - [Zernio::ListImessageSandboxContacts200Response](docs/ListImessageSandboxContacts200Response.md)
 - [Zernio::ListImessageSandboxContacts200ResponseSandbox](docs/ListImessageSandboxContacts200ResponseSandbox.md)
 - [Zernio::ListImessageSenderOrders200Response](docs/ListImessageSenderOrders200Response.md)
 - [Zernio::ListImessageSenders200Response](docs/ListImessageSenders200Response.md)
 - [Zernio::ListInboxComments200Response](docs/ListInboxComments200Response.md)
 - [Zernio::ListInboxComments200ResponseDataInner](docs/ListInboxComments200ResponseDataInner.md)
 - [Zernio::ListInboxComments200ResponseMeta](docs/ListInboxComments200ResponseMeta.md)
 - [Zernio::ListInboxComments200ResponseMetaFailedAccountsInner](docs/ListInboxComments200ResponseMetaFailedAccountsInner.md)
 - [Zernio::ListInboxConversationAnalytics200Response](docs/ListInboxConversationAnalytics200Response.md)
 - [Zernio::ListInboxConversationAnalytics200ResponseItemsInner](docs/ListInboxConversationAnalytics200ResponseItemsInner.md)
 - [Zernio::ListInboxConversationAnalytics200ResponsePagination](docs/ListInboxConversationAnalytics200ResponsePagination.md)
 - [Zernio::ListInboxConversations200Response](docs/ListInboxConversations200Response.md)
 - [Zernio::ListInboxConversations200ResponseDataInner](docs/ListInboxConversations200ResponseDataInner.md)
 - [Zernio::ListInboxConversations200ResponseDataInnerInstagramProfile](docs/ListInboxConversations200ResponseDataInnerInstagramProfile.md)
 - [Zernio::ListInboxConversations200ResponseMeta](docs/ListInboxConversations200ResponseMeta.md)
 - [Zernio::ListInboxConversations200ResponseMetaAccountsSkippedInner](docs/ListInboxConversations200ResponseMetaAccountsSkippedInner.md)
 - [Zernio::ListInboxConversations200ResponseMetaFailedAccountsInner](docs/ListInboxConversations200ResponseMetaFailedAccountsInner.md)
 - [Zernio::ListInboxConversations200ResponseSync](docs/ListInboxConversations200ResponseSync.md)
 - [Zernio::ListInboxLabels200Response](docs/ListInboxLabels200Response.md)
 - [Zernio::ListInboxLabels200ResponseLabelsInner](docs/ListInboxLabels200ResponseLabelsInner.md)
 - [Zernio::ListInboxMentions200Response](docs/ListInboxMentions200Response.md)
 - [Zernio::ListInboxMentions200ResponseDataInner](docs/ListInboxMentions200ResponseDataInner.md)
 - [Zernio::ListInboxMentions200ResponseMeta](docs/ListInboxMentions200ResponseMeta.md)
 - [Zernio::ListInboxReviews200Response](docs/ListInboxReviews200Response.md)
 - [Zernio::ListInboxReviews200ResponseDataInner](docs/ListInboxReviews200ResponseDataInner.md)
 - [Zernio::ListInboxReviews200ResponseDataInnerPhotosInner](docs/ListInboxReviews200ResponseDataInnerPhotosInner.md)
 - [Zernio::ListInboxReviews200ResponseDataInnerRepliesInner](docs/ListInboxReviews200ResponseDataInnerRepliesInner.md)
 - [Zernio::ListInboxReviews200ResponseDataInnerRepliesInnerAuthor](docs/ListInboxReviews200ResponseDataInnerRepliesInnerAuthor.md)
 - [Zernio::ListInboxReviews200ResponseDataInnerReply](docs/ListInboxReviews200ResponseDataInnerReply.md)
 - [Zernio::ListInboxReviews200ResponseDataInnerReviewer](docs/ListInboxReviews200ResponseDataInnerReviewer.md)
 - [Zernio::ListInboxReviews200ResponseMeta](docs/ListInboxReviews200ResponseMeta.md)
 - [Zernio::ListInboxReviews200ResponseSummary](docs/ListInboxReviews200ResponseSummary.md)
 - [Zernio::ListInstagramCollaborationInvites200Response](docs/ListInstagramCollaborationInvites200Response.md)
 - [Zernio::ListInstagramLiveMedia200Response](docs/ListInstagramLiveMedia200Response.md)
 - [Zernio::ListInstagramMediaCollaborators200Response](docs/ListInstagramMediaCollaborators200Response.md)
 - [Zernio::ListInstagramPages200Response](docs/ListInstagramPages200Response.md)
 - [Zernio::ListInstagramPages200ResponsePagesInner](docs/ListInstagramPages200ResponsePagesInner.md)
 - [Zernio::ListInstagramPages200ResponsePagesInnerInstagramBusinessAccount](docs/ListInstagramPages200ResponsePagesInnerInstagramBusinessAccount.md)
 - [Zernio::ListInstagramStories200Response](docs/ListInstagramStories200Response.md)
 - [Zernio::ListInstagramStories200ResponseDataInner](docs/ListInstagramStories200ResponseDataInner.md)
 - [Zernio::ListInstagramStories200ResponseDataInnerMetrics](docs/ListInstagramStories200ResponseDataInnerMetrics.md)
 - [Zernio::ListInstagramTaggedMedia200Response](docs/ListInstagramTaggedMedia200Response.md)
 - [Zernio::ListLeadForms200Response](docs/ListLeadForms200Response.md)
 - [Zernio::ListLeads200Response](docs/ListLeads200Response.md)
 - [Zernio::ListLeads200ResponseMeta](docs/ListLeads200ResponseMeta.md)
 - [Zernio::ListLedgerEntries200Response](docs/ListLedgerEntries200Response.md)
 - [Zernio::ListLedgerEntries200ResponseEntriesInner](docs/ListLedgerEntries200ResponseEntriesInner.md)
 - [Zernio::ListLedgerEntries200ResponsePagination](docs/ListLedgerEntries200ResponsePagination.md)
 - [Zernio::ListLinkedInOrganizations200Response](docs/ListLinkedInOrganizations200Response.md)
 - [Zernio::ListLinkedInOrganizations200ResponseOrganizationsInner](docs/ListLinkedInOrganizations200ResponseOrganizationsInner.md)
 - [Zernio::ListLocalServicesLeadConversations200Response](docs/ListLocalServicesLeadConversations200Response.md)
 - [Zernio::ListLocalServicesLeadConversations200ResponseDataInner](docs/ListLocalServicesLeadConversations200ResponseDataInner.md)
 - [Zernio::ListLocalServicesLeadConversations200ResponseDataInnerMessage](docs/ListLocalServicesLeadConversations200ResponseDataInnerMessage.md)
 - [Zernio::ListLocalServicesLeadConversations200ResponseDataInnerPhoneCall](docs/ListLocalServicesLeadConversations200ResponseDataInnerPhoneCall.md)
 - [Zernio::ListLocalServicesLeads200Response](docs/ListLocalServicesLeads200Response.md)
 - [Zernio::ListLocalServicesLeads200ResponseDataInner](docs/ListLocalServicesLeads200ResponseDataInner.md)
 - [Zernio::ListLocalServicesLeads200ResponseDataInnerContact](docs/ListLocalServicesLeads200ResponseDataInnerContact.md)
 - [Zernio::ListLogs200Response](docs/ListLogs200Response.md)
 - [Zernio::ListLogs200ResponseLogsInner](docs/ListLogs200ResponseLogsInner.md)
 - [Zernio::ListLogs200ResponsePagination](docs/ListLogs200ResponsePagination.md)
 - [Zernio::ListManagedAdReviews200Response](docs/ListManagedAdReviews200Response.md)
 - [Zernio::ListManagedAdReviews200ResponseReviewsInner](docs/ListManagedAdReviews200ResponseReviewsInner.md)
 - [Zernio::ListManagedAdReviews200ResponseReviewsInnerAllOfNetworkIssuesInner](docs/ListManagedAdReviews200ResponseReviewsInnerAllOfNetworkIssuesInner.md)
 - [Zernio::ListManagedAdReviews200ResponseReviewsInnerAllOfPendingChange](docs/ListManagedAdReviews200ResponseReviewsInnerAllOfPendingChange.md)
 - [Zernio::ListMetaBusinessUsers200Response](docs/ListMetaBusinessUsers200Response.md)
 - [Zernio::ListMetaBusinesses200Response](docs/ListMetaBusinesses200Response.md)
 - [Zernio::ListMetaSavedAudiences200Response](docs/ListMetaSavedAudiences200Response.md)
 - [Zernio::ListMetaSavedAudiences200ResponsePaging](docs/ListMetaSavedAudiences200ResponsePaging.md)
 - [Zernio::ListOAuthApps200Response](docs/ListOAuthApps200Response.md)
 - [Zernio::ListOAuthApps200ResponsePagination](docs/ListOAuthApps200ResponsePagination.md)
 - [Zernio::ListOrgConnectionUsers200Response](docs/ListOrgConnectionUsers200Response.md)
 - [Zernio::ListOrgConnectionUsers200ResponseDataInner](docs/ListOrgConnectionUsers200ResponseDataInner.md)
 - [Zernio::ListOrgConnections200Response](docs/ListOrgConnections200Response.md)
 - [Zernio::ListPageUsers200Response](docs/ListPageUsers200Response.md)
 - [Zernio::ListPartnershipAdContent200Response](docs/ListPartnershipAdContent200Response.md)
 - [Zernio::ListPartnershipAdContent200ResponseMediaInner](docs/ListPartnershipAdContent200ResponseMediaInner.md)
 - [Zernio::ListPartnershipAdPermissions200Response](docs/ListPartnershipAdPermissions200Response.md)
 - [Zernio::ListPartnershipAdPermissions200ResponsePermissionsInner](docs/ListPartnershipAdPermissions200ResponsePermissionsInner.md)
 - [Zernio::ListPartnershipBoostAccess200Response](docs/ListPartnershipBoostAccess200Response.md)
 - [Zernio::ListPartnershipCreatorPosts200Response](docs/ListPartnershipCreatorPosts200Response.md)
 - [Zernio::ListPartnershipCreatorPosts200ResponsePostsInner](docs/ListPartnershipCreatorPosts200ResponsePostsInner.md)
 - [Zernio::ListPayees200Response](docs/ListPayees200Response.md)
 - [Zernio::ListPaymentMethods200Response](docs/ListPaymentMethods200Response.md)
 - [Zernio::ListPaymentMethods200ResponsePaymentMethodsInner](docs/ListPaymentMethods200ResponsePaymentMethodsInner.md)
 - [Zernio::ListPhoneNumberCountries200Response](docs/ListPhoneNumberCountries200Response.md)
 - [Zernio::ListPhoneNumberCountries200ResponseCountriesInner](docs/ListPhoneNumberCountries200ResponseCountriesInner.md)
 - [Zernio::ListPhoneNumberCountries200ResponseCountriesInnerTypesInner](docs/ListPhoneNumberCountries200ResponseCountriesInnerTypesInner.md)
 - [Zernio::ListPhoneNumberPortIns200Response](docs/ListPhoneNumberPortIns200Response.md)
 - [Zernio::ListPhoneNumberPortIns200ResponseOrdersInner](docs/ListPhoneNumberPortIns200ResponseOrdersInner.md)
 - [Zernio::ListPhoneNumberStockWatches200Response](docs/ListPhoneNumberStockWatches200Response.md)
 - [Zernio::ListPhoneNumbers200Response](docs/ListPhoneNumbers200Response.md)
 - [Zernio::ListPhoneNumbers200ResponseConnectedInner](docs/ListPhoneNumbers200ResponseConnectedInner.md)
 - [Zernio::ListPhoneNumbers200ResponseSandbox](docs/ListPhoneNumbers200ResponseSandbox.md)
 - [Zernio::ListPhoneNumbers200ResponseSandboxTemplate](docs/ListPhoneNumbers200ResponseSandboxTemplate.md)
 - [Zernio::ListPinterestBoardsForSelection200Response](docs/ListPinterestBoardsForSelection200Response.md)
 - [Zernio::ListPinterestBoardsForSelection200ResponseBoardsInner](docs/ListPinterestBoardsForSelection200ResponseBoardsInner.md)
 - [Zernio::ListPostAuthenticity200Response](docs/ListPostAuthenticity200Response.md)
 - [Zernio::ListProducts200Response](docs/ListProducts200Response.md)
 - [Zernio::ListQueueSlots200Response](docs/ListQueueSlots200Response.md)
 - [Zernio::ListQueueSlots200ResponseOneOf](docs/ListQueueSlots200ResponseOneOf.md)
 - [Zernio::ListRcsAgents200Response](docs/ListRcsAgents200Response.md)
 - [Zernio::ListRcsBrands200Response](docs/ListRcsBrands200Response.md)
 - [Zernio::ListRcsTestDevices200Response](docs/ListRcsTestDevices200Response.md)
 - [Zernio::ListScheduledEmails200Response](docs/ListScheduledEmails200Response.md)
 - [Zernio::ListSequenceEnrollments200Response](docs/ListSequenceEnrollments200Response.md)
 - [Zernio::ListSequenceEnrollments200ResponseEnrollmentsInner](docs/ListSequenceEnrollments200ResponseEnrollmentsInner.md)
 - [Zernio::ListSequences200Response](docs/ListSequences200Response.md)
 - [Zernio::ListSequences200ResponseSequencesInner](docs/ListSequences200ResponseSequencesInner.md)
 - [Zernio::ListSharedBudgets200Response](docs/ListSharedBudgets200Response.md)
 - [Zernio::ListSharedBudgets200ResponseBudgetsInner](docs/ListSharedBudgets200ResponseBudgetsInner.md)
 - [Zernio::ListSipTrunks200Response](docs/ListSipTrunks200Response.md)
 - [Zernio::ListSipTrunks200ResponseTrunksInner](docs/ListSipTrunks200ResponseTrunksInner.md)
 - [Zernio::ListSipTrunks200ResponseTrunksInnerTermination](docs/ListSipTrunks200ResponseTrunksInnerTermination.md)
 - [Zernio::ListSlackChannels200Response](docs/ListSlackChannels200Response.md)
 - [Zernio::ListSlackMembers200Response](docs/ListSlackMembers200Response.md)
 - [Zernio::ListSlackMembers200ResponseMembersInner](docs/ListSlackMembers200ResponseMembersInner.md)
 - [Zernio::ListSmsOptOuts200Response](docs/ListSmsOptOuts200Response.md)
 - [Zernio::ListSmsOptOuts200ResponseOptOutsInner](docs/ListSmsOptOuts200ResponseOptOutsInner.md)
 - [Zernio::ListSmsRegistrations200Response](docs/ListSmsRegistrations200Response.md)
 - [Zernio::ListSmsRegistrations200ResponseRegistrationsInner](docs/ListSmsRegistrations200ResponseRegistrationsInner.md)
 - [Zernio::ListSmsRegistrations200ResponseRegistrationsInnerThroughput](docs/ListSmsRegistrations200ResponseRegistrationsInnerThroughput.md)
 - [Zernio::ListSmsSenderIds200Response](docs/ListSmsSenderIds200Response.md)
 - [Zernio::ListSmsSenderIds200ResponseBudget](docs/ListSmsSenderIds200ResponseBudget.md)
 - [Zernio::ListSmsSenderIds200ResponseBudgetPendingRequest](docs/ListSmsSenderIds200ResponseBudgetPendingRequest.md)
 - [Zernio::ListSmsSenderIds200ResponseSenderIdsInner](docs/ListSmsSenderIds200ResponseSenderIdsInner.md)
 - [Zernio::ListSnapchatProfiles200Response](docs/ListSnapchatProfiles200Response.md)
 - [Zernio::ListSnapchatProfiles200ResponsePublicProfilesInner](docs/ListSnapchatProfiles200ResponsePublicProfilesInner.md)
 - [Zernio::ListSupportAnswers200Response](docs/ListSupportAnswers200Response.md)
 - [Zernio::ListTagManagerContainers200Response](docs/ListTagManagerContainers200Response.md)
 - [Zernio::ListTagManagerContainers200ResponseContainersInner](docs/ListTagManagerContainers200ResponseContainersInner.md)
 - [Zernio::ListTikTokAdPixels200Response](docs/ListTikTokAdPixels200Response.md)
 - [Zernio::ListTikTokAdPixels200ResponsePixelsInner](docs/ListTikTokAdPixels200ResponsePixelsInner.md)
 - [Zernio::ListTikTokAdPixels200ResponsePixelsInnerEventDetailsInner](docs/ListTikTokAdPixels200ResponsePixelsInnerEventDetailsInner.md)
 - [Zernio::ListTikTokCommercialMusic200Response](docs/ListTikTokCommercialMusic200Response.md)
 - [Zernio::ListTikTokCommercialMusic200ResponseTracksInner](docs/ListTikTokCommercialMusic200ResponseTracksInner.md)
 - [Zernio::ListTikTokCommercialMusic200ResponseTracksInnerClip](docs/ListTikTokCommercialMusic200ResponseTracksInnerClip.md)
 - [Zernio::ListTikTokSmartPlusReviews200Response](docs/ListTikTokSmartPlusReviews200Response.md)
 - [Zernio::ListTikTokSmartPlusReviews200ResponseCounts](docs/ListTikTokSmartPlusReviews200ResponseCounts.md)
 - [Zernio::ListTikTokSmartPlusReviews200ResponseFailedSmartPlusAdsInner](docs/ListTikTokSmartPlusReviews200ResponseFailedSmartPlusAdsInner.md)
 - [Zernio::ListTikTokSmartPlusReviews200ResponseFailedSmartPlusAdsInnerError](docs/ListTikTokSmartPlusReviews200ResponseFailedSmartPlusAdsInnerError.md)
 - [Zernio::ListTikTokSmartPlusReviews200ResponseItemsInner](docs/ListTikTokSmartPlusReviews200ResponseItemsInner.md)
 - [Zernio::ListTikTokSmartPlusReviews200ResponseListing](docs/ListTikTokSmartPlusReviews200ResponseListing.md)
 - [Zernio::ListTikTokSmartPlusReviews200ResponseListingError](docs/ListTikTokSmartPlusReviews200ResponseListingError.md)
 - [Zernio::ListTikTokSmartPlusReviews200ResponseReviewError](docs/ListTikTokSmartPlusReviews200ResponseReviewError.md)
 - [Zernio::ListTopups200Response](docs/ListTopups200Response.md)
 - [Zernio::ListTrackingLinks200Response](docs/ListTrackingLinks200Response.md)
 - [Zernio::ListTrackingSiteAdAccounts200Response](docs/ListTrackingSiteAdAccounts200Response.md)
 - [Zernio::ListTrackingSiteAdAccounts200ResponseAdAccountsInner](docs/ListTrackingSiteAdAccounts200ResponseAdAccountsInner.md)
 - [Zernio::ListTrackingSiteAdAccounts200ResponseAdAccountsInnerDestinationsInner](docs/ListTrackingSiteAdAccounts200ResponseAdAccountsInnerDestinationsInner.md)
 - [Zernio::ListTrackingSiteAdAccounts200ResponseAdAccountsInnerRulesInner](docs/ListTrackingSiteAdAccounts200ResponseAdAccountsInnerRulesInner.md)
 - [Zernio::ListTrackingSiteAdClicks200Response](docs/ListTrackingSiteAdClicks200Response.md)
 - [Zernio::ListTrackingSiteAdClicks200ResponseAdClicksInner](docs/ListTrackingSiteAdClicks200ResponseAdClicksInner.md)
 - [Zernio::ListTrackingSiteRecentHits200Response](docs/ListTrackingSiteRecentHits200Response.md)
 - [Zernio::ListTrackingSiteRecentHits200ResponseHitsInner](docs/ListTrackingSiteRecentHits200ResponseHitsInner.md)
 - [Zernio::ListTrackingSiteSeenEvents200Response](docs/ListTrackingSiteSeenEvents200Response.md)
 - [Zernio::ListTrackingSiteSeenEvents200ResponseEventsInner](docs/ListTrackingSiteSeenEvents200ResponseEventsInner.md)
 - [Zernio::ListTrackingSites200Response](docs/ListTrackingSites200Response.md)
 - [Zernio::ListTrackingSites200ResponsePagination](docs/ListTrackingSites200ResponsePagination.md)
 - [Zernio::ListTrackingTagEvents200Response](docs/ListTrackingTagEvents200Response.md)
 - [Zernio::ListTrackingTagPartners200Response](docs/ListTrackingTagPartners200Response.md)
 - [Zernio::ListTrackingTagSharedAccounts200Response](docs/ListTrackingTagSharedAccounts200Response.md)
 - [Zernio::ListTrackingTagUsers200Response](docs/ListTrackingTagUsers200Response.md)
 - [Zernio::ListTrackingTags200Response](docs/ListTrackingTags200Response.md)
 - [Zernio::ListTrackingWindows200Response](docs/ListTrackingWindows200Response.md)
 - [Zernio::ListTransfers200Response](docs/ListTransfers200Response.md)
 - [Zernio::ListUsers200Response](docs/ListUsers200Response.md)
 - [Zernio::ListUsers200ResponseUsersInner](docs/ListUsers200ResponseUsersInner.md)
 - [Zernio::ListValueRuleSets200Response](docs/ListValueRuleSets200Response.md)
 - [Zernio::ListValueRuleSets200ResponsePaging](docs/ListValueRuleSets200ResponsePaging.md)
 - [Zernio::ListVoiceCalls200Response](docs/ListVoiceCalls200Response.md)
 - [Zernio::ListWhatsAppAccountEvents200Response](docs/ListWhatsAppAccountEvents200Response.md)
 - [Zernio::ListWhatsAppAccountEvents200ResponseEventsInner](docs/ListWhatsAppAccountEvents200ResponseEventsInner.md)
 - [Zernio::ListWhatsAppCalls200Response](docs/ListWhatsAppCalls200Response.md)
 - [Zernio::ListWhatsAppCalls200ResponseCallsInner](docs/ListWhatsAppCalls200ResponseCallsInner.md)
 - [Zernio::ListWhatsAppCalls200ResponseCallsInnerBilling](docs/ListWhatsAppCalls200ResponseCallsInnerBilling.md)
 - [Zernio::ListWhatsAppCatalogs200Response](docs/ListWhatsAppCatalogs200Response.md)
 - [Zernio::ListWhatsAppConversions200Response](docs/ListWhatsAppConversions200Response.md)
 - [Zernio::ListWhatsAppConversions200ResponseEventsInner](docs/ListWhatsAppConversions200ResponseEventsInner.md)
 - [Zernio::ListWhatsAppFlowResponses200Response](docs/ListWhatsAppFlowResponses200Response.md)
 - [Zernio::ListWhatsAppFlowResponses200ResponseResponsesInner](docs/ListWhatsAppFlowResponses200ResponseResponsesInner.md)
 - [Zernio::ListWhatsAppFlowVersions200Response](docs/ListWhatsAppFlowVersions200Response.md)
 - [Zernio::ListWhatsAppFlowVersions200ResponseVersionsInner](docs/ListWhatsAppFlowVersions200ResponseVersionsInner.md)
 - [Zernio::ListWhatsAppFlows200Response](docs/ListWhatsAppFlows200Response.md)
 - [Zernio::ListWhatsAppFlows200ResponseFlowsInner](docs/ListWhatsAppFlows200ResponseFlowsInner.md)
 - [Zernio::ListWhatsAppGroupChats200Response](docs/ListWhatsAppGroupChats200Response.md)
 - [Zernio::ListWhatsAppGroupChats200ResponseGroupsInner](docs/ListWhatsAppGroupChats200ResponseGroupsInner.md)
 - [Zernio::ListWhatsAppGroupChats200ResponsePaging](docs/ListWhatsAppGroupChats200ResponsePaging.md)
 - [Zernio::ListWhatsAppGroupChats200ResponsePagingCursors](docs/ListWhatsAppGroupChats200ResponsePagingCursors.md)
 - [Zernio::ListWhatsAppGroupJoinRequests200Response](docs/ListWhatsAppGroupJoinRequests200Response.md)
 - [Zernio::ListWhatsAppGroupJoinRequests200ResponseJoinRequestsInner](docs/ListWhatsAppGroupJoinRequests200ResponseJoinRequestsInner.md)
 - [Zernio::ListWhatsAppNumberCountries200Response](docs/ListWhatsAppNumberCountries200Response.md)
 - [Zernio::ListWhatsAppNumberCountries200ResponseCountriesInner](docs/ListWhatsAppNumberCountries200ResponseCountriesInner.md)
 - [Zernio::ListWhatsAppPhoneNumbers200Response](docs/ListWhatsAppPhoneNumbers200Response.md)
 - [Zernio::ListWhatsAppPhoneNumbers200ResponsePhoneNumbersInner](docs/ListWhatsAppPhoneNumbers200ResponsePhoneNumbersInner.md)
 - [Zernio::ListWhatsAppSandboxSessions200Response](docs/ListWhatsAppSandboxSessions200Response.md)
 - [Zernio::ListWorkflowExecutionEvents200Response](docs/ListWorkflowExecutionEvents200Response.md)
 - [Zernio::ListWorkflowExecutionEvents200ResponseExecution](docs/ListWorkflowExecutionEvents200ResponseExecution.md)
 - [Zernio::ListWorkflowExecutions200Response](docs/ListWorkflowExecutions200Response.md)
 - [Zernio::ListWorkflowExecutions200ResponseExecutionsInner](docs/ListWorkflowExecutions200ResponseExecutionsInner.md)
 - [Zernio::ListWorkflowExecutions200ResponseExecutionsInnerWaitingFor](docs/ListWorkflowExecutions200ResponseExecutionsInnerWaitingFor.md)
 - [Zernio::ListWorkflowExecutions200ResponsePagination](docs/ListWorkflowExecutions200ResponsePagination.md)
 - [Zernio::ListWorkflowVersions200Response](docs/ListWorkflowVersions200Response.md)
 - [Zernio::ListWorkflowVersions200ResponseVersionsInner](docs/ListWorkflowVersions200ResponseVersionsInner.md)
 - [Zernio::ListWorkflows200Response](docs/ListWorkflows200Response.md)
 - [Zernio::ListWorkflows200ResponseWorkflowsInner](docs/ListWorkflows200ResponseWorkflowsInner.md)
 - [Zernio::ListWorkspaces200Response](docs/ListWorkspaces200Response.md)
 - [Zernio::ListWorkspaces200ResponsePagination](docs/ListWorkspaces200ResponsePagination.md)
 - [Zernio::ListedAccount](docs/ListedAccount.md)
 - [Zernio::LogHistogramBucket](docs/LogHistogramBucket.md)
 - [Zernio::LookupSmsNumber200Response](docs/LookupSmsNumber200Response.md)
 - [Zernio::ManagedAdAccount](docs/ManagedAdAccount.md)
 - [Zernio::ManagedAdAccountState](docs/ManagedAdAccountState.md)
 - [Zernio::ManagedAdAccountStatus](docs/ManagedAdAccountStatus.md)
 - [Zernio::ManagedAdReview](docs/ManagedAdReview.md)
 - [Zernio::ManagedAdReviewState](docs/ManagedAdReviewState.md)
 - [Zernio::ManagedAdsEnrollment](docs/ManagedAdsEnrollment.md)
 - [Zernio::ManagedAdsEnrollmentDnsProof](docs/ManagedAdsEnrollmentDnsProof.md)
 - [Zernio::ManagedAdsEnrollmentInfoRequest](docs/ManagedAdsEnrollmentInfoRequest.md)
 - [Zernio::ManagedConversions](docs/ManagedConversions.md)
 - [Zernio::ManagedConversionsDestinationsInner](docs/ManagedConversionsDestinationsInner.md)
 - [Zernio::ManagedConversionsMissedEventsInner](docs/ManagedConversionsMissedEventsInner.md)
 - [Zernio::ManagedMerchantCenter](docs/ManagedMerchantCenter.md)
 - [Zernio::ManagedMerchantCenterOneClick](docs/ManagedMerchantCenterOneClick.md)
 - [Zernio::ManagedMerchantCenterVerification](docs/ManagedMerchantCenterVerification.md)
 - [Zernio::ManagedPageConnection](docs/ManagedPageConnection.md)
 - [Zernio::ManagedPageConnectionNextAction](docs/ManagedPageConnectionNextAction.md)
 - [Zernio::MarkConversationRead200Response](docs/MarkConversationRead200Response.md)
 - [Zernio::MatchType](docs/MatchType.md)
 - [Zernio::MediaContentType](docs/MediaContentType.md)
 - [Zernio::MediaItem](docs/MediaItem.md)
 - [Zernio::MediaSubtitle](docs/MediaSubtitle.md)
 - [Zernio::MediaUploadResponse](docs/MediaUploadResponse.md)
 - [Zernio::MessagingCarouselCard](docs/MessagingCarouselCard.md)
 - [Zernio::MessagingCarouselCardVideo](docs/MessagingCarouselCardVideo.md)
 - [Zernio::MessengerGreeting](docs/MessengerGreeting.md)
 - [Zernio::MessengerIceBreakerLocale](docs/MessengerIceBreakerLocale.md)
 - [Zernio::MessengerIceBreakerLocaleCallToActionsInner](docs/MessengerIceBreakerLocaleCallToActionsInner.md)
 - [Zernio::MetaAdScheduleInner](docs/MetaAdScheduleInner.md)
 - [Zernio::MetaAdsPlatformData](docs/MetaAdsPlatformData.md)
 - [Zernio::MetaAdsPlatformQueryBody](docs/MetaAdsPlatformQueryBody.md)
 - [Zernio::MetaAdsPlatformQueryBodyFilteringInner](docs/MetaAdsPlatformQueryBodyFilteringInner.md)
 - [Zernio::MetaAdsPlatformQueryBodyTimeIncrement](docs/MetaAdsPlatformQueryBodyTimeIncrement.md)
 - [Zernio::MetaAssignedUser](docs/MetaAssignedUser.md)
 - [Zernio::MetaBusinessUser](docs/MetaBusinessUser.md)
 - [Zernio::MetaCatalogProduct](docs/MetaCatalogProduct.md)
 - [Zernio::MetaCatalogProductInput](docs/MetaCatalogProductInput.md)
 - [Zernio::MetaCustomerLifecycle](docs/MetaCustomerLifecycle.md)
 - [Zernio::MetaDatasetAudit](docs/MetaDatasetAudit.md)
 - [Zernio::MetaDatasetAuditDataset](docs/MetaDatasetAuditDataset.md)
 - [Zernio::MetaDatasetAuditDatasetsInner](docs/MetaDatasetAuditDatasetsInner.md)
 - [Zernio::MetaDatasetAuditEventsInner](docs/MetaDatasetAuditEventsInner.md)
 - [Zernio::MetaDatasetAuditEventsInnerDailyInner](docs/MetaDatasetAuditEventsInnerDailyInner.md)
 - [Zernio::MetaDatasetAuditEventsInnerDedupInner](docs/MetaDatasetAuditEventsInnerDedupInner.md)
 - [Zernio::MetaDatasetAuditEventsInnerDiagnosticsInner](docs/MetaDatasetAuditEventsInnerDiagnosticsInner.md)
 - [Zernio::MetaDatasetAuditEventsInnerMatchKeysInner](docs/MetaDatasetAuditEventsInnerMatchKeysInner.md)
 - [Zernio::MetaDatasetAuditFindingsInner](docs/MetaDatasetAuditFindingsInner.md)
 - [Zernio::MetaDatasetAuditFindingsInnerFix](docs/MetaDatasetAuditFindingsInnerFix.md)
 - [Zernio::MetaDatasetAuditUnavailableInner](docs/MetaDatasetAuditUnavailableInner.md)
 - [Zernio::MetaDatasetAuditWindow](docs/MetaDatasetAuditWindow.md)
 - [Zernio::MetaFeedUpload](docs/MetaFeedUpload.md)
 - [Zernio::MetaInstagramIdentityRef](docs/MetaInstagramIdentityRef.md)
 - [Zernio::MetaLeadForm](docs/MetaLeadForm.md)
 - [Zernio::MetaLeadFormContextCard](docs/MetaLeadFormContextCard.md)
 - [Zernio::MetaLeadFormLegalContent](docs/MetaLeadFormLegalContent.md)
 - [Zernio::MetaLeadFormLegalContentPrivacyPolicy](docs/MetaLeadFormLegalContentPrivacyPolicy.md)
 - [Zernio::MetaLeadFormPlatformData](docs/MetaLeadFormPlatformData.md)
 - [Zernio::MetaLeadFormPlatformDataContextCard](docs/MetaLeadFormPlatformDataContextCard.md)
 - [Zernio::MetaLeadFormPlatformDataCustomDisclaimer](docs/MetaLeadFormPlatformDataCustomDisclaimer.md)
 - [Zernio::MetaLeadFormPlatformDataCustomDisclaimerCheckboxesInner](docs/MetaLeadFormPlatformDataCustomDisclaimerCheckboxesInner.md)
 - [Zernio::MetaLeadFormPrivacyPolicy](docs/MetaLeadFormPrivacyPolicy.md)
 - [Zernio::MetaLeadFormQuestionsInner](docs/MetaLeadFormQuestionsInner.md)
 - [Zernio::MetaLeadFormThankYouPage](docs/MetaLeadFormThankYouPage.md)
 - [Zernio::MetaMessageExtensionsInner](docs/MetaMessageExtensionsInner.md)
 - [Zernio::MetaPageOwnership](docs/MetaPageOwnership.md)
 - [Zernio::MetaPageOwnershipBusiness](docs/MetaPageOwnershipBusiness.md)
 - [Zernio::MetaPageOwnershipInstagramBusinessAccount](docs/MetaPageOwnershipInstagramBusinessAccount.md)
 - [Zernio::MetaPagePartner](docs/MetaPagePartner.md)
 - [Zernio::MetaPlacementAssets](docs/MetaPlacementAssets.md)
 - [Zernio::MetaPlacementAssetsRulesInner](docs/MetaPlacementAssetsRulesInner.md)
 - [Zernio::MetaPlacementAssetsRulesInnerPlacements](docs/MetaPlacementAssetsRulesInnerPlacements.md)
 - [Zernio::MetaProductCatalog](docs/MetaProductCatalog.md)
 - [Zernio::MetaProductFeed](docs/MetaProductFeed.md)
 - [Zernio::MetaProductFeedSchedule](docs/MetaProductFeedSchedule.md)
 - [Zernio::MetaProductSet](docs/MetaProductSet.md)
 - [Zernio::MetaRecoveredWritesInner](docs/MetaRecoveredWritesInner.md)
 - [Zernio::MetaSavedAudience](docs/MetaSavedAudience.md)
 - [Zernio::MetricDefinition](docs/MetricDefinition.md)
 - [Zernio::MetricEntity](docs/MetricEntity.md)
 - [Zernio::MetricEntityAttributionsInner](docs/MetricEntityAttributionsInner.md)
 - [Zernio::MetricEntityGroupByInner](docs/MetricEntityGroupByInner.md)
 - [Zernio::MetricEntityIncludesInner](docs/MetricEntityIncludesInner.md)
 - [Zernio::MetricsCatalogResponse](docs/MetricsCatalogResponse.md)
 - [Zernio::MetricsFreshness](docs/MetricsFreshness.md)
 - [Zernio::MetricsPagination](docs/MetricsPagination.md)
 - [Zernio::Money](docs/Money.md)
 - [Zernio::MoneyAmount](docs/MoneyAmount.md)
 - [Zernio::MoveAccountToProfile200Response](docs/MoveAccountToProfile200Response.md)
 - [Zernio::MoveAccountToProfileRequest](docs/MoveAccountToProfileRequest.md)
 - [Zernio::MoveCampaignParticipant200Response](docs/MoveCampaignParticipant200Response.md)
 - [Zernio::MoveCampaignParticipant200ResponseSubmissions](docs/MoveCampaignParticipant200ResponseSubmissions.md)
 - [Zernio::MoveCampaignParticipantRequest](docs/MoveCampaignParticipantRequest.md)
 - [Zernio::MoveWhatsAppNumberToProfile200Response](docs/MoveWhatsAppNumberToProfile200Response.md)
 - [Zernio::MoveWhatsAppNumberToProfileRequest](docs/MoveWhatsAppNumberToProfileRequest.md)
 - [Zernio::NameOrGoal](docs/NameOrGoal.md)
 - [Zernio::NotSupported](docs/NotSupported.md)
 - [Zernio::OAuthApp](docs/OAuthApp.md)
 - [Zernio::OAuthAppSetup](docs/OAuthAppSetup.md)
 - [Zernio::OAuthAppSetupScopeAreasInner](docs/OAuthAppSetupScopeAreasInner.md)
 - [Zernio::OAuthAppSlackEvents](docs/OAuthAppSlackEvents.md)
 - [Zernio::OAuthAppWebhook](docs/OAuthAppWebhook.md)
 - [Zernio::OAuthAppWebhookObject](docs/OAuthAppWebhookObject.md)
 - [Zernio::OAuthClientRegistration](docs/OAuthClientRegistration.md)
 - [Zernio::OAuthError](docs/OAuthError.md)
 - [Zernio::OAuthTokenResponse](docs/OAuthTokenResponse.md)
 - [Zernio::OnBrandedCallingIdentityActionRequiredRequest](docs/OnBrandedCallingIdentityActionRequiredRequest.md)
 - [Zernio::OnBrandedCallingIdentityActionRequiredRequestIdentity](docs/OnBrandedCallingIdentityActionRequiredRequestIdentity.md)
 - [Zernio::OnBrandedCallingIdentityStatusUpdatedRequest](docs/OnBrandedCallingIdentityStatusUpdatedRequest.md)
 - [Zernio::OnBrandedCallingIdentityStatusUpdatedRequestIdentity](docs/OnBrandedCallingIdentityStatusUpdatedRequestIdentity.md)
 - [Zernio::OnBrandedCallingNumberStatusUpdatedRequest](docs/OnBrandedCallingNumberStatusUpdatedRequest.md)
 - [Zernio::OnBrandedCallingNumberStatusUpdatedRequestIdentity](docs/OnBrandedCallingNumberStatusUpdatedRequestIdentity.md)
 - [Zernio::OnBrandedCallingNumberStatusUpdatedRequestNumber](docs/OnBrandedCallingNumberStatusUpdatedRequestNumber.md)
 - [Zernio::OnRcsAgentStatusUpdatedRequest](docs/OnRcsAgentStatusUpdatedRequest.md)
 - [Zernio::OnRcsAgentStatusUpdatedRequestAgent](docs/OnRcsAgentStatusUpdatedRequestAgent.md)
 - [Zernio::OnSmsRegistrationActionRequiredRequest](docs/OnSmsRegistrationActionRequiredRequest.md)
 - [Zernio::OnSmsRegistrationActionRequiredRequestRegistration](docs/OnSmsRegistrationActionRequiredRequestRegistration.md)
 - [Zernio::OnSmsRegistrationStatusUpdatedRequest](docs/OnSmsRegistrationStatusUpdatedRequest.md)
 - [Zernio::OnSmsRegistrationStatusUpdatedRequestRegistration](docs/OnSmsRegistrationStatusUpdatedRequestRegistration.md)
 - [Zernio::OnVerificationApprovedRequest](docs/OnVerificationApprovedRequest.md)
 - [Zernio::OnVerificationApprovedRequestVerification](docs/OnVerificationApprovedRequestVerification.md)
 - [Zernio::OnVerificationFailedRequest](docs/OnVerificationFailedRequest.md)
 - [Zernio::OnVerificationFailedRequestVerification](docs/OnVerificationFailedRequestVerification.md)
 - [Zernio::OnWhatsAppAutomaticEventRequest](docs/OnWhatsAppAutomaticEventRequest.md)
 - [Zernio::OnWhatsAppAutomaticEventRequestCustomData](docs/OnWhatsAppAutomaticEventRequestCustomData.md)
 - [Zernio::OnWhatsAppNumberActionRequiredRequest](docs/OnWhatsAppNumberActionRequiredRequest.md)
 - [Zernio::OnWhatsAppNumberActionRequiredRequestRequirementsInner](docs/OnWhatsAppNumberActionRequiredRequestRequirementsInner.md)
 - [Zernio::OnWhatsAppNumberActivatedRequest](docs/OnWhatsAppNumberActivatedRequest.md)
 - [Zernio::OnWhatsAppNumberActivatedRequestNumber](docs/OnWhatsAppNumberActivatedRequestNumber.md)
 - [Zernio::OnWhatsAppNumberDeclinedRequest](docs/OnWhatsAppNumberDeclinedRequest.md)
 - [Zernio::OnWhatsAppNumberDeclinedRequestNumber](docs/OnWhatsAppNumberDeclinedRequestNumber.md)
 - [Zernio::OnWhatsAppNumberKycSubmittedRequest](docs/OnWhatsAppNumberKycSubmittedRequest.md)
 - [Zernio::OnWhatsAppNumberReactivatedRequest](docs/OnWhatsAppNumberReactivatedRequest.md)
 - [Zernio::OnWhatsAppNumberReleasedRequest](docs/OnWhatsAppNumberReleasedRequest.md)
 - [Zernio::OnWhatsAppNumberSuspendedRequest](docs/OnWhatsAppNumberSuspendedRequest.md)
 - [Zernio::OnWhatsAppNumberVerificationRequiredRequest](docs/OnWhatsAppNumberVerificationRequiredRequest.md)
 - [Zernio::OnboardBusinessAgent201Response](docs/OnboardBusinessAgent201Response.md)
 - [Zernio::OneInstall](docs/OneInstall.md)
 - [Zernio::OpenHoursInner](docs/OpenHoursInner.md)
 - [Zernio::OpenTrackingWindowRequest](docs/OpenTrackingWindowRequest.md)
 - [Zernio::OpenedManagedAdAccount](docs/OpenedManagedAdAccount.md)
 - [Zernio::OpenedManagedAdAccountAccount](docs/OpenedManagedAdAccountAccount.md)
 - [Zernio::OpenedManagedAdAccountConversions](docs/OpenedManagedAdAccountConversions.md)
 - [Zernio::OpenedManagedAdAccountConversionsDestinationsInner](docs/OpenedManagedAdAccountConversionsDestinationsInner.md)
 - [Zernio::OpenedManagedAdAccountConversionsMissedEventsInner](docs/OpenedManagedAdAccountConversionsMissedEventsInner.md)
 - [Zernio::OpenedManagedAdAccountEnrollment](docs/OpenedManagedAdAccountEnrollment.md)
 - [Zernio::OrderImessageSender202Response](docs/OrderImessageSender202Response.md)
 - [Zernio::OrderImessageSenderRequest](docs/OrderImessageSenderRequest.md)
 - [Zernio::OrderImessageSenderRequestContact](docs/OrderImessageSenderRequestContact.md)
 - [Zernio::OrgConnection](docs/OrgConnection.md)
 - [Zernio::OrgConnectionSetup](docs/OrgConnectionSetup.md)
 - [Zernio::OrgConnectionSetupDnsRecord](docs/OrgConnectionSetupDnsRecord.md)
 - [Zernio::Original](docs/Original.md)
 - [Zernio::OwnedPhoneNumber](docs/OwnedPhoneNumber.md)
 - [Zernio::OwnedPhoneNumberFeatures](docs/OwnedPhoneNumberFeatures.md)
 - [Zernio::OwnedPhoneNumberProfileId](docs/OwnedPhoneNumberProfileId.md)
 - [Zernio::OwnedPhoneNumberProfileIdOneOf](docs/OwnedPhoneNumberProfileIdOneOf.md)
 - [Zernio::OwnedPhoneNumberSmsInboundWhileOff](docs/OwnedPhoneNumberSmsInboundWhileOff.md)
 - [Zernio::Pagination](docs/Pagination.md)
 - [Zernio::PauseWorkflow200Response](docs/PauseWorkflow200Response.md)
 - [Zernio::PayoutBatch](docs/PayoutBatch.md)
 - [Zernio::PayoutBatchItem](docs/PayoutBatchItem.md)
 - [Zernio::PayoutBatchItemCreator](docs/PayoutBatchItemCreator.md)
 - [Zernio::Pending](docs/Pending.md)
 - [Zernio::PerPost](docs/PerPost.md)
 - [Zernio::Percent](docs/Percent.md)
 - [Zernio::PhoneNumberStockWatch](docs/PhoneNumberStockWatch.md)
 - [Zernio::PinDiscordMessage200Response](docs/PinDiscordMessage200Response.md)
 - [Zernio::PinInboxComment200Response](docs/PinInboxComment200Response.md)
 - [Zernio::PinInboxCommentRequest](docs/PinInboxCommentRequest.md)
 - [Zernio::PinPostRequest](docs/PinPostRequest.md)
 - [Zernio::PinPostResponse](docs/PinPostResponse.md)
 - [Zernio::PinterestPlatformData](docs/PinterestPlatformData.md)
 - [Zernio::PlatformAnalytics](docs/PlatformAnalytics.md)
 - [Zernio::PlatformQueryPage](docs/PlatformQueryPage.md)
 - [Zernio::PlatformQueryPageMeta](docs/PlatformQueryPageMeta.md)
 - [Zernio::PlatformQueryPagePagination](docs/PlatformQueryPagePagination.md)
 - [Zernio::PlatformTarget](docs/PlatformTarget.md)
 - [Zernio::PlatformTargetAccountId](docs/PlatformTargetAccountId.md)
 - [Zernio::Pool](docs/Pool.md)
 - [Zernio::PortfolioBidStrategy](docs/PortfolioBidStrategy.md)
 - [Zernio::Post](docs/Post.md)
 - [Zernio::PostAnalytics](docs/PostAnalytics.md)
 - [Zernio::PostAuthenticity](docs/PostAuthenticity.md)
 - [Zernio::PostAuthenticityReasonsInner](docs/PostAuthenticityReasonsInner.md)
 - [Zernio::PostCreateResponse](docs/PostCreateResponse.md)
 - [Zernio::PostDeleteResponse](docs/PostDeleteResponse.md)
 - [Zernio::PostGetResponse](docs/PostGetResponse.md)
 - [Zernio::PostMetricAge](docs/PostMetricAge.md)
 - [Zernio::PostMetricAuthenticity](docs/PostMetricAuthenticity.md)
 - [Zernio::PostMetricAuthenticityReasonsInner](docs/PostMetricAuthenticityReasonsInner.md)
 - [Zernio::PostMetricChange](docs/PostMetricChange.md)
 - [Zernio::PostMetricContent](docs/PostMetricContent.md)
 - [Zernio::PostMetricFormat](docs/PostMetricFormat.md)
 - [Zernio::PostMetricGroup](docs/PostMetricGroup.md)
 - [Zernio::PostMetricMediaItem](docs/PostMetricMediaItem.md)
 - [Zernio::PostMetricRow](docs/PostMetricRow.md)
 - [Zernio::PostMetricRowBreakdownsValue](docs/PostMetricRowBreakdownsValue.md)
 - [Zernio::PostMetricRowSyncError](docs/PostMetricRowSyncError.md)
 - [Zernio::PostMetricSample](docs/PostMetricSample.md)
 - [Zernio::PostMetricSlot](docs/PostMetricSlot.md)
 - [Zernio::PostMetricsResponse](docs/PostMetricsResponse.md)
 - [Zernio::PostMetricsResponseDataInner](docs/PostMetricsResponseDataInner.md)
 - [Zernio::PostMetricsResponseMeta](docs/PostMetricsResponseMeta.md)
 - [Zernio::PostMetricsResponseMetaAllOfMetricsSample](docs/PostMetricsResponseMetaAllOfMetricsSample.md)
 - [Zernio::PostPlatformError](docs/PostPlatformError.md)
 - [Zernio::PostPublishIncompleteResponse](docs/PostPublishIncompleteResponse.md)
 - [Zernio::PostPublishIncompleteResponsePlatformResultsInner](docs/PostPublishIncompleteResponsePlatformResultsInner.md)
 - [Zernio::PostRetryPlatformResult](docs/PostRetryPlatformResult.md)
 - [Zernio::PostRetryRequest](docs/PostRetryRequest.md)
 - [Zernio::PostRetryRequestPlatformsInner](docs/PostRetryRequestPlatformsInner.md)
 - [Zernio::PostRetryResponse](docs/PostRetryResponse.md)
 - [Zernio::PostSample](docs/PostSample.md)
 - [Zernio::PostUpdateResponse](docs/PostUpdateResponse.md)
 - [Zernio::PostUserId](docs/PostUserId.md)
 - [Zernio::PostsListResponse](docs/PostsListResponse.md)
 - [Zernio::PostsListResponsePagination](docs/PostsListResponsePagination.md)
 - [Zernio::PrefillManagedAdsEnrollment200Response](docs/PrefillManagedAdsEnrollment200Response.md)
 - [Zernio::PrefillManagedAdsEnrollment200ResponsePrefill](docs/PrefillManagedAdsEnrollment200ResponsePrefill.md)
 - [Zernio::PrefillManagedAdsEnrollment200ResponsePrefillWebsite](docs/PrefillManagedAdsEnrollment200ResponsePrefillWebsite.md)
 - [Zernio::PrefillManagedAdsEnrollmentRequest](docs/PrefillManagedAdsEnrollmentRequest.md)
 - [Zernio::PreflightBrandedCallingIdentity200Response](docs/PreflightBrandedCallingIdentity200Response.md)
 - [Zernio::PreflightBrandedCallingIdentity200ResponseFindingsInner](docs/PreflightBrandedCallingIdentity200ResponseFindingsInner.md)
 - [Zernio::PreflightBrandedCallingIdentityRequest](docs/PreflightBrandedCallingIdentityRequest.md)
 - [Zernio::PreflightBrandedCallingIdentityRequestAuthorizer](docs/PreflightBrandedCallingIdentityRequestAuthorizer.md)
 - [Zernio::PreflightSmsRegistration200Response](docs/PreflightSmsRegistration200Response.md)
 - [Zernio::PreflightSmsRegistration200ResponseAdvisoriesInner](docs/PreflightSmsRegistration200ResponseAdvisoriesInner.md)
 - [Zernio::PreflightSmsRegistration200ResponseComposed](docs/PreflightSmsRegistration200ResponseComposed.md)
 - [Zernio::PreflightSmsRegistrationRequest](docs/PreflightSmsRegistrationRequest.md)
 - [Zernio::PrepareMedia200Response](docs/PrepareMedia200Response.md)
 - [Zernio::PrepareMediaRequest](docs/PrepareMediaRequest.md)
 - [Zernio::PresignCreatorDraftUpload200Response](docs/PresignCreatorDraftUpload200Response.md)
 - [Zernio::PresignCreatorDraftUploadRequest](docs/PresignCreatorDraftUploadRequest.md)
 - [Zernio::PreviewCampaignPayoutBatch200Response](docs/PreviewCampaignPayoutBatch200Response.md)
 - [Zernio::PreviewCampaignPayoutBatchRequest](docs/PreviewCampaignPayoutBatchRequest.md)
 - [Zernio::PreviewTopup200Response](docs/PreviewTopup200Response.md)
 - [Zernio::PreviewTopupRequest](docs/PreviewTopupRequest.md)
 - [Zernio::Product](docs/Product.md)
 - [Zernio::ProductImage](docs/ProductImage.md)
 - [Zernio::ProductOptionsInner](docs/ProductOptionsInner.md)
 - [Zernio::ProductSeo](docs/ProductSeo.md)
 - [Zernio::ProductVariant](docs/ProductVariant.md)
 - [Zernio::Profile](docs/Profile.md)
 - [Zernio::ProfileCallLimit](docs/ProfileCallLimit.md)
 - [Zernio::ProfileCallLimitsResponse](docs/ProfileCallLimitsResponse.md)
 - [Zernio::ProfileCallLimitsResponseProfile](docs/ProfileCallLimitsResponseProfile.md)
 - [Zernio::ProfileCallLimitsResponseTeam](docs/ProfileCallLimitsResponseTeam.md)
 - [Zernio::ProfileCreateResponse](docs/ProfileCreateResponse.md)
 - [Zernio::ProfileDeleteResponse](docs/ProfileDeleteResponse.md)
 - [Zernio::ProfileGetResponse](docs/ProfileGetResponse.md)
 - [Zernio::ProfileUpdateResponse](docs/ProfileUpdateResponse.md)
 - [Zernio::ProfilesListResponse](docs/ProfilesListResponse.md)
 - [Zernio::PurchasePhoneNumber200Response](docs/PurchasePhoneNumber200Response.md)
 - [Zernio::PurchasePhoneNumber200ResponseOneOf](docs/PurchasePhoneNumber200ResponseOneOf.md)
 - [Zernio::PurchasePhoneNumber200ResponseOneOf1](docs/PurchasePhoneNumber200ResponseOneOf1.md)
 - [Zernio::PurchasePhoneNumber200ResponseOneOf1PhoneNumber](docs/PurchasePhoneNumber200ResponseOneOf1PhoneNumber.md)
 - [Zernio::PurchasePhoneNumber200ResponseOneOf2](docs/PurchasePhoneNumber200ResponseOneOf2.md)
 - [Zernio::PurchasePhoneNumber202Response](docs/PurchasePhoneNumber202Response.md)
 - [Zernio::PurchasePhoneNumber401Response](docs/PurchasePhoneNumber401Response.md)
 - [Zernio::PurchasePhoneNumber401ResponseDetails](docs/PurchasePhoneNumber401ResponseDetails.md)
 - [Zernio::PurchasePhoneNumber409Response](docs/PurchasePhoneNumber409Response.md)
 - [Zernio::PurchasePhoneNumber503Response](docs/PurchasePhoneNumber503Response.md)
 - [Zernio::PurchasePhoneNumberRequest](docs/PurchasePhoneNumberRequest.md)
 - [Zernio::PurchaseWhatsAppPhoneNumber200Response](docs/PurchaseWhatsAppPhoneNumber200Response.md)
 - [Zernio::PurchaseWhatsAppPhoneNumber200ResponseOneOf](docs/PurchaseWhatsAppPhoneNumber200ResponseOneOf.md)
 - [Zernio::PurchaseWhatsAppPhoneNumber200ResponseOneOf1](docs/PurchaseWhatsAppPhoneNumber200ResponseOneOf1.md)
 - [Zernio::PurchaseWhatsAppPhoneNumber200ResponseOneOfPhoneNumber](docs/PurchaseWhatsAppPhoneNumber200ResponseOneOfPhoneNumber.md)
 - [Zernio::PurchaseWhatsAppPhoneNumberRequest](docs/PurchaseWhatsAppPhoneNumberRequest.md)
 - [Zernio::QueryAdInsights200Response](docs/QueryAdInsights200Response.md)
 - [Zernio::QueryAdInsights200ResponsePaging](docs/QueryAdInsights200ResponsePaging.md)
 - [Zernio::QueryGoogleSearchConsoleSearchAnalytics200Response](docs/QueryGoogleSearchConsoleSearchAnalytics200Response.md)
 - [Zernio::QueryGoogleSearchConsoleSearchAnalytics200ResponseDataInner](docs/QueryGoogleSearchConsoleSearchAnalytics200ResponseDataInner.md)
 - [Zernio::QueryGoogleSearchConsoleSearchAnalytics200ResponseMeta](docs/QueryGoogleSearchConsoleSearchAnalytics200ResponseMeta.md)
 - [Zernio::QueryGoogleSearchConsoleSearchAnalytics200ResponsePagination](docs/QueryGoogleSearchConsoleSearchAnalytics200ResponsePagination.md)
 - [Zernio::QueryGoogleSearchConsoleSearchAnalyticsRequest](docs/QueryGoogleSearchConsoleSearchAnalyticsRequest.md)
 - [Zernio::QueryGoogleSearchConsoleSearchAnalyticsRequestDimensionFilterGroupsInner](docs/QueryGoogleSearchConsoleSearchAnalyticsRequestDimensionFilterGroupsInner.md)
 - [Zernio::QueueDeleteResponse](docs/QueueDeleteResponse.md)
 - [Zernio::QueueNextSlotResponse](docs/QueueNextSlotResponse.md)
 - [Zernio::QueuePreviewResponse](docs/QueuePreviewResponse.md)
 - [Zernio::QueueSchedule](docs/QueueSchedule.md)
 - [Zernio::QueueSlot](docs/QueueSlot.md)
 - [Zernio::QueueSlotsResponse](docs/QueueSlotsResponse.md)
 - [Zernio::QueueUpdateResponse](docs/QueueUpdateResponse.md)
 - [Zernio::RaiseCreatorCampaignBudgetRequest](docs/RaiseCreatorCampaignBudgetRequest.md)
 - [Zernio::RcsAgent](docs/RcsAgent.md)
 - [Zernio::RcsAgentProfile](docs/RcsAgentProfile.md)
 - [Zernio::RcsAgentProfileEmail](docs/RcsAgentProfileEmail.md)
 - [Zernio::RcsAgentProfilePhone](docs/RcsAgentProfilePhone.md)
 - [Zernio::RcsAgentProfileWebsite](docs/RcsAgentProfileWebsite.md)
 - [Zernio::RcsBrand](docs/RcsBrand.md)
 - [Zernio::RcsBrandInput](docs/RcsBrandInput.md)
 - [Zernio::RcsBrandInputAddress](docs/RcsBrandInputAddress.md)
 - [Zernio::RcsBrandInputContact](docs/RcsBrandInputContact.md)
 - [Zernio::RcsCapability](docs/RcsCapability.md)
 - [Zernio::RcsCard](docs/RcsCard.md)
 - [Zernio::RcsCarrierApproval](docs/RcsCarrierApproval.md)
 - [Zernio::RcsContent](docs/RcsContent.md)
 - [Zernio::RcsContentOneOf](docs/RcsContentOneOf.md)
 - [Zernio::RcsContentOneOf1](docs/RcsContentOneOf1.md)
 - [Zernio::RcsContentOneOf2](docs/RcsContentOneOf2.md)
 - [Zernio::RcsContentOneOf3](docs/RcsContentOneOf3.md)
 - [Zernio::RcsLaunchRequest](docs/RcsLaunchRequest.md)
 - [Zernio::RcsLaunchRequestConsent](docs/RcsLaunchRequestConsent.md)
 - [Zernio::RcsLaunchRequestConsentOptInMethodsInner](docs/RcsLaunchRequestConsentOptInMethodsInner.md)
 - [Zernio::RcsLaunchRequestInteractionsInner](docs/RcsLaunchRequestInteractionsInner.md)
 - [Zernio::RcsMedia](docs/RcsMedia.md)
 - [Zernio::RcsSuggestion](docs/RcsSuggestion.md)
 - [Zernio::RcsSuggestionOneOf](docs/RcsSuggestionOneOf.md)
 - [Zernio::RcsSuggestionOneOf1](docs/RcsSuggestionOneOf1.md)
 - [Zernio::RcsSuggestionOneOf2](docs/RcsSuggestionOneOf2.md)
 - [Zernio::RcsSuggestionOneOf3](docs/RcsSuggestionOneOf3.md)
 - [Zernio::RcsSuggestionOneOf4](docs/RcsSuggestionOneOf4.md)
 - [Zernio::RcsSuggestionOneOf5](docs/RcsSuggestionOneOf5.md)
 - [Zernio::RcsTestDevice](docs/RcsTestDevice.md)
 - [Zernio::RecheckManagedAdReview200Response](docs/RecheckManagedAdReview200Response.md)
 - [Zernio::RecoverCreatorPortalLinks202Response](docs/RecoverCreatorPortalLinks202Response.md)
 - [Zernio::RecoverCreatorPortalLinksRequest](docs/RecoverCreatorPortalLinksRequest.md)
 - [Zernio::RecyclingConfig](docs/RecyclingConfig.md)
 - [Zernio::RecyclingState](docs/RecyclingState.md)
 - [Zernio::RedditComment](docs/RedditComment.md)
 - [Zernio::RedditPlatformData](docs/RedditPlatformData.md)
 - [Zernio::RedditPost](docs/RedditPost.md)
 - [Zernio::RedeliverWebhookEventRequest](docs/RedeliverWebhookEventRequest.md)
 - [Zernio::RegisterImessageSender200Response](docs/RegisterImessageSender200Response.md)
 - [Zernio::RegisterImessageSenderRequest](docs/RegisterImessageSenderRequest.md)
 - [Zernio::RegisterOAuthClientRequest](docs/RegisterOAuthClientRequest.md)
 - [Zernio::RegisterWhatsAppNumber200Response](docs/RegisterWhatsAppNumber200Response.md)
 - [Zernio::RegisterWhatsAppNumberRequest](docs/RegisterWhatsAppNumberRequest.md)
 - [Zernio::RejectCampaignDraftRequest](docs/RejectCampaignDraftRequest.md)
 - [Zernio::RejectCampaignSubmissionRequest](docs/RejectCampaignSubmissionRequest.md)
 - [Zernio::RejectWhatsAppGroupJoinRequestsRequest](docs/RejectWhatsAppGroupJoinRequestsRequest.md)
 - [Zernio::ReleasePhoneNumber200Response](docs/ReleasePhoneNumber200Response.md)
 - [Zernio::ReleasePhoneNumber200ResponsePhoneNumber](docs/ReleasePhoneNumber200ResponsePhoneNumber.md)
 - [Zernio::RemediatePhoneNumber200Response](docs/RemediatePhoneNumber200Response.md)
 - [Zernio::RemediatePhoneNumber200ResponsePhoneNumber](docs/RemediatePhoneNumber200ResponsePhoneNumber.md)
 - [Zernio::RemediatePhoneNumberRequest](docs/RemediatePhoneNumberRequest.md)
 - [Zernio::RemediatePhoneNumberRequestDocumentsInner](docs/RemediatePhoneNumberRequestDocumentsInner.md)
 - [Zernio::RemediatePhoneNumberRequestDocumentsInnerOneOf](docs/RemediatePhoneNumberRequestDocumentsInnerOneOf.md)
 - [Zernio::RemoveAccountCallout200Response](docs/RemoveAccountCallout200Response.md)
 - [Zernio::RemoveAdAccountUser200Response](docs/RemoveAdAccountUser200Response.md)
 - [Zernio::RemoveAdConversionAssociations200Response](docs/RemoveAdConversionAssociations200Response.md)
 - [Zernio::RemoveAdKeyword200Response](docs/RemoveAdKeyword200Response.md)
 - [Zernio::RemoveAdLabel200Response](docs/RemoveAdLabel200Response.md)
 - [Zernio::RemoveBookmark200Response](docs/RemoveBookmark200Response.md)
 - [Zernio::RemoveCampaignAssets200Response](docs/RemoveCampaignAssets200Response.md)
 - [Zernio::RemoveCreatorAccount200Response](docs/RemoveCreatorAccount200Response.md)
 - [Zernio::RemoveCustomConversionGoal200Response](docs/RemoveCustomConversionGoal200Response.md)
 - [Zernio::RemoveDiscordMemberRole200Response](docs/RemoveDiscordMemberRole200Response.md)
 - [Zernio::RemoveGoogleAssetGroup200Response](docs/RemoveGoogleAssetGroup200Response.md)
 - [Zernio::RemoveMessageReaction200Response](docs/RemoveMessageReaction200Response.md)
 - [Zernio::RemovePageUser200Response](docs/RemovePageUser200Response.md)
 - [Zernio::RemoveTrackingTagFromStore200Response](docs/RemoveTrackingTagFromStore200Response.md)
 - [Zernio::RemoveTrackingTagFromStore200ResponseInstall](docs/RemoveTrackingTagFromStore200ResponseInstall.md)
 - [Zernio::RemoveTrackingTagUser200Response](docs/RemoveTrackingTagUser200Response.md)
 - [Zernio::RemoveUser200Response](docs/RemoveUser200Response.md)
 - [Zernio::RemoveUser200ResponseRemovedUser](docs/RemoveUser200ResponseRemovedUser.md)
 - [Zernio::RemoveUser403Response](docs/RemoveUser403Response.md)
 - [Zernio::RemoveUsersFromAdAudience200Response](docs/RemoveUsersFromAdAudience200Response.md)
 - [Zernio::RemoveWhatsAppGroupParticipantsRequest](docs/RemoveWhatsAppGroupParticipantsRequest.md)
 - [Zernio::ReorderCommerceCollectionProductsRequest](docs/ReorderCommerceCollectionProductsRequest.md)
 - [Zernio::ReorderCommerceCollectionProductsRequestMovesInner](docs/ReorderCommerceCollectionProductsRequestMovesInner.md)
 - [Zernio::ReorderCommerceProductImages200Response](docs/ReorderCommerceProductImages200Response.md)
 - [Zernio::ReorderCommerceProductImagesRequest](docs/ReorderCommerceProductImagesRequest.md)
 - [Zernio::ReplaceAdAudienceCompanies200Response](docs/ReplaceAdAudienceCompanies200Response.md)
 - [Zernio::ReplaceAdAudienceCompaniesRequest](docs/ReplaceAdAudienceCompaniesRequest.md)
 - [Zernio::ReplaceAdAudienceCompaniesRequestCompaniesInner](docs/ReplaceAdAudienceCompaniesRequestCompaniesInner.md)
 - [Zernio::ReplaceAdNegativeKeywordListKeywords200Response](docs/ReplaceAdNegativeKeywordListKeywords200Response.md)
 - [Zernio::ReplaceAdNegativeKeywordListKeywordsRequest](docs/ReplaceAdNegativeKeywordListKeywordsRequest.md)
 - [Zernio::ReplaceCampaignNegativeKeywordListsRequest](docs/ReplaceCampaignNegativeKeywordListsRequest.md)
 - [Zernio::ReplaceCampaignNegativeKeywords200Response](docs/ReplaceCampaignNegativeKeywords200Response.md)
 - [Zernio::ReplaceCampaignNegativeKeywordsRequest](docs/ReplaceCampaignNegativeKeywordsRequest.md)
 - [Zernio::ReplaceGoogleListingGroupFilters200Response](docs/ReplaceGoogleListingGroupFilters200Response.md)
 - [Zernio::ReplaceGoogleListingGroupFiltersRequest](docs/ReplaceGoogleListingGroupFiltersRequest.md)
 - [Zernio::ReplyEmailMessageRequest](docs/ReplyEmailMessageRequest.md)
 - [Zernio::ReplyToAdComment200Response](docs/ReplyToAdComment200Response.md)
 - [Zernio::ReplyToAdCommentRequest](docs/ReplyToAdCommentRequest.md)
 - [Zernio::ReplyToGoogleBusinessReview200Response](docs/ReplyToGoogleBusinessReview200Response.md)
 - [Zernio::ReplyToGoogleBusinessReviewRequest](docs/ReplyToGoogleBusinessReviewRequest.md)
 - [Zernio::ReplyToInboxPost200Response](docs/ReplyToInboxPost200Response.md)
 - [Zernio::ReplyToInboxPost200ResponseData](docs/ReplyToInboxPost200ResponseData.md)
 - [Zernio::ReplyToInboxPost400Response](docs/ReplyToInboxPost400Response.md)
 - [Zernio::ReplyToInboxPost400ResponseDetails](docs/ReplyToInboxPost400ResponseDetails.md)
 - [Zernio::ReplyToInboxPostRequest](docs/ReplyToInboxPostRequest.md)
 - [Zernio::ReplyToInboxReview200Response](docs/ReplyToInboxReview200Response.md)
 - [Zernio::ReplyToInboxReview200ResponseReply](docs/ReplyToInboxReview200ResponseReply.md)
 - [Zernio::ReplyToInboxReviewRequest](docs/ReplyToInboxReviewRequest.md)
 - [Zernio::ReplyToMention200Response](docs/ReplyToMention200Response.md)
 - [Zernio::ReplyToMentionRequest](docs/ReplyToMentionRequest.md)
 - [Zernio::ReplyToPhoneNumberReviewer200Response](docs/ReplyToPhoneNumberReviewer200Response.md)
 - [Zernio::ReplyToPhoneNumberReviewerRequest](docs/ReplyToPhoneNumberReviewerRequest.md)
 - [Zernio::ReplyToPhoneNumberReviewerRequestAttachmentsInner](docs/ReplyToPhoneNumberReviewerRequestAttachmentsInner.md)
 - [Zernio::RequestCampaignDraftRevisionRequest](docs/RequestCampaignDraftRevisionRequest.md)
 - [Zernio::RequestCampaignDraftRevisionRequestCommentsInner](docs/RequestCampaignDraftRevisionRequestCommentsInner.md)
 - [Zernio::RequestCreatorSample201Response](docs/RequestCreatorSample201Response.md)
 - [Zernio::RequestCreatorSampleRequest](docs/RequestCreatorSampleRequest.md)
 - [Zernio::RequestPhoneNumberWhatsAppCode200Response](docs/RequestPhoneNumberWhatsAppCode200Response.md)
 - [Zernio::RequestPhoneNumberWhatsAppCodeRequest](docs/RequestPhoneNumberWhatsAppCodeRequest.md)
 - [Zernio::RequestSmsSenderIdLimitIncrease200Response](docs/RequestSmsSenderIdLimitIncrease200Response.md)
 - [Zernio::RequestSmsSenderIdLimitIncreaseRequest](docs/RequestSmsSenderIdLimitIncreaseRequest.md)
 - [Zernio::RequestWhatsAppVerificationCode200Response](docs/RequestWhatsAppVerificationCode200Response.md)
 - [Zernio::RequestWhatsAppVerificationCodeRequest](docs/RequestWhatsAppVerificationCodeRequest.md)
 - [Zernio::ResendBrandedCallingAuthorizerCode200Response](docs/ResendBrandedCallingAuthorizerCode200Response.md)
 - [Zernio::ResendManagedAdsVerification200Response](docs/ResendManagedAdsVerification200Response.md)
 - [Zernio::ResendSmsRegistrationOtp200Response](docs/ResendSmsRegistrationOtp200Response.md)
 - [Zernio::ReserveImessageAvailableNumber200Response](docs/ReserveImessageAvailableNumber200Response.md)
 - [Zernio::ReserveRfPrediction201Response](docs/ReserveRfPrediction201Response.md)
 - [Zernio::ReserveRfPredictionRequest](docs/ReserveRfPredictionRequest.md)
 - [Zernio::RespondToInstagramCollaborationInvite200Response](docs/RespondToInstagramCollaborationInvite200Response.md)
 - [Zernio::RespondToInstagramCollaborationInviteRequest](docs/RespondToInstagramCollaborationInviteRequest.md)
 - [Zernio::RespondToPhoneNumberReviewer200Response](docs/RespondToPhoneNumberReviewer200Response.md)
 - [Zernio::RespondToPhoneNumberReviewerRequest](docs/RespondToPhoneNumberReviewerRequest.md)
 - [Zernio::RespondToPhoneNumberReviewerRequestDocumentsInner](docs/RespondToPhoneNumberReviewerRequestDocumentsInner.md)
 - [Zernio::RespondToSmsRegistrationReview200Response](docs/RespondToSmsRegistrationReview200Response.md)
 - [Zernio::RespondToSmsRegistrationReviewRequest](docs/RespondToSmsRegistrationReviewRequest.md)
 - [Zernio::RespondToSmsRegistrationReviewRequestAnswersInner](docs/RespondToSmsRegistrationReviewRequestAnswersInner.md)
 - [Zernio::ResponseTimeBucket](docs/ResponseTimeBucket.md)
 - [Zernio::RestageAdChangeRequest](docs/RestageAdChangeRequest.md)
 - [Zernio::RestateEvent200Response](docs/RestateEvent200Response.md)
 - [Zernio::RestateEventRequest](docs/RestateEventRequest.md)
 - [Zernio::RestoreWorkflowVersion200Response](docs/RestoreWorkflowVersion200Response.md)
 - [Zernio::RestoreWorkflowVersion200ResponseWorkflow](docs/RestoreWorkflowVersion200ResponseWorkflow.md)
 - [Zernio::ResyncPageWebhookSubscription200Response](docs/ResyncPageWebhookSubscription200Response.md)
 - [Zernio::Retainer](docs/Retainer.md)
 - [Zernio::RetractEvent200Response](docs/RetractEvent200Response.md)
 - [Zernio::RetryPost402Response](docs/RetryPost402Response.md)
 - [Zernio::RetweetPost200Response](docs/RetweetPost200Response.md)
 - [Zernio::RetweetPostRequest](docs/RetweetPostRequest.md)
 - [Zernio::ReuseSmsRegistrationForNumber200Response](docs/ReuseSmsRegistrationForNumber200Response.md)
 - [Zernio::ReviewPhoneNumberKycPacket200Response](docs/ReviewPhoneNumberKycPacket200Response.md)
 - [Zernio::ReviewPhoneNumberKycPacket200ResponseAdvisoriesInner](docs/ReviewPhoneNumberKycPacket200ResponseAdvisoriesInner.md)
 - [Zernio::ReviewPhoneNumberKycPacketRequest](docs/ReviewPhoneNumberKycPacketRequest.md)
 - [Zernio::ReviewPostRequest](docs/ReviewPostRequest.md)
 - [Zernio::ReviewWebhookReview](docs/ReviewWebhookReview.md)
 - [Zernio::ReviewWebhookReviewPhotosInner](docs/ReviewWebhookReviewPhotosInner.md)
 - [Zernio::ReviewWebhookReviewRepliesInner](docs/ReviewWebhookReviewRepliesInner.md)
 - [Zernio::ReviewWebhookReviewReply](docs/ReviewWebhookReviewReply.md)
 - [Zernio::ReviewWebhookReviewReviewer](docs/ReviewWebhookReviewReviewer.md)
 - [Zernio::RevokeAdAccountUserInvitation200Response](docs/RevokeAdAccountUserInvitation200Response.md)
 - [Zernio::RevokeBusinessPartner200Response](docs/RevokeBusinessPartner200Response.md)
 - [Zernio::RevokeConnectedApp200Response](docs/RevokeConnectedApp200Response.md)
 - [Zernio::RfPrediction](docs/RfPrediction.md)
 - [Zernio::RotateSipTrunkCredentials200Response](docs/RotateSipTrunkCredentials200Response.md)
 - [Zernio::RsvpCalendarEventRequest](docs/RsvpCalendarEventRequest.md)
 - [Zernio::RunBusinessAgentConnectorTool200Response](docs/RunBusinessAgentConnectorTool200Response.md)
 - [Zernio::RunBusinessAgentConnectorToolRequest](docs/RunBusinessAgentConnectorToolRequest.md)
 - [Zernio::RunGoogleAnalyticsRealtimeReportRequest](docs/RunGoogleAnalyticsRealtimeReportRequest.md)
 - [Zernio::RunGoogleAnalyticsRealtimeReportRequestAllOfMinuteRangesInner](docs/RunGoogleAnalyticsRealtimeReportRequestAllOfMinuteRangesInner.md)
 - [Zernio::RunGoogleAnalyticsReportRequest](docs/RunGoogleAnalyticsReportRequest.md)
 - [Zernio::RunGoogleAnalyticsReportRequestAllOfDateRangesInner](docs/RunGoogleAnalyticsReportRequestAllOfDateRangesInner.md)
 - [Zernio::SalesSettings](docs/SalesSettings.md)
 - [Zernio::SalesforceSettings](docs/SalesforceSettings.md)
 - [Zernio::SalesforceSettingsSyncIssue](docs/SalesforceSettingsSyncIssue.md)
 - [Zernio::SavedTargetingAudience](docs/SavedTargetingAudience.md)
 - [Zernio::ScheduleBroadcast200Response](docs/ScheduleBroadcast200Response.md)
 - [Zernio::ScheduleBroadcast200ResponseBroadcast](docs/ScheduleBroadcast200ResponseBroadcast.md)
 - [Zernio::ScheduleBroadcastRequest](docs/ScheduleBroadcastRequest.md)
 - [Zernio::ScheduledAutomationCheck](docs/ScheduledAutomationCheck.md)
 - [Zernio::ScheduledAutomationCheckActionsInner](docs/ScheduledAutomationCheckActionsInner.md)
 - [Zernio::ScheduledAutomationCheckMatchedInner](docs/ScheduledAutomationCheckMatchedInner.md)
 - [Zernio::ScheduledAutomationDefinition](docs/ScheduledAutomationDefinition.md)
 - [Zernio::ScheduledAutomationDefinitionStepsInner](docs/ScheduledAutomationDefinitionStepsInner.md)
 - [Zernio::ScheduledEmail](docs/ScheduledEmail.md)
 - [Zernio::SearchAdInterests200Response](docs/SearchAdInterests200Response.md)
 - [Zernio::SearchAdInterests200ResponseInterestsInner](docs/SearchAdInterests200ResponseInterestsInner.md)
 - [Zernio::SearchAdLibrary200Response](docs/SearchAdLibrary200Response.md)
 - [Zernio::SearchAdLibrary200ResponsePaging](docs/SearchAdLibrary200ResponsePaging.md)
 - [Zernio::SearchAdTargeting200Response](docs/SearchAdTargeting200Response.md)
 - [Zernio::SearchAvailablePhoneNumbers200Response](docs/SearchAvailablePhoneNumbers200Response.md)
 - [Zernio::SearchAvailablePhoneNumbers200ResponseNumbersInner](docs/SearchAvailablePhoneNumbers200ResponseNumbersInner.md)
 - [Zernio::SearchAvailableWhatsAppNumbers200Response](docs/SearchAvailableWhatsAppNumbers200Response.md)
 - [Zernio::SearchAvailableWhatsAppNumbers200ResponseNumbersInner](docs/SearchAvailableWhatsAppNumbers200ResponseNumbersInner.md)
 - [Zernio::SearchCrmContacts200Response](docs/SearchCrmContacts200Response.md)
 - [Zernio::SearchDiscordGuildMembers200Response](docs/SearchDiscordGuildMembers200Response.md)
 - [Zernio::SearchGoogleBusinessLocations200Response](docs/SearchGoogleBusinessLocations200Response.md)
 - [Zernio::SearchGoogleBusinessLocations200ResponseGoogleLocationsInner](docs/SearchGoogleBusinessLocations200ResponseGoogleLocationsInner.md)
 - [Zernio::SearchGoogleBusinessLocationsRequest](docs/SearchGoogleBusinessLocationsRequest.md)
 - [Zernio::SearchGoogleBusinessLocationsRequestLocation](docs/SearchGoogleBusinessLocationsRequestLocation.md)
 - [Zernio::SearchInboxConversations200Response](docs/SearchInboxConversations200Response.md)
 - [Zernio::SearchInboxConversations200ResponseDataInner](docs/SearchInboxConversations200ResponseDataInner.md)
 - [Zernio::SearchInboxConversations200ResponseDataInnerConversation](docs/SearchInboxConversations200ResponseDataInnerConversation.md)
 - [Zernio::SearchInboxConversations200ResponseDataInnerMatchesInner](docs/SearchInboxConversations200ResponseDataInnerMatchesInner.md)
 - [Zernio::SearchInboxConversations200ResponseMeta](docs/SearchInboxConversations200ResponseMeta.md)
 - [Zernio::SearchInboxConversations200ResponseMetaFailedAccountsInner](docs/SearchInboxConversations200ResponseMetaFailedAccountsInner.md)
 - [Zernio::SearchInstagramAudio200Response](docs/SearchInstagramAudio200Response.md)
 - [Zernio::SearchReddit200Response](docs/SearchReddit200Response.md)
 - [Zernio::SearchTermStatus](docs/SearchTermStatus.md)
 - [Zernio::SearchTikTokLocations200Response](docs/SearchTikTokLocations200Response.md)
 - [Zernio::SearchTikTokLocations200ResponseLocationsInner](docs/SearchTikTokLocations200ResponseLocationsInner.md)
 - [Zernio::SearchTweets200Response](docs/SearchTweets200Response.md)
 - [Zernio::SearchTweets200ResponseMeta](docs/SearchTweets200ResponseMeta.md)
 - [Zernio::SearchTweets200ResponsePagination](docs/SearchTweets200ResponsePagination.md)
 - [Zernio::SearchTweets200ResponseTweetsInner](docs/SearchTweets200ResponseTweetsInner.md)
 - [Zernio::SearchTweets200ResponseTweetsInnerAuthor](docs/SearchTweets200ResponseTweetsInnerAuthor.md)
 - [Zernio::SelectCampaignManagerProfile200Response](docs/SelectCampaignManagerProfile200Response.md)
 - [Zernio::SelectCampaignManagerProfile200ResponseAccount](docs/SelectCampaignManagerProfile200ResponseAccount.md)
 - [Zernio::SelectCampaignManagerProfileRequest](docs/SelectCampaignManagerProfileRequest.md)
 - [Zernio::SelectFacebookPage200Response](docs/SelectFacebookPage200Response.md)
 - [Zernio::SelectFacebookPage200ResponseAccount](docs/SelectFacebookPage200ResponseAccount.md)
 - [Zernio::SelectFacebookPage200ResponseFailedInner](docs/SelectFacebookPage200ResponseFailedInner.md)
 - [Zernio::SelectFacebookPageRequest](docs/SelectFacebookPageRequest.md)
 - [Zernio::SelectFacebookPageRequestOneOf](docs/SelectFacebookPageRequestOneOf.md)
 - [Zernio::SelectFacebookPageRequestOneOf1](docs/SelectFacebookPageRequestOneOf1.md)
 - [Zernio::SelectFacebookPageRequestOneOfNot](docs/SelectFacebookPageRequestOneOfNot.md)
 - [Zernio::SelectFacebookPageRequestOneOfUserProfile](docs/SelectFacebookPageRequestOneOfUserProfile.md)
 - [Zernio::SelectGoogleAnalyticsProperty200Response](docs/SelectGoogleAnalyticsProperty200Response.md)
 - [Zernio::SelectGoogleAnalyticsProperty200ResponseAccount](docs/SelectGoogleAnalyticsProperty200ResponseAccount.md)
 - [Zernio::SelectGoogleAnalyticsPropertyRequest](docs/SelectGoogleAnalyticsPropertyRequest.md)
 - [Zernio::SelectGoogleBusinessLocation200Response](docs/SelectGoogleBusinessLocation200Response.md)
 - [Zernio::SelectGoogleBusinessLocation200ResponseAccount](docs/SelectGoogleBusinessLocation200ResponseAccount.md)
 - [Zernio::SelectGoogleBusinessLocation200ResponseFailedInner](docs/SelectGoogleBusinessLocation200ResponseFailedInner.md)
 - [Zernio::SelectGoogleBusinessLocationRequest](docs/SelectGoogleBusinessLocationRequest.md)
 - [Zernio::SelectGoogleBusinessLocationRequestLocationsInner](docs/SelectGoogleBusinessLocationRequestLocationsInner.md)
 - [Zernio::SelectGoogleSearchConsoleSite200Response](docs/SelectGoogleSearchConsoleSite200Response.md)
 - [Zernio::SelectGoogleSearchConsoleSite200ResponseAccount](docs/SelectGoogleSearchConsoleSite200ResponseAccount.md)
 - [Zernio::SelectGoogleSearchConsoleSiteRequest](docs/SelectGoogleSearchConsoleSiteRequest.md)
 - [Zernio::SelectInstagramAccount200Response](docs/SelectInstagramAccount200Response.md)
 - [Zernio::SelectInstagramAccount200ResponseAccount](docs/SelectInstagramAccount200ResponseAccount.md)
 - [Zernio::SelectInstagramAccountRequest](docs/SelectInstagramAccountRequest.md)
 - [Zernio::SelectLinkedInOrganization200Response](docs/SelectLinkedInOrganization200Response.md)
 - [Zernio::SelectLinkedInOrganization200ResponseAccount](docs/SelectLinkedInOrganization200ResponseAccount.md)
 - [Zernio::SelectLinkedInOrganization200ResponseBulkRefresh](docs/SelectLinkedInOrganization200ResponseBulkRefresh.md)
 - [Zernio::SelectLinkedInOrganization200ResponseFailedInner](docs/SelectLinkedInOrganization200ResponseFailedInner.md)
 - [Zernio::SelectLinkedInOrganizationRequest](docs/SelectLinkedInOrganizationRequest.md)
 - [Zernio::SelectLinkedInOrganizationRequestSelectedOrganization](docs/SelectLinkedInOrganizationRequestSelectedOrganization.md)
 - [Zernio::SelectLinkedInOrganizationRequestSelectionsInner](docs/SelectLinkedInOrganizationRequestSelectionsInner.md)
 - [Zernio::SelectPinterestBoard200Response](docs/SelectPinterestBoard200Response.md)
 - [Zernio::SelectPinterestBoard200ResponseAccount](docs/SelectPinterestBoard200ResponseAccount.md)
 - [Zernio::SelectPinterestBoardRequest](docs/SelectPinterestBoardRequest.md)
 - [Zernio::SelectSnapchatProfile200Response](docs/SelectSnapchatProfile200Response.md)
 - [Zernio::SelectSnapchatProfile200ResponseAccount](docs/SelectSnapchatProfile200ResponseAccount.md)
 - [Zernio::SelectSnapchatProfileRequest](docs/SelectSnapchatProfileRequest.md)
 - [Zernio::SelectSnapchatProfileRequestSelectedPublicProfile](docs/SelectSnapchatProfileRequestSelectedPublicProfile.md)
 - [Zernio::SendBroadcast200Response](docs/SendBroadcast200Response.md)
 - [Zernio::SendBusinessAgentEvent202Response](docs/SendBusinessAgentEvent202Response.md)
 - [Zernio::SendBusinessAgentEventRequest](docs/SendBusinessAgentEventRequest.md)
 - [Zernio::SendBusinessAgentTestMessageRequest](docs/SendBusinessAgentTestMessageRequest.md)
 - [Zernio::SendCommerceDraftOrderInvoiceRequest](docs/SendCommerceDraftOrderInvoiceRequest.md)
 - [Zernio::SendConversions200Response](docs/SendConversions200Response.md)
 - [Zernio::SendConversions200ResponseFailuresInner](docs/SendConversions200ResponseFailuresInner.md)
 - [Zernio::SendConversions200ResponseFailuresInnerCode](docs/SendConversions200ResponseFailuresInnerCode.md)
 - [Zernio::SendConversions200ResponseQueuedInner](docs/SendConversions200ResponseQueuedInner.md)
 - [Zernio::SendConversions200ResponseQueuedInnerCode](docs/SendConversions200ResponseQueuedInnerCode.md)
 - [Zernio::SendConversions200ResponseWarningsInner](docs/SendConversions200ResponseWarningsInner.md)
 - [Zernio::SendConversionsRequest](docs/SendConversionsRequest.md)
 - [Zernio::SendDiscordDirectMessage200Response](docs/SendDiscordDirectMessage200Response.md)
 - [Zernio::SendDiscordDirectMessage200ResponseAccount](docs/SendDiscordDirectMessage200ResponseAccount.md)
 - [Zernio::SendDiscordDirectMessage200ResponseRecipient](docs/SendDiscordDirectMessage200ResponseRecipient.md)
 - [Zernio::SendDiscordDirectMessageRequest](docs/SendDiscordDirectMessageRequest.md)
 - [Zernio::SendDiscordDirectMessageRequestAttachmentsInner](docs/SendDiscordDirectMessageRequestAttachmentsInner.md)
 - [Zernio::SendEmailDraftRequest](docs/SendEmailDraftRequest.md)
 - [Zernio::SendEmailMessage201Response](docs/SendEmailMessage201Response.md)
 - [Zernio::SendEmailMessage202Response](docs/SendEmailMessage202Response.md)
 - [Zernio::SendEmailRequest](docs/SendEmailRequest.md)
 - [Zernio::SendEmailRequestAttachmentsInner](docs/SendEmailRequestAttachmentsInner.md)
 - [Zernio::SendEvents200Response](docs/SendEvents200Response.md)
 - [Zernio::SendEvents200ResponseDestinationsInner](docs/SendEvents200ResponseDestinationsInner.md)
 - [Zernio::SendEvents200ResponseDestinationsInnerFailuresInner](docs/SendEvents200ResponseDestinationsInnerFailuresInner.md)
 - [Zernio::SendEvents200ResponseDestinationsInnerProcessingRequestsInner](docs/SendEvents200ResponseDestinationsInnerProcessingRequestsInner.md)
 - [Zernio::SendEvents200ResponseDestinationsInnerSkippedInner](docs/SendEvents200ResponseDestinationsInnerSkippedInner.md)
 - [Zernio::SendEvents202Response](docs/SendEvents202Response.md)
 - [Zernio::SendEventsRequest](docs/SendEventsRequest.md)
 - [Zernio::SendEventsRequestDestinationsInner](docs/SendEventsRequestDestinationsInner.md)
 - [Zernio::SendGohighlevelPastWonDeals200Response](docs/SendGohighlevelPastWonDeals200Response.md)
 - [Zernio::SendInboxMessage200Response](docs/SendInboxMessage200Response.md)
 - [Zernio::SendInboxMessage200ResponseData](docs/SendInboxMessage200ResponseData.md)
 - [Zernio::SendInboxMessage200ResponseDataAttachmentsInner](docs/SendInboxMessage200ResponseDataAttachmentsInner.md)
 - [Zernio::SendInboxMessage200ResponseDataPartialFailure](docs/SendInboxMessage200ResponseDataPartialFailure.md)
 - [Zernio::SendInboxMessage200ResponseDataPartialFailurePlatformError](docs/SendInboxMessage200ResponseDataPartialFailurePlatformError.md)
 - [Zernio::SendInboxMessage200ResponseWarningsInner](docs/SendInboxMessage200ResponseWarningsInner.md)
 - [Zernio::SendInboxMessage400Response](docs/SendInboxMessage400Response.md)
 - [Zernio::SendInboxMessage400ResponsePlatformError](docs/SendInboxMessage400ResponsePlatformError.md)
 - [Zernio::SendInboxMessage429Response](docs/SendInboxMessage429Response.md)
 - [Zernio::SendInboxMessageRequest](docs/SendInboxMessageRequest.md)
 - [Zernio::SendInboxMessageRequestButtonsInner](docs/SendInboxMessageRequestButtonsInner.md)
 - [Zernio::SendInboxMessageRequestContactsInner](docs/SendInboxMessageRequestContactsInner.md)
 - [Zernio::SendInboxMessageRequestContactsInnerEmailsInner](docs/SendInboxMessageRequestContactsInnerEmailsInner.md)
 - [Zernio::SendInboxMessageRequestContactsInnerName](docs/SendInboxMessageRequestContactsInnerName.md)
 - [Zernio::SendInboxMessageRequestContactsInnerPhonesInner](docs/SendInboxMessageRequestContactsInnerPhonesInner.md)
 - [Zernio::SendInboxMessageRequestInteractive](docs/SendInboxMessageRequestInteractive.md)
 - [Zernio::SendInboxMessageRequestInteractiveAction](docs/SendInboxMessageRequestInteractiveAction.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf](docs/SendInboxMessageRequestInteractiveActionOneOf.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf1](docs/SendInboxMessageRequestInteractiveActionOneOf1.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf10](docs/SendInboxMessageRequestInteractiveActionOneOf10.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf10Parameters](docs/SendInboxMessageRequestInteractiveActionOneOf10Parameters.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf1Parameters](docs/SendInboxMessageRequestInteractiveActionOneOf1Parameters.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf2](docs/SendInboxMessageRequestInteractiveActionOneOf2.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf2Parameters](docs/SendInboxMessageRequestInteractiveActionOneOf2Parameters.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf3](docs/SendInboxMessageRequestInteractiveActionOneOf3.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf3Parameters](docs/SendInboxMessageRequestInteractiveActionOneOf3Parameters.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf3ParametersFlowActionPayload](docs/SendInboxMessageRequestInteractiveActionOneOf3ParametersFlowActionPayload.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf4](docs/SendInboxMessageRequestInteractiveActionOneOf4.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf5](docs/SendInboxMessageRequestInteractiveActionOneOf5.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf6](docs/SendInboxMessageRequestInteractiveActionOneOf6.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf7](docs/SendInboxMessageRequestInteractiveActionOneOf7.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf7SectionsInner](docs/SendInboxMessageRequestInteractiveActionOneOf7SectionsInner.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf7SectionsInnerProductItemsInner](docs/SendInboxMessageRequestInteractiveActionOneOf7SectionsInnerProductItemsInner.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf8](docs/SendInboxMessageRequestInteractiveActionOneOf8.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf8Parameters](docs/SendInboxMessageRequestInteractiveActionOneOf8Parameters.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf9](docs/SendInboxMessageRequestInteractiveActionOneOf9.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOf9CardsInner](docs/SendInboxMessageRequestInteractiveActionOneOf9CardsInner.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOfSectionsInner](docs/SendInboxMessageRequestInteractiveActionOneOfSectionsInner.md)
 - [Zernio::SendInboxMessageRequestInteractiveActionOneOfSectionsInnerRowsInner](docs/SendInboxMessageRequestInteractiveActionOneOfSectionsInnerRowsInner.md)
 - [Zernio::SendInboxMessageRequestInteractiveBody](docs/SendInboxMessageRequestInteractiveBody.md)
 - [Zernio::SendInboxMessageRequestInteractiveFooter](docs/SendInboxMessageRequestInteractiveFooter.md)
 - [Zernio::SendInboxMessageRequestInteractiveHeader](docs/SendInboxMessageRequestInteractiveHeader.md)
 - [Zernio::SendInboxMessageRequestInteractiveHeaderImage](docs/SendInboxMessageRequestInteractiveHeaderImage.md)
 - [Zernio::SendInboxMessageRequestLocation](docs/SendInboxMessageRequestLocation.md)
 - [Zernio::SendInboxMessageRequestQuickRepliesInner](docs/SendInboxMessageRequestQuickRepliesInner.md)
 - [Zernio::SendInboxMessageRequestReplyMarkup](docs/SendInboxMessageRequestReplyMarkup.md)
 - [Zernio::SendInboxMessageRequestReplyMarkupKeyboardInnerInner](docs/SendInboxMessageRequestReplyMarkupKeyboardInnerInner.md)
 - [Zernio::SendInboxMessageRequestTemplate](docs/SendInboxMessageRequestTemplate.md)
 - [Zernio::SendInboxMessageRequestTemplateElementsInner](docs/SendInboxMessageRequestTemplateElementsInner.md)
 - [Zernio::SendInboxMessageRequestTemplateElementsInnerButtonsInner](docs/SendInboxMessageRequestTemplateElementsInnerButtonsInner.md)
 - [Zernio::SendPrivateReplyToComment200Response](docs/SendPrivateReplyToComment200Response.md)
 - [Zernio::SendPrivateReplyToCommentRequest](docs/SendPrivateReplyToCommentRequest.md)
 - [Zernio::SendPrivateReplyToCommentRequestButtonsInner](docs/SendPrivateReplyToCommentRequestButtonsInner.md)
 - [Zernio::SendPrivateReplyToCommentRequestButtonsInnerOneOf](docs/SendPrivateReplyToCommentRequestButtonsInnerOneOf.md)
 - [Zernio::SendPrivateReplyToCommentRequestButtonsInnerOneOf1](docs/SendPrivateReplyToCommentRequestButtonsInnerOneOf1.md)
 - [Zernio::SendPrivateReplyToCommentRequestButtonsInnerOneOf2](docs/SendPrivateReplyToCommentRequestButtonsInnerOneOf2.md)
 - [Zernio::SendPrivateReplyToCommentRequestQuickRepliesInner](docs/SendPrivateReplyToCommentRequestQuickRepliesInner.md)
 - [Zernio::SendRcsMessage200Response](docs/SendRcsMessage200Response.md)
 - [Zernio::SendRcsMessageRequest](docs/SendRcsMessageRequest.md)
 - [Zernio::SendSms200Response](docs/SendSms200Response.md)
 - [Zernio::SendSmsRequest](docs/SendSmsRequest.md)
 - [Zernio::SendTrackingSiteInstallEmail200Response](docs/SendTrackingSiteInstallEmail200Response.md)
 - [Zernio::SendTrackingSiteInstallEmailRequest](docs/SendTrackingSiteInstallEmailRequest.md)
 - [Zernio::SendTypingIndicatorRequest](docs/SendTypingIndicatorRequest.md)
 - [Zernio::SendWhatsAppConversion200Response](docs/SendWhatsAppConversion200Response.md)
 - [Zernio::SendWhatsAppConversion200ResponseFailuresInner](docs/SendWhatsAppConversion200ResponseFailuresInner.md)
 - [Zernio::SendWhatsAppConversionRequest](docs/SendWhatsAppConversionRequest.md)
 - [Zernio::SendWhatsAppFlowMessage200Response](docs/SendWhatsAppFlowMessage200Response.md)
 - [Zernio::SendWhatsAppFlowMessageRequest](docs/SendWhatsAppFlowMessageRequest.md)
 - [Zernio::SendWhatsAppFlowMessageRequestFlowActionPayload](docs/SendWhatsAppFlowMessageRequestFlowActionPayload.md)
 - [Zernio::SendWhatsAppFlowMessageRequestHeader](docs/SendWhatsAppFlowMessageRequestHeader.md)
 - [Zernio::SequenceAutomationDefinition](docs/SequenceAutomationDefinition.md)
 - [Zernio::SequenceAutomationDefinitionLimits](docs/SequenceAutomationDefinitionLimits.md)
 - [Zernio::SequenceAutomationDefinitionTrigger](docs/SequenceAutomationDefinitionTrigger.md)
 - [Zernio::SetAiProviderKey200Response](docs/SetAiProviderKey200Response.md)
 - [Zernio::SetAiProviderKeyRequest](docs/SetAiProviderKeyRequest.md)
 - [Zernio::SetBusinessAgentConnectorCredentialsRequest](docs/SetBusinessAgentConnectorCredentialsRequest.md)
 - [Zernio::SetBusinessAgentConnectorCredentialsRequestOneOf](docs/SetBusinessAgentConnectorCredentialsRequestOneOf.md)
 - [Zernio::SetBusinessAgentConnectorCredentialsRequestOneOf1](docs/SetBusinessAgentConnectorCredentialsRequestOneOf1.md)
 - [Zernio::SetBusinessAgentConnectorCredentialsRequestOneOf2](docs/SetBusinessAgentConnectorCredentialsRequestOneOf2.md)
 - [Zernio::SetCampaignResultEvents200Response](docs/SetCampaignResultEvents200Response.md)
 - [Zernio::SetCampaignResultEventsRequest](docs/SetCampaignResultEventsRequest.md)
 - [Zernio::SetCampaignResultMetric200Response](docs/SetCampaignResultMetric200Response.md)
 - [Zernio::SetCampaignResultMetricRequest](docs/SetCampaignResultMetricRequest.md)
 - [Zernio::SetCampaignResultProfitRequest](docs/SetCampaignResultProfitRequest.md)
 - [Zernio::SetCommentModerationRequest](docs/SetCommentModerationRequest.md)
 - [Zernio::SetCommerceDiscountActiveRequest](docs/SetCommerceDiscountActiveRequest.md)
 - [Zernio::SetCommercePriceListPrices200Response](docs/SetCommercePriceListPrices200Response.md)
 - [Zernio::SetCommercePriceListPricesRequest](docs/SetCommercePriceListPricesRequest.md)
 - [Zernio::SetCommercePriceListPricesRequestPricesInner](docs/SetCommercePriceListPricesRequestPricesInner.md)
 - [Zernio::SetCommerceProductMetafieldsRequest](docs/SetCommerceProductMetafieldsRequest.md)
 - [Zernio::SetContactFieldValueRequest](docs/SetContactFieldValueRequest.md)
 - [Zernio::SetConversationThreadControl200Response](docs/SetConversationThreadControl200Response.md)
 - [Zernio::SetConversationThreadControl200ResponseControl](docs/SetConversationThreadControl200ResponseControl.md)
 - [Zernio::SetConversationThreadControlRequest](docs/SetConversationThreadControlRequest.md)
 - [Zernio::SetCreatorSparkCode200Response](docs/SetCreatorSparkCode200Response.md)
 - [Zernio::SetCreatorSparkCode200ResponseSubmission](docs/SetCreatorSparkCode200ResponseSubmission.md)
 - [Zernio::SetCreatorSparkCodeRequest](docs/SetCreatorSparkCodeRequest.md)
 - [Zernio::SetImessageSubscription200Response](docs/SetImessageSubscription200Response.md)
 - [Zernio::SetImessageSubscriptionRequest](docs/SetImessageSubscriptionRequest.md)
 - [Zernio::SetInstagramIceBreakersRequest](docs/SetInstagramIceBreakersRequest.md)
 - [Zernio::SetInstagramIceBreakersRequestIceBreakersInner](docs/SetInstagramIceBreakersRequestIceBreakersInner.md)
 - [Zernio::SetManagedAdAccountMonthlyCap200Response](docs/SetManagedAdAccountMonthlyCap200Response.md)
 - [Zernio::SetManagedAdAccountMonthlyCapRequest](docs/SetManagedAdAccountMonthlyCapRequest.md)
 - [Zernio::SetMessengerGetStartedRequest](docs/SetMessengerGetStartedRequest.md)
 - [Zernio::SetMessengerGreetingRequest](docs/SetMessengerGreetingRequest.md)
 - [Zernio::SetMessengerIceBreakersRequest](docs/SetMessengerIceBreakersRequest.md)
 - [Zernio::SetMessengerMenuRequest](docs/SetMessengerMenuRequest.md)
 - [Zernio::SetPartnershipAdPermission200Response](docs/SetPartnershipAdPermission200Response.md)
 - [Zernio::SetPartnershipAdPermissionRequest](docs/SetPartnershipAdPermissionRequest.md)
 - [Zernio::SetPartnershipBoostAccess200Response](docs/SetPartnershipBoostAccess200Response.md)
 - [Zernio::SetPartnershipBoostAccessRequest](docs/SetPartnershipBoostAccessRequest.md)
 - [Zernio::SetPostCommentsEnabledRequest](docs/SetPostCommentsEnabledRequest.md)
 - [Zernio::SetPostCommentsEnabledResponse](docs/SetPostCommentsEnabledResponse.md)
 - [Zernio::SetRedditPostFlairRequest](docs/SetRedditPostFlairRequest.md)
 - [Zernio::SetTagNewAdsRequest](docs/SetTagNewAdsRequest.md)
 - [Zernio::SetTelegramCommandsRequest](docs/SetTelegramCommandsRequest.md)
 - [Zernio::SetTelegramCommandsRequestCommandsInner](docs/SetTelegramCommandsRequestCommandsInner.md)
 - [Zernio::SetUpAdAccountBilling200Response](docs/SetUpAdAccountBilling200Response.md)
 - [Zernio::SetUpAdAccountBilling201Response](docs/SetUpAdAccountBilling201Response.md)
 - [Zernio::SetUpAdAccountBillingRequest](docs/SetUpAdAccountBillingRequest.md)
 - [Zernio::SetWhatsAppConversationalAutomationRequest](docs/SetWhatsAppConversationalAutomationRequest.md)
 - [Zernio::SetWhatsAppFlowsEncryptionKeyRequest](docs/SetWhatsAppFlowsEncryptionKeyRequest.md)
 - [Zernio::SetWhatsappBusinessUsername200Response](docs/SetWhatsappBusinessUsername200Response.md)
 - [Zernio::SetWhatsappBusinessUsernameRequest](docs/SetWhatsappBusinessUsernameRequest.md)
 - [Zernio::SettleCampaignParticipant201Response](docs/SettleCampaignParticipant201Response.md)
 - [Zernio::SettleCampaignParticipantRequest](docs/SettleCampaignParticipantRequest.md)
 - [Zernio::SeveralTargets](docs/SeveralTargets.md)
 - [Zernio::ShareBrandedCallingIdentityForm200Response](docs/ShareBrandedCallingIdentityForm200Response.md)
 - [Zernio::ShareBrandedCallingIdentityFormRequest](docs/ShareBrandedCallingIdentityFormRequest.md)
 - [Zernio::ShareSmsRegistrationRequest](docs/ShareSmsRegistrationRequest.md)
 - [Zernio::SharedAdAccount](docs/SharedAdAccount.md)
 - [Zernio::ShipCampaignSampleRequest](docs/ShipCampaignSampleRequest.md)
 - [Zernio::SingleAdWithIssues](docs/SingleAdWithIssues.md)
 - [Zernio::SlackPlatformData](docs/SlackPlatformData.md)
 - [Zernio::SmsOptOutRequest](docs/SmsOptOutRequest.md)
 - [Zernio::SmsRegistrationReviewRequest](docs/SmsRegistrationReviewRequest.md)
 - [Zernio::SmsRegistrationReviewRequestPointsInner](docs/SmsRegistrationReviewRequestPointsInner.md)
 - [Zernio::SnapchatPlatformData](docs/SnapchatPlatformData.md)
 - [Zernio::SocialAccount](docs/SocialAccount.md)
 - [Zernio::SocialAccountProfileId](docs/SocialAccountProfileId.md)
 - [Zernio::StagedAdChange](docs/StagedAdChange.md)
 - [Zernio::StagedAdChangeDiffInner](docs/StagedAdChangeDiffInner.md)
 - [Zernio::StagedAdChangeError](docs/StagedAdChangeError.md)
 - [Zernio::StagedAdChangeLeftBehindInner](docs/StagedAdChangeLeftBehindInner.md)
 - [Zernio::StagedAdChangeRequest](docs/StagedAdChangeRequest.md)
 - [Zernio::StagedAdChangeRequestQueryValue](docs/StagedAdChangeRequestQueryValue.md)
 - [Zernio::StagedAdChangeSummary](docs/StagedAdChangeSummary.md)
 - [Zernio::StagedAdChangeSummaryError](docs/StagedAdChangeSummaryError.md)
 - [Zernio::StagedAdChangeSummaryRequest](docs/StagedAdChangeSummaryRequest.md)
 - [Zernio::StartBusinessAgentEvalRun202Response](docs/StartBusinessAgentEvalRun202Response.md)
 - [Zernio::StartBusinessAgentEvalRunRequest](docs/StartBusinessAgentEvalRunRequest.md)
 - [Zernio::StartCreatorConnect200Response](docs/StartCreatorConnect200Response.md)
 - [Zernio::StartCreatorConnectRequest](docs/StartCreatorConnectRequest.md)
 - [Zernio::StartCreatorPayouts200Response](docs/StartCreatorPayouts200Response.md)
 - [Zernio::StartCreatorPayoutsRequest](docs/StartCreatorPayoutsRequest.md)
 - [Zernio::StartGohighlevelAudienceSync201Response](docs/StartGohighlevelAudienceSync201Response.md)
 - [Zernio::StartGohighlevelAudienceSyncRequest](docs/StartGohighlevelAudienceSyncRequest.md)
 - [Zernio::StartGohighlevelAudienceSyncRequestTargetsInner](docs/StartGohighlevelAudienceSyncRequestTargetsInner.md)
 - [Zernio::StartGoogleBusinessVerification200Response](docs/StartGoogleBusinessVerification200Response.md)
 - [Zernio::StartGoogleBusinessVerification200ResponseVerification](docs/StartGoogleBusinessVerification200ResponseVerification.md)
 - [Zernio::StartGoogleBusinessVerificationRequest](docs/StartGoogleBusinessVerificationRequest.md)
 - [Zernio::StartGoogleBusinessVerificationRequestMailerContact](docs/StartGoogleBusinessVerificationRequestMailerContact.md)
 - [Zernio::StartManagedMerchantCenter200Response](docs/StartManagedMerchantCenter200Response.md)
 - [Zernio::StartManagedMerchantCenterRequest](docs/StartManagedMerchantCenterRequest.md)
 - [Zernio::StartMicrosoftAdminConsent200Response](docs/StartMicrosoftAdminConsent200Response.md)
 - [Zernio::StartMicrosoftAdminConsent200ResponseData](docs/StartMicrosoftAdminConsent200ResponseData.md)
 - [Zernio::StartOAuth](docs/StartOAuth.md)
 - [Zernio::StartSmsRegistration200Response](docs/StartSmsRegistration200Response.md)
 - [Zernio::StartSmsRegistrationRequest](docs/StartSmsRegistrationRequest.md)
 - [Zernio::StartSmsRegistrationRequestBrand](docs/StartSmsRegistrationRequestBrand.md)
 - [Zernio::StartSmsRegistrationRequestCampaign](docs/StartSmsRegistrationRequestCampaign.md)
 - [Zernio::StartSmsRegistrationRequestTollFree](docs/StartSmsRegistrationRequestTollFree.md)
 - [Zernio::StartWhatsAppCallerIdVerification200Response](docs/StartWhatsAppCallerIdVerification200Response.md)
 - [Zernio::StartWhatsAppCallerIdVerificationRequest](docs/StartWhatsAppCallerIdVerificationRequest.md)
 - [Zernio::StorePixelInstall](docs/StorePixelInstall.md)
 - [Zernio::StorePixelInstallTagsInner](docs/StorePixelInstallTagsInner.md)
 - [Zernio::StoreSettings](docs/StoreSettings.md)
 - [Zernio::StoredEvent](docs/StoredEvent.md)
 - [Zernio::StoredEventAd](docs/StoredEventAd.md)
 - [Zernio::StoredEventCampaign](docs/StoredEventCampaign.md)
 - [Zernio::StoredEventClickIds](docs/StoredEventClickIds.md)
 - [Zernio::StoredEventUtm](docs/StoredEventUtm.md)
 - [Zernio::StripeSettings](docs/StripeSettings.md)
 - [Zernio::SubmitCreatorDraft201Response](docs/SubmitCreatorDraft201Response.md)
 - [Zernio::SubmitCreatorDraftRequest](docs/SubmitCreatorDraftRequest.md)
 - [Zernio::SubmitCreatorPost201Response](docs/SubmitCreatorPost201Response.md)
 - [Zernio::SubmitCreatorPostRequest](docs/SubmitCreatorPostRequest.md)
 - [Zernio::SubmitFeedbackRequest](docs/SubmitFeedbackRequest.md)
 - [Zernio::SubmitFeedbackRequestAgent](docs/SubmitFeedbackRequestAgent.md)
 - [Zernio::SubmitPhoneNumberKyc200Response](docs/SubmitPhoneNumberKyc200Response.md)
 - [Zernio::SubmitPhoneNumberKyc200ResponseNumbersInner](docs/SubmitPhoneNumberKyc200ResponseNumbersInner.md)
 - [Zernio::SubmitPhoneNumberKyc200ResponsePhoneNumber](docs/SubmitPhoneNumberKyc200ResponsePhoneNumber.md)
 - [Zernio::SubmitPhoneNumberKycRequest](docs/SubmitPhoneNumberKycRequest.md)
 - [Zernio::SubmitPhoneNumberKycRequestAddress](docs/SubmitPhoneNumberKycRequestAddress.md)
 - [Zernio::SubmitPhoneNumberKycRequestDocumentsInner](docs/SubmitPhoneNumberKycRequestDocumentsInner.md)
 - [Zernio::SubmitPhoneNumberKycRequestDocumentsInnerOneOf](docs/SubmitPhoneNumberKycRequestDocumentsInnerOneOf.md)
 - [Zernio::SubmitPhoneNumberKycRequestDocumentsInnerOneOf1](docs/SubmitPhoneNumberKycRequestDocumentsInnerOneOf1.md)
 - [Zernio::SubmitWhatsAppNumberKycRequest](docs/SubmitWhatsAppNumberKycRequest.md)
 - [Zernio::SubmitWhatsAppNumberKycRequestDocumentsInner](docs/SubmitWhatsAppNumberKycRequestDocumentsInner.md)
 - [Zernio::SubmitWhatsAppNumberKycRequestDocumentsInnerOneOf](docs/SubmitWhatsAppNumberKycRequestDocumentsInnerOneOf.md)
 - [Zernio::SupportRun](docs/SupportRun.md)
 - [Zernio::SupportRunDiagnosis](docs/SupportRunDiagnosis.md)
 - [Zernio::SupportRunSupportTicket](docs/SupportRunSupportTicket.md)
 - [Zernio::SupportRunUsage](docs/SupportRunUsage.md)
 - [Zernio::Supported](docs/Supported.md)
 - [Zernio::SyncExternalPosts200Response](docs/SyncExternalPosts200Response.md)
 - [Zernio::SyncExternalPosts200ResponseSynced](docs/SyncExternalPosts200ResponseSynced.md)
 - [Zernio::SyncExternalPostsRequest](docs/SyncExternalPostsRequest.md)
 - [Zernio::TakeOverAutomation200Response](docs/TakeOverAutomation200Response.md)
 - [Zernio::TakeOverWorkflow200Response](docs/TakeOverWorkflow200Response.md)
 - [Zernio::TakeOverWorkflow200ResponseWorkflow](docs/TakeOverWorkflow200ResponseWorkflow.md)
 - [Zernio::TargetingSearchResult](docs/TargetingSearchResult.md)
 - [Zernio::TargetingSpec](docs/TargetingSpec.md)
 - [Zernio::TargetingSpecCitiesInner](docs/TargetingSpecCitiesInner.md)
 - [Zernio::TargetingSpecCitiesInnerOneOf](docs/TargetingSpecCitiesInnerOneOf.md)
 - [Zernio::TargetingSpecCustomLocationsInner](docs/TargetingSpecCustomLocationsInner.md)
 - [Zernio::TargetingSpecExcludedLocations](docs/TargetingSpecExcludedLocations.md)
 - [Zernio::TargetingSpecExcludedLocationsCitiesInner](docs/TargetingSpecExcludedLocationsCitiesInner.md)
 - [Zernio::TelegramPlatformData](docs/TelegramPlatformData.md)
 - [Zernio::TestAutomation200Response](docs/TestAutomation200Response.md)
 - [Zernio::TestAutomationRequest](docs/TestAutomationRequest.md)
 - [Zernio::TestCustomEndpoint200Response](docs/TestCustomEndpoint200Response.md)
 - [Zernio::TestWebhookRequest](docs/TestWebhookRequest.md)
 - [Zernio::ThreadsPlatformData](docs/ThreadsPlatformData.md)
 - [Zernio::TikTokAdsPlatformData](docs/TikTokAdsPlatformData.md)
 - [Zernio::TikTokAdsPlatformQueryBody](docs/TikTokAdsPlatformQueryBody.md)
 - [Zernio::TikTokDryRunVerdict](docs/TikTokDryRunVerdict.md)
 - [Zernio::TikTokDryRunVerdictTiktokInner](docs/TikTokDryRunVerdictTiktokInner.md)
 - [Zernio::TikTokPlatformData](docs/TikTokPlatformData.md)
 - [Zernio::TikTokPlatformDataMusicSoundInfo](docs/TikTokPlatformDataMusicSoundInfo.md)
 - [Zernio::TikTokReviewRejection](docs/TikTokReviewRejection.md)
 - [Zernio::TikTokReviewRejectionContent](docs/TikTokReviewRejectionContent.md)
 - [Zernio::TikTokSmartPlusAdLevelReview](docs/TikTokSmartPlusAdLevelReview.md)
 - [Zernio::TikTokSmartPlusMaterialReview](docs/TikTokSmartPlusMaterialReview.md)
 - [Zernio::TikTokSmartPlusReviewStatus](docs/TikTokSmartPlusReviewStatus.md)
 - [Zernio::TrackingLink](docs/TrackingLink.md)
 - [Zernio::TrackingLinkCampaign](docs/TrackingLinkCampaign.md)
 - [Zernio::TrackingLinkDestination](docs/TrackingLinkDestination.md)
 - [Zernio::TrackingLinkStats](docs/TrackingLinkStats.md)
 - [Zernio::TrackingLinkStatsDestinationsInner](docs/TrackingLinkStatsDestinationsInner.md)
 - [Zernio::TrackingLinkStatsRevenueInner](docs/TrackingLinkStatsRevenueInner.md)
 - [Zernio::TrackingSite](docs/TrackingSite.md)
 - [Zernio::TrackingSiteAdAccountsInner](docs/TrackingSiteAdAccountsInner.md)
 - [Zernio::TrackingSiteChecksInner](docs/TrackingSiteChecksInner.md)
 - [Zernio::TrackingSiteConsentMode](docs/TrackingSiteConsentMode.md)
 - [Zernio::TrackingSiteCustomEventsInner](docs/TrackingSiteCustomEventsInner.md)
 - [Zernio::TrackingSiteCustomHostname](docs/TrackingSiteCustomHostname.md)
 - [Zernio::TrackingSiteCustomHostnameDnsRecord](docs/TrackingSiteCustomHostnameDnsRecord.md)
 - [Zernio::TrackingSiteInstall](docs/TrackingSiteInstall.md)
 - [Zernio::TrackingSitePeriodTotals](docs/TrackingSitePeriodTotals.md)
 - [Zernio::TrackingSitePixel](docs/TrackingSitePixel.md)
 - [Zernio::TrackingSiteProxy](docs/TrackingSiteProxy.md)
 - [Zernio::TrackingSiteProxyGoogleTagsInner](docs/TrackingSiteProxyGoogleTagsInner.md)
 - [Zernio::TrackingSiteSetup](docs/TrackingSiteSetup.md)
 - [Zernio::TrackingTag](docs/TrackingTag.md)
 - [Zernio::TrackingTagDiagnostic](docs/TrackingTagDiagnostic.md)
 - [Zernio::TrackingTagEvent](docs/TrackingTagEvent.md)
 - [Zernio::TrackingTagEventInput](docs/TrackingTagEventInput.md)
 - [Zernio::TrackingTagInstallBlockedReason](docs/TrackingTagInstallBlockedReason.md)
 - [Zernio::TrackingTagPartner](docs/TrackingTagPartner.md)
 - [Zernio::TrackingTagUser](docs/TrackingTagUser.md)
 - [Zernio::TrackingWindow](docs/TrackingWindow.md)
 - [Zernio::TrackingWindowLatest](docs/TrackingWindowLatest.md)
 - [Zernio::TrackingWindowResponse](docs/TrackingWindowResponse.md)
 - [Zernio::TransferVoiceCall200Response](docs/TransferVoiceCall200Response.md)
 - [Zernio::TransferVoiceCallRequest](docs/TransferVoiceCallRequest.md)
 - [Zernio::TrashEmailMessage200Response](docs/TrashEmailMessage200Response.md)
 - [Zernio::TrashEmailMessage200ResponseData](docs/TrashEmailMessage200ResponseData.md)
 - [Zernio::TrashFile200Response](docs/TrashFile200Response.md)
 - [Zernio::TrashFile200ResponseData](docs/TrashFile200ResponseData.md)
 - [Zernio::TreasuryPayee](docs/TreasuryPayee.md)
 - [Zernio::TreasuryTopup](docs/TreasuryTopup.md)
 - [Zernio::TreasuryTopupPayoutBatch](docs/TreasuryTopupPayoutBatch.md)
 - [Zernio::TreasuryTransfer](docs/TreasuryTransfer.md)
 - [Zernio::TreasuryTransferReference](docs/TreasuryTransferReference.md)
 - [Zernio::TriggerApiCallWorkflow201Response](docs/TriggerApiCallWorkflow201Response.md)
 - [Zernio::TriggerApiCallWorkflow201ResponseWarningsInner](docs/TriggerApiCallWorkflow201ResponseWarningsInner.md)
 - [Zernio::TriggerApiCallWorkflowRequest](docs/TriggerApiCallWorkflowRequest.md)
 - [Zernio::TriggerWorkflow200Response](docs/TriggerWorkflow200Response.md)
 - [Zernio::TriggerWorkflow200ResponseExecution](docs/TriggerWorkflow200ResponseExecution.md)
 - [Zernio::TriggerWorkflowRequest](docs/TriggerWorkflowRequest.md)
 - [Zernio::TwitterPlatformData](docs/TwitterPlatformData.md)
 - [Zernio::TwitterPlatformDataPoll](docs/TwitterPlatformDataPoll.md)
 - [Zernio::TwitterPlatformDataSensitiveMedia](docs/TwitterPlatformDataSensitiveMedia.md)
 - [Zernio::TwitterPlatformDataThreadItemsInner](docs/TwitterPlatformDataThreadItemsInner.md)
 - [Zernio::UnblockFacebookUser200Response](docs/UnblockFacebookUser200Response.md)
 - [Zernio::UnblockWhatsAppUsers200Response](docs/UnblockWhatsAppUsers200Response.md)
 - [Zernio::UnblockWhatsAppUsersRequest](docs/UnblockWhatsAppUsersRequest.md)
 - [Zernio::UndoAdRuleActivity200Response](docs/UndoAdRuleActivity200Response.md)
 - [Zernio::UndoAdRuleActivity200ResponseUndo](docs/UndoAdRuleActivity200ResponseUndo.md)
 - [Zernio::UndoRetweet200Response](docs/UndoRetweet200Response.md)
 - [Zernio::UnfollowUser200Response](docs/UnfollowUser200Response.md)
 - [Zernio::UnlikeInboxComment200Response](docs/UnlikeInboxComment200Response.md)
 - [Zernio::UnlikePost200Response](docs/UnlikePost200Response.md)
 - [Zernio::UnlinkWhatsAppCatalog200Response](docs/UnlinkWhatsAppCatalog200Response.md)
 - [Zernio::UnpinDiscordMessage200Response](docs/UnpinDiscordMessage200Response.md)
 - [Zernio::UnpublishPost200Response](docs/UnpublishPost200Response.md)
 - [Zernio::UnpublishPostRequest](docs/UnpublishPostRequest.md)
 - [Zernio::UpdateAccount200Response](docs/UpdateAccount200Response.md)
 - [Zernio::UpdateAccount200ResponseXCapabilities](docs/UpdateAccount200ResponseXCapabilities.md)
 - [Zernio::UpdateAccountCallAssetsRequest](docs/UpdateAccountCallAssetsRequest.md)
 - [Zernio::UpdateAccountCallAssetsRequestUpdatesInner](docs/UpdateAccountCallAssetsRequestUpdatesInner.md)
 - [Zernio::UpdateAccountCallouts200Response](docs/UpdateAccountCallouts200Response.md)
 - [Zernio::UpdateAccountCalloutsRequest](docs/UpdateAccountCalloutsRequest.md)
 - [Zernio::UpdateAccountCalloutsRequestUpdatesInner](docs/UpdateAccountCalloutsRequestUpdatesInner.md)
 - [Zernio::UpdateAccountCalloutsRequestUpdatesInnerCalloutAsset](docs/UpdateAccountCalloutsRequestUpdatesInnerCalloutAsset.md)
 - [Zernio::UpdateAccountGroup200Response](docs/UpdateAccountGroup200Response.md)
 - [Zernio::UpdateAccountGroupRequest](docs/UpdateAccountGroupRequest.md)
 - [Zernio::UpdateAccountRequest](docs/UpdateAccountRequest.md)
 - [Zernio::UpdateAccountRequestXCapabilities](docs/UpdateAccountRequestXCapabilities.md)
 - [Zernio::UpdateAccountSitelinksRequest](docs/UpdateAccountSitelinksRequest.md)
 - [Zernio::UpdateAccountSitelinksRequestUpdatesInner](docs/UpdateAccountSitelinksRequestUpdatesInner.md)
 - [Zernio::UpdateAccountSitelinksRequestUpdatesInnerSitelinkAsset](docs/UpdateAccountSitelinksRequestUpdatesInnerSitelinkAsset.md)
 - [Zernio::UpdateAccountStructuredSnippetsRequest](docs/UpdateAccountStructuredSnippetsRequest.md)
 - [Zernio::UpdateAccountStructuredSnippetsRequestUpdatesInner](docs/UpdateAccountStructuredSnippetsRequestUpdatesInner.md)
 - [Zernio::UpdateAd200Response](docs/UpdateAd200Response.md)
 - [Zernio::UpdateAdAccount200Response](docs/UpdateAdAccount200Response.md)
 - [Zernio::UpdateAdAccount200ResponseDsaDefaults](docs/UpdateAdAccount200ResponseDsaDefaults.md)
 - [Zernio::UpdateAdAccount200ResponseSettings](docs/UpdateAdAccount200ResponseSettings.md)
 - [Zernio::UpdateAdAccount200ResponseSettingsFundingSource](docs/UpdateAdAccount200ResponseSettingsFundingSource.md)
 - [Zernio::UpdateAdAccount200ResponseUrlTracking](docs/UpdateAdAccount200ResponseUrlTracking.md)
 - [Zernio::UpdateAdAccountManagerLinkRequest](docs/UpdateAdAccountManagerLinkRequest.md)
 - [Zernio::UpdateAdAccountRequest](docs/UpdateAdAccountRequest.md)
 - [Zernio::UpdateAdAudienceRequest](docs/UpdateAdAudienceRequest.md)
 - [Zernio::UpdateAdAudienceRequestCombinedListRulesInner](docs/UpdateAdAudienceRequestCombinedListRulesInner.md)
 - [Zernio::UpdateAdAudienceRequestUrlContains](docs/UpdateAdAudienceRequestUrlContains.md)
 - [Zernio::UpdateAdCampaign200Response](docs/UpdateAdCampaign200Response.md)
 - [Zernio::UpdateAdCampaignRequest](docs/UpdateAdCampaignRequest.md)
 - [Zernio::UpdateAdCampaignRequestBudget](docs/UpdateAdCampaignRequestBudget.md)
 - [Zernio::UpdateAdCampaignRequestPlatformSpecificData](docs/UpdateAdCampaignRequestPlatformSpecificData.md)
 - [Zernio::UpdateAdCampaignStatus200Response](docs/UpdateAdCampaignStatus200Response.md)
 - [Zernio::UpdateAdCampaignStatusRequest](docs/UpdateAdCampaignStatusRequest.md)
 - [Zernio::UpdateAdCatalogProductRequest](docs/UpdateAdCatalogProductRequest.md)
 - [Zernio::UpdateAdCatalogProductSetRequest](docs/UpdateAdCatalogProductSetRequest.md)
 - [Zernio::UpdateAdConversionDestinationRequest](docs/UpdateAdConversionDestinationRequest.md)
 - [Zernio::UpdateAdConversionDestinationRequestValue](docs/UpdateAdConversionDestinationRequestValue.md)
 - [Zernio::UpdateAdConversionGoals200Response](docs/UpdateAdConversionGoals200Response.md)
 - [Zernio::UpdateAdConversionGoalsRequest](docs/UpdateAdConversionGoalsRequest.md)
 - [Zernio::UpdateAdCreative200Response](docs/UpdateAdCreative200Response.md)
 - [Zernio::UpdateAdCreativeRequest](docs/UpdateAdCreativeRequest.md)
 - [Zernio::UpdateAdKeyword200Response](docs/UpdateAdKeyword200Response.md)
 - [Zernio::UpdateAdKeywordRequest](docs/UpdateAdKeywordRequest.md)
 - [Zernio::UpdateAdLabel200Response](docs/UpdateAdLabel200Response.md)
 - [Zernio::UpdateAdLabelRequest](docs/UpdateAdLabelRequest.md)
 - [Zernio::UpdateAdNegativeKeywordList200Response](docs/UpdateAdNegativeKeywordList200Response.md)
 - [Zernio::UpdateAdNegativeKeywordListRequest](docs/UpdateAdNegativeKeywordListRequest.md)
 - [Zernio::UpdateAdRequest](docs/UpdateAdRequest.md)
 - [Zernio::UpdateAdRequestBudget](docs/UpdateAdRequestBudget.md)
 - [Zernio::UpdateAdRequestCreative](docs/UpdateAdRequestCreative.md)
 - [Zernio::UpdateAdRequestTargeting](docs/UpdateAdRequestTargeting.md)
 - [Zernio::UpdateAdRequestTargetingAdvantageAudience](docs/UpdateAdRequestTargetingAdvantageAudience.md)
 - [Zernio::UpdateAdRequestTargetingDevicesInner](docs/UpdateAdRequestTargetingDevicesInner.md)
 - [Zernio::UpdateAdRequestTargetingDevicesInnerOneOf](docs/UpdateAdRequestTargetingDevicesInnerOneOf.md)
 - [Zernio::UpdateAdRequestTargetingInterestsInner](docs/UpdateAdRequestTargetingInterestsInner.md)
 - [Zernio::UpdateAdRequestTargetingInterestsInnerOneOf](docs/UpdateAdRequestTargetingInterestsInnerOneOf.md)
 - [Zernio::UpdateAdRequestTargetingKeywordsInner](docs/UpdateAdRequestTargetingKeywordsInner.md)
 - [Zernio::UpdateAdRequestTargetingKeywordsInnerOneOf](docs/UpdateAdRequestTargetingKeywordsInnerOneOf.md)
 - [Zernio::UpdateAdRequestTargetingLocations](docs/UpdateAdRequestTargetingLocations.md)
 - [Zernio::UpdateAdRequestTargetingLocationsOneOf](docs/UpdateAdRequestTargetingLocationsOneOf.md)
 - [Zernio::UpdateAdRuleRequest](docs/UpdateAdRuleRequest.md)
 - [Zernio::UpdateAdSet200Response](docs/UpdateAdSet200Response.md)
 - [Zernio::UpdateAdSetRequest](docs/UpdateAdSetRequest.md)
 - [Zernio::UpdateAdSetRequestBudget](docs/UpdateAdSetRequestBudget.md)
 - [Zernio::UpdateAdSetRequestPlacements](docs/UpdateAdSetRequestPlacements.md)
 - [Zernio::UpdateAdSetRequestPlatformSpecificData](docs/UpdateAdSetRequestPlatformSpecificData.md)
 - [Zernio::UpdateAdSetRequestPlatformSpecificDataPromotedObject](docs/UpdateAdSetRequestPlatformSpecificDataPromotedObject.md)
 - [Zernio::UpdateAdSetRequestRegionalRegulationIdentitiesValue](docs/UpdateAdSetRequestRegionalRegulationIdentitiesValue.md)
 - [Zernio::UpdateAdSetRequestSmartTargeting](docs/UpdateAdSetRequestSmartTargeting.md)
 - [Zernio::UpdateAdSetStatus200Response](docs/UpdateAdSetStatus200Response.md)
 - [Zernio::UpdateAdSetStatusRequest](docs/UpdateAdSetStatusRequest.md)
 - [Zernio::UpdateAdStatus200Response](docs/UpdateAdStatus200Response.md)
 - [Zernio::UpdateAdStatusRequest](docs/UpdateAdStatusRequest.md)
 - [Zernio::UpdateAdTrackingTags200Response](docs/UpdateAdTrackingTags200Response.md)
 - [Zernio::UpdateAdTrackingTagsRequest](docs/UpdateAdTrackingTagsRequest.md)
 - [Zernio::UpdateAdTrackingTagsRequestCreative](docs/UpdateAdTrackingTagsRequestCreative.md)
 - [Zernio::UpdateAdTrackingTagsRequestUrlTagsInner](docs/UpdateAdTrackingTagsRequestUrlTagsInner.md)
 - [Zernio::UpdateAiProviderFallback200Response](docs/UpdateAiProviderFallback200Response.md)
 - [Zernio::UpdateAiProviderFallbackRequest](docs/UpdateAiProviderFallbackRequest.md)
 - [Zernio::UpdateAutoRechargeRequest](docs/UpdateAutoRechargeRequest.md)
 - [Zernio::UpdateAutoUpgrade200Response](docs/UpdateAutoUpgrade200Response.md)
 - [Zernio::UpdateAutoUpgradeRequest](docs/UpdateAutoUpgradeRequest.md)
 - [Zernio::UpdateAutomationAdAccountControlsRequest](docs/UpdateAutomationAdAccountControlsRequest.md)
 - [Zernio::UpdateAutomationControlsRequest](docs/UpdateAutomationControlsRequest.md)
 - [Zernio::UpdateAutomationRequest](docs/UpdateAutomationRequest.md)
 - [Zernio::UpdateAutomationRequestStepsInner](docs/UpdateAutomationRequestStepsInner.md)
 - [Zernio::UpdateAutomationRequestSubjects](docs/UpdateAutomationRequestSubjects.md)
 - [Zernio::UpdateAutomationTemplateRequest](docs/UpdateAutomationTemplateRequest.md)
 - [Zernio::UpdateBidStrategy200Response](docs/UpdateBidStrategy200Response.md)
 - [Zernio::UpdateBidStrategy200ResponseStrategy](docs/UpdateBidStrategy200ResponseStrategy.md)
 - [Zernio::UpdateBidStrategyRequest](docs/UpdateBidStrategyRequest.md)
 - [Zernio::UpdateBillingDetailsRequest](docs/UpdateBillingDetailsRequest.md)
 - [Zernio::UpdateBillingDetailsRequestAddress](docs/UpdateBillingDetailsRequestAddress.md)
 - [Zernio::UpdateBillingDetailsRequestTaxId](docs/UpdateBillingDetailsRequestTaxId.md)
 - [Zernio::UpdateBlogArticleRequest](docs/UpdateBlogArticleRequest.md)
 - [Zernio::UpdateBlogArticleRequestImage](docs/UpdateBlogArticleRequestImage.md)
 - [Zernio::UpdateBlogRequest](docs/UpdateBlogRequest.md)
 - [Zernio::UpdateBlueskySettingsRequest](docs/UpdateBlueskySettingsRequest.md)
 - [Zernio::UpdateBrandedCallingIdentityRequest](docs/UpdateBrandedCallingIdentityRequest.md)
 - [Zernio::UpdateBrandedCallingIdentityRequestReviewAnswersValue](docs/UpdateBrandedCallingIdentityRequestReviewAnswersValue.md)
 - [Zernio::UpdateBroadcast200Response](docs/UpdateBroadcast200Response.md)
 - [Zernio::UpdateBroadcast200ResponseBroadcast](docs/UpdateBroadcast200ResponseBroadcast.md)
 - [Zernio::UpdateBroadcastRequest](docs/UpdateBroadcastRequest.md)
 - [Zernio::UpdateBroadcastRequestMessage](docs/UpdateBroadcastRequestMessage.md)
 - [Zernio::UpdateBroadcastRequestTemplate](docs/UpdateBroadcastRequestTemplate.md)
 - [Zernio::UpdateBroadcastRequestTemplateVariableMappingValue](docs/UpdateBroadcastRequestTemplateVariableMappingValue.md)
 - [Zernio::UpdateBusinessAgentSettingsRequest](docs/UpdateBusinessAgentSettingsRequest.md)
 - [Zernio::UpdateBusinessAgentSettingsRequestFollowup](docs/UpdateBusinessAgentSettingsRequestFollowup.md)
 - [Zernio::UpdateBusinessAgentSettingsRequestHandoff](docs/UpdateBusinessAgentSettingsRequestHandoff.md)
 - [Zernio::UpdateCalendarEventRequest](docs/UpdateCalendarEventRequest.md)
 - [Zernio::UpdateCampaignAdSchedule200Response](docs/UpdateCampaignAdSchedule200Response.md)
 - [Zernio::UpdateCampaignAdScheduleRequest](docs/UpdateCampaignAdScheduleRequest.md)
 - [Zernio::UpdateCampaignAdScheduleRequestScheduleInner](docs/UpdateCampaignAdScheduleRequestScheduleInner.md)
 - [Zernio::UpdateCampaignAssets200Response](docs/UpdateCampaignAssets200Response.md)
 - [Zernio::UpdateCampaignAssetsRequest](docs/UpdateCampaignAssetsRequest.md)
 - [Zernio::UpdateCampaignConversionGoals200Response](docs/UpdateCampaignConversionGoals200Response.md)
 - [Zernio::UpdateCampaignConversionGoalsRequest](docs/UpdateCampaignConversionGoalsRequest.md)
 - [Zernio::UpdateCampaignTargeting200Response](docs/UpdateCampaignTargeting200Response.md)
 - [Zernio::UpdateCampaignTargeting200ResponseDevicesInner](docs/UpdateCampaignTargeting200ResponseDevicesInner.md)
 - [Zernio::UpdateCampaignTargeting200ResponseExcludedLocationsInner](docs/UpdateCampaignTargeting200ResponseExcludedLocationsInner.md)
 - [Zernio::UpdateCampaignTargeting200ResponseLanguagesInner](docs/UpdateCampaignTargeting200ResponseLanguagesInner.md)
 - [Zernio::UpdateCampaignTargeting200ResponseLocationsInner](docs/UpdateCampaignTargeting200ResponseLocationsInner.md)
 - [Zernio::UpdateCampaignTargetingRequest](docs/UpdateCampaignTargetingRequest.md)
 - [Zernio::UpdateCampaignTargetingRequestTargeting](docs/UpdateCampaignTargetingRequestTargeting.md)
 - [Zernio::UpdateCampaignTargetingRequestTargetingDevicesInner](docs/UpdateCampaignTargetingRequestTargetingDevicesInner.md)
 - [Zernio::UpdateCampaignTargetingRequestTargetingDevicesInnerOneOf](docs/UpdateCampaignTargetingRequestTargetingDevicesInnerOneOf.md)
 - [Zernio::UpdateCampaignTargetingRequestTargetingExcludedLocations](docs/UpdateCampaignTargetingRequestTargetingExcludedLocations.md)
 - [Zernio::UpdateCampaignTargetingRequestTargetingExcludedLocationsOneOf](docs/UpdateCampaignTargetingRequestTargetingExcludedLocationsOneOf.md)
 - [Zernio::UpdateCampaignTargetingRequestTargetingLocations](docs/UpdateCampaignTargetingRequestTargetingLocations.md)
 - [Zernio::UpdateCampaignTargetingRequestTargetingLocationsOneOf](docs/UpdateCampaignTargetingRequestTargetingLocationsOneOf.md)
 - [Zernio::UpdateCampaignTargetingRequestTargetingLocationsOneOfRegionsInner](docs/UpdateCampaignTargetingRequestTargetingLocationsOneOfRegionsInner.md)
 - [Zernio::UpdateCampaignTargetingRequestTargetingLocationsOneOfRegionsInnerOneOf](docs/UpdateCampaignTargetingRequestTargetingLocationsOneOfRegionsInnerOneOf.md)
 - [Zernio::UpdateChargebeeSettingsRequest](docs/UpdateChargebeeSettingsRequest.md)
 - [Zernio::UpdateCommentAutomation200Response](docs/UpdateCommentAutomation200Response.md)
 - [Zernio::UpdateCommentAutomation200ResponseAutomation](docs/UpdateCommentAutomation200ResponseAutomation.md)
 - [Zernio::UpdateCommentAutomationRequest](docs/UpdateCommentAutomationRequest.md)
 - [Zernio::UpdateCommerceCollectionRequest](docs/UpdateCommerceCollectionRequest.md)
 - [Zernio::UpdateCommerceDiscountRequest](docs/UpdateCommerceDiscountRequest.md)
 - [Zernio::UpdateCommerceMenuRequest](docs/UpdateCommerceMenuRequest.md)
 - [Zernio::UpdateCommerceMetaobjectRequest](docs/UpdateCommerceMetaobjectRequest.md)
 - [Zernio::UpdateCommerceOrderRequest](docs/UpdateCommerceOrderRequest.md)
 - [Zernio::UpdateCommerceOrderRequestShippingAddress](docs/UpdateCommerceOrderRequestShippingAddress.md)
 - [Zernio::UpdateCommercePageRequest](docs/UpdateCommercePageRequest.md)
 - [Zernio::UpdateCommerceProductPricesRequest](docs/UpdateCommerceProductPricesRequest.md)
 - [Zernio::UpdateCommerceProductPricesRequestVariantsInner](docs/UpdateCommerceProductPricesRequestVariantsInner.md)
 - [Zernio::UpdateCommerceProductPricesRequestVariantsInnerPrice](docs/UpdateCommerceProductPricesRequestVariantsInnerPrice.md)
 - [Zernio::UpdateCommerceProductRequest](docs/UpdateCommerceProductRequest.md)
 - [Zernio::UpdateCommerceRedirectRequest](docs/UpdateCommerceRedirectRequest.md)
 - [Zernio::UpdateConnectCustomDomainRequest](docs/UpdateConnectCustomDomainRequest.md)
 - [Zernio::UpdateConnectWelcomeScreenRequest](docs/UpdateConnectWelcomeScreenRequest.md)
 - [Zernio::UpdateContact200Response](docs/UpdateContact200Response.md)
 - [Zernio::UpdateContact200ResponseContact](docs/UpdateContact200ResponseContact.md)
 - [Zernio::UpdateContactRequest](docs/UpdateContactRequest.md)
 - [Zernio::UpdateContentRetentionRequest](docs/UpdateContentRetentionRequest.md)
 - [Zernio::UpdateConversionAction200Response](docs/UpdateConversionAction200Response.md)
 - [Zernio::UpdateConversionAction200ResponseAction](docs/UpdateConversionAction200ResponseAction.md)
 - [Zernio::UpdateConversionActionRequest](docs/UpdateConversionActionRequest.md)
 - [Zernio::UpdateConversionDestinationRequest](docs/UpdateConversionDestinationRequest.md)
 - [Zernio::UpdateCreatorCampaignRequest](docs/UpdateCreatorCampaignRequest.md)
 - [Zernio::UpdateCrmDealRequest](docs/UpdateCrmDealRequest.md)
 - [Zernio::UpdateCustomConversionGoal200Response](docs/UpdateCustomConversionGoal200Response.md)
 - [Zernio::UpdateCustomConversionGoalRequest](docs/UpdateCustomConversionGoalRequest.md)
 - [Zernio::UpdateCustomField200Response](docs/UpdateCustomField200Response.md)
 - [Zernio::UpdateCustomField200ResponseField](docs/UpdateCustomField200ResponseField.md)
 - [Zernio::UpdateCustomFieldRequest](docs/UpdateCustomFieldRequest.md)
 - [Zernio::UpdateDiscordScheduledEventRequest](docs/UpdateDiscordScheduledEventRequest.md)
 - [Zernio::UpdateDiscordSettings200Response](docs/UpdateDiscordSettings200Response.md)
 - [Zernio::UpdateDiscordSettings200ResponseAccount](docs/UpdateDiscordSettings200ResponseAccount.md)
 - [Zernio::UpdateDiscordSettingsRequest](docs/UpdateDiscordSettingsRequest.md)
 - [Zernio::UpdateEmailDraftRequest](docs/UpdateEmailDraftRequest.md)
 - [Zernio::UpdateEmailSignatureRequest](docs/UpdateEmailSignatureRequest.md)
 - [Zernio::UpdateEmailThread200Response](docs/UpdateEmailThread200Response.md)
 - [Zernio::UpdateFacebookPage200Response](docs/UpdateFacebookPage200Response.md)
 - [Zernio::UpdateFacebookPageImagesRequest](docs/UpdateFacebookPageImagesRequest.md)
 - [Zernio::UpdateFacebookPageInfoRequest](docs/UpdateFacebookPageInfoRequest.md)
 - [Zernio::UpdateFacebookPageRequest](docs/UpdateFacebookPageRequest.md)
 - [Zernio::UpdateFileRequest](docs/UpdateFileRequest.md)
 - [Zernio::UpdateForwardingRuleRequest](docs/UpdateForwardingRuleRequest.md)
 - [Zernio::UpdateGmbLocation200Response](docs/UpdateGmbLocation200Response.md)
 - [Zernio::UpdateGmbLocationRequest](docs/UpdateGmbLocationRequest.md)
 - [Zernio::UpdateGohighlevelSettings200Response](docs/UpdateGohighlevelSettings200Response.md)
 - [Zernio::UpdateGohighlevelSettingsRequest](docs/UpdateGohighlevelSettingsRequest.md)
 - [Zernio::UpdateGoogleAssetGroup200Response](docs/UpdateGoogleAssetGroup200Response.md)
 - [Zernio::UpdateGoogleAssetGroupRequest](docs/UpdateGoogleAssetGroupRequest.md)
 - [Zernio::UpdateGoogleBusinessAttributes200Response](docs/UpdateGoogleBusinessAttributes200Response.md)
 - [Zernio::UpdateGoogleBusinessAttributesRequest](docs/UpdateGoogleBusinessAttributesRequest.md)
 - [Zernio::UpdateGoogleBusinessAttributesRequestAttributesInner](docs/UpdateGoogleBusinessAttributesRequestAttributesInner.md)
 - [Zernio::UpdateGoogleBusinessAttributesRequestAttributesInnerUriValuesInner](docs/UpdateGoogleBusinessAttributesRequestAttributesInnerUriValuesInner.md)
 - [Zernio::UpdateGoogleBusinessFoodMenus200Response](docs/UpdateGoogleBusinessFoodMenus200Response.md)
 - [Zernio::UpdateGoogleBusinessFoodMenusRequest](docs/UpdateGoogleBusinessFoodMenusRequest.md)
 - [Zernio::UpdateGoogleBusinessLocationDetails200Response](docs/UpdateGoogleBusinessLocationDetails200Response.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequest](docs/UpdateGoogleBusinessLocationDetailsRequest.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequestAdWordsLocationExtensions](docs/UpdateGoogleBusinessLocationDetailsRequestAdWordsLocationExtensions.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequestCategories](docs/UpdateGoogleBusinessLocationDetailsRequestCategories.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequestCategoriesAdditionalCategoriesInner](docs/UpdateGoogleBusinessLocationDetailsRequestCategoriesAdditionalCategoriesInner.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequestCategoriesPrimaryCategory](docs/UpdateGoogleBusinessLocationDetailsRequestCategoriesPrimaryCategory.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequestLatlng](docs/UpdateGoogleBusinessLocationDetailsRequestLatlng.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequestMoreHoursInner](docs/UpdateGoogleBusinessLocationDetailsRequestMoreHoursInner.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequestOpenInfo](docs/UpdateGoogleBusinessLocationDetailsRequestOpenInfo.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequestProfile](docs/UpdateGoogleBusinessLocationDetailsRequestProfile.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequestRegularHours](docs/UpdateGoogleBusinessLocationDetailsRequestRegularHours.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequestRegularHoursPeriodsInner](docs/UpdateGoogleBusinessLocationDetailsRequestRegularHoursPeriodsInner.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequestServiceArea](docs/UpdateGoogleBusinessLocationDetailsRequestServiceArea.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequestServiceAreaPlaces](docs/UpdateGoogleBusinessLocationDetailsRequestServiceAreaPlaces.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequestServiceAreaPlacesPlaceInfosInner](docs/UpdateGoogleBusinessLocationDetailsRequestServiceAreaPlacesPlaceInfosInner.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequestServiceItemsInner](docs/UpdateGoogleBusinessLocationDetailsRequestServiceItemsInner.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequestServiceItemsInnerFreeFormServiceItem](docs/UpdateGoogleBusinessLocationDetailsRequestServiceItemsInnerFreeFormServiceItem.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequestServiceItemsInnerPrice](docs/UpdateGoogleBusinessLocationDetailsRequestServiceItemsInnerPrice.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequestServiceItemsInnerStructuredServiceItem](docs/UpdateGoogleBusinessLocationDetailsRequestServiceItemsInnerStructuredServiceItem.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequestSpecialHours](docs/UpdateGoogleBusinessLocationDetailsRequestSpecialHours.md)
 - [Zernio::UpdateGoogleBusinessLocationDetailsRequestStorefrontAddress](docs/UpdateGoogleBusinessLocationDetailsRequestStorefrontAddress.md)
 - [Zernio::UpdateGoogleBusinessPlaceAction200Response](docs/UpdateGoogleBusinessPlaceAction200Response.md)
 - [Zernio::UpdateGoogleBusinessPlaceActionRequest](docs/UpdateGoogleBusinessPlaceActionRequest.md)
 - [Zernio::UpdateGoogleBusinessServices200Response](docs/UpdateGoogleBusinessServices200Response.md)
 - [Zernio::UpdateGoogleBusinessServicesRequest](docs/UpdateGoogleBusinessServicesRequest.md)
 - [Zernio::UpdateGoogleBusinessServicesRequestServiceItemsInner](docs/UpdateGoogleBusinessServicesRequestServiceItemsInner.md)
 - [Zernio::UpdateGoogleBusinessServicesRequestServiceItemsInnerFreeFormServiceItem](docs/UpdateGoogleBusinessServicesRequestServiceItemsInnerFreeFormServiceItem.md)
 - [Zernio::UpdateGoogleBusinessServicesRequestServiceItemsInnerFreeFormServiceItemLabel](docs/UpdateGoogleBusinessServicesRequestServiceItemsInnerFreeFormServiceItemLabel.md)
 - [Zernio::UpdateGoogleBusinessServicesRequestServiceItemsInnerPrice](docs/UpdateGoogleBusinessServicesRequestServiceItemsInnerPrice.md)
 - [Zernio::UpdateGoogleBusinessServicesRequestServiceItemsInnerStructuredServiceItem](docs/UpdateGoogleBusinessServicesRequestServiceItemsInnerStructuredServiceItem.md)
 - [Zernio::UpdateHubSpotSettings200Response](docs/UpdateHubSpotSettings200Response.md)
 - [Zernio::UpdateHubSpotSettingsRequest](docs/UpdateHubSpotSettingsRequest.md)
 - [Zernio::UpdateHubSpotSettingsRequestQualifiedLeads](docs/UpdateHubSpotSettingsRequestQualifiedLeads.md)
 - [Zernio::UpdateImessageGroup200Response](docs/UpdateImessageGroup200Response.md)
 - [Zernio::UpdateImessageGroupRequest](docs/UpdateImessageGroupRequest.md)
 - [Zernio::UpdateImessageSenderRequest](docs/UpdateImessageSenderRequest.md)
 - [Zernio::UpdateImessageSenderRequestContact](docs/UpdateImessageSenderRequestContact.md)
 - [Zernio::UpdateInboxConversation200Response](docs/UpdateInboxConversation200Response.md)
 - [Zernio::UpdateInboxConversation200ResponseData](docs/UpdateInboxConversation200ResponseData.md)
 - [Zernio::UpdateInboxConversationRequest](docs/UpdateInboxConversationRequest.md)
 - [Zernio::UpdateLead200Response](docs/UpdateLead200Response.md)
 - [Zernio::UpdateLeadRequest](docs/UpdateLeadRequest.md)
 - [Zernio::UpdateLinkedInOrganization200Response](docs/UpdateLinkedInOrganization200Response.md)
 - [Zernio::UpdateLinkedInOrganizationRequest](docs/UpdateLinkedInOrganizationRequest.md)
 - [Zernio::UpdateManagedAdsEnrollment200Response](docs/UpdateManagedAdsEnrollment200Response.md)
 - [Zernio::UpdateManagedAdsEnrollmentRequest](docs/UpdateManagedAdsEnrollmentRequest.md)
 - [Zernio::UpdateOAuthAppRequest](docs/UpdateOAuthAppRequest.md)
 - [Zernio::UpdateOrgConnectionRequest](docs/UpdateOrgConnectionRequest.md)
 - [Zernio::UpdatePaddleSettings200Response](docs/UpdatePaddleSettings200Response.md)
 - [Zernio::UpdatePaddleSettingsRequest](docs/UpdatePaddleSettingsRequest.md)
 - [Zernio::UpdatePinterestBoardsRequest](docs/UpdatePinterestBoardsRequest.md)
 - [Zernio::UpdatePostMetadata200Response](docs/UpdatePostMetadata200Response.md)
 - [Zernio::UpdatePostMetadataRequest](docs/UpdatePostMetadataRequest.md)
 - [Zernio::UpdatePostRequest](docs/UpdatePostRequest.md)
 - [Zernio::UpdatePostRequestPlatformsInner](docs/UpdatePostRequestPlatformsInner.md)
 - [Zernio::UpdateProductRequest](docs/UpdateProductRequest.md)
 - [Zernio::UpdateProductRequestSeo](docs/UpdateProductRequestSeo.md)
 - [Zernio::UpdateProductRequestVariantsInner](docs/UpdateProductRequestVariantsInner.md)
 - [Zernio::UpdateProductRequestVariantsInnerCompareAtPrice](docs/UpdateProductRequestVariantsInnerCompareAtPrice.md)
 - [Zernio::UpdateProductRequestVariantsInnerPrice](docs/UpdateProductRequestVariantsInnerPrice.md)
 - [Zernio::UpdateProfileRequest](docs/UpdateProfileRequest.md)
 - [Zernio::UpdateQueueSlotRequest](docs/UpdateQueueSlotRequest.md)
 - [Zernio::UpdateRcsAgentRequest](docs/UpdateRcsAgentRequest.md)
 - [Zernio::UpdateRedditSubredditsRequest](docs/UpdateRedditSubredditsRequest.md)
 - [Zernio::UpdateSalesforceSettings200Response](docs/UpdateSalesforceSettings200Response.md)
 - [Zernio::UpdateSalesforceSettingsRequest](docs/UpdateSalesforceSettingsRequest.md)
 - [Zernio::UpdateSequence200Response](docs/UpdateSequence200Response.md)
 - [Zernio::UpdateSequence200ResponseSequence](docs/UpdateSequence200ResponseSequence.md)
 - [Zernio::UpdateSequenceRequest](docs/UpdateSequenceRequest.md)
 - [Zernio::UpdateSequenceRequestStepsInner](docs/UpdateSequenceRequestStepsInner.md)
 - [Zernio::UpdateSequenceRequestStepsInnerTemplate](docs/UpdateSequenceRequestStepsInnerTemplate.md)
 - [Zernio::UpdateSlackSettingsRequest](docs/UpdateSlackSettingsRequest.md)
 - [Zernio::UpdateStoreSettings200Response](docs/UpdateStoreSettings200Response.md)
 - [Zernio::UpdateStoreSettingsRequest](docs/UpdateStoreSettingsRequest.md)
 - [Zernio::UpdateStripeSettings200Response](docs/UpdateStripeSettings200Response.md)
 - [Zernio::UpdateStripeSettingsRequest](docs/UpdateStripeSettingsRequest.md)
 - [Zernio::UpdateTrackingLinkRequest](docs/UpdateTrackingLinkRequest.md)
 - [Zernio::UpdateTrackingSiteRequest](docs/UpdateTrackingSiteRequest.md)
 - [Zernio::UpdateTrackingSiteRequestCustomEventsInner](docs/UpdateTrackingSiteRequestCustomEventsInner.md)
 - [Zernio::UpdateTrackingTagRequest](docs/UpdateTrackingTagRequest.md)
 - [Zernio::UpdateValueRuleSet200Response](docs/UpdateValueRuleSet200Response.md)
 - [Zernio::UpdateValueRuleSetRequest](docs/UpdateValueRuleSetRequest.md)
 - [Zernio::UpdateWebhookSettings200Response](docs/UpdateWebhookSettings200Response.md)
 - [Zernio::UpdateWebhookSettingsRequest](docs/UpdateWebhookSettingsRequest.md)
 - [Zernio::UpdateWhatsAppBusinessProfileRequest](docs/UpdateWhatsAppBusinessProfileRequest.md)
 - [Zernio::UpdateWhatsAppCallingLegacyRequest](docs/UpdateWhatsAppCallingLegacyRequest.md)
 - [Zernio::UpdateWhatsAppCommerceSettingsRequest](docs/UpdateWhatsAppCommerceSettingsRequest.md)
 - [Zernio::UpdateWhatsAppDisplayName200Response](docs/UpdateWhatsAppDisplayName200Response.md)
 - [Zernio::UpdateWhatsAppDisplayName200ResponseDisplayName](docs/UpdateWhatsAppDisplayName200ResponseDisplayName.md)
 - [Zernio::UpdateWhatsAppDisplayNameRequest](docs/UpdateWhatsAppDisplayNameRequest.md)
 - [Zernio::UpdateWhatsAppFlowRequest](docs/UpdateWhatsAppFlowRequest.md)
 - [Zernio::UpdateWhatsAppGroupChatRequest](docs/UpdateWhatsAppGroupChatRequest.md)
 - [Zernio::UpdateWhatsAppTemplate200Response](docs/UpdateWhatsAppTemplate200Response.md)
 - [Zernio::UpdateWhatsAppTemplate200ResponseTemplate](docs/UpdateWhatsAppTemplate200ResponseTemplate.md)
 - [Zernio::UpdateWhatsAppTemplateById200Response](docs/UpdateWhatsAppTemplateById200Response.md)
 - [Zernio::UpdateWhatsAppTemplateById200ResponseTemplate](docs/UpdateWhatsAppTemplateById200ResponseTemplate.md)
 - [Zernio::UpdateWhatsAppTemplateByIdRequest](docs/UpdateWhatsAppTemplateByIdRequest.md)
 - [Zernio::UpdateWhatsAppTemplateRequest](docs/UpdateWhatsAppTemplateRequest.md)
 - [Zernio::UpdateWhopSettingsRequest](docs/UpdateWhopSettingsRequest.md)
 - [Zernio::UpdateWorkflow200Response](docs/UpdateWorkflow200Response.md)
 - [Zernio::UpdateWorkflow200ResponseWorkflow](docs/UpdateWorkflow200ResponseWorkflow.md)
 - [Zernio::UpdateWorkflowRequest](docs/UpdateWorkflowRequest.md)
 - [Zernio::UpdateWorkspaceRequest](docs/UpdateWorkspaceRequest.md)
 - [Zernio::UpdateYoutubeDefaultPlaylist200Response](docs/UpdateYoutubeDefaultPlaylist200Response.md)
 - [Zernio::UpdateYoutubeDefaultPlaylistRequest](docs/UpdateYoutubeDefaultPlaylistRequest.md)
 - [Zernio::UploadAdImage201Response](docs/UploadAdImage201Response.md)
 - [Zernio::UploadAdImage201ResponseImage](docs/UploadAdImage201ResponseImage.md)
 - [Zernio::UploadAdImageRequest](docs/UploadAdImageRequest.md)
 - [Zernio::UploadAdVideo201Response](docs/UploadAdVideo201Response.md)
 - [Zernio::UploadAdVideo201ResponseVideo](docs/UploadAdVideo201ResponseVideo.md)
 - [Zernio::UploadAdVideo202Response](docs/UploadAdVideo202Response.md)
 - [Zernio::UploadAdVideo202ResponseVideo](docs/UploadAdVideo202ResponseVideo.md)
 - [Zernio::UploadAdVideoRequest](docs/UploadAdVideoRequest.md)
 - [Zernio::UploadBusinessAgentFileRequest](docs/UploadBusinessAgentFileRequest.md)
 - [Zernio::UploadCampaignResults202Response](docs/UploadCampaignResults202Response.md)
 - [Zernio::UploadCampaignResultsRequest](docs/UploadCampaignResultsRequest.md)
 - [Zernio::UploadCampaignResultsRequestRowsInner](docs/UploadCampaignResultsRequestRowsInner.md)
 - [Zernio::UploadFile201Response](docs/UploadFile201Response.md)
 - [Zernio::UploadFileRequest](docs/UploadFileRequest.md)
 - [Zernio::UploadMediaDirect200Response](docs/UploadMediaDirect200Response.md)
 - [Zernio::UploadPhoneNumberKycDocument200Response](docs/UploadPhoneNumberKycDocument200Response.md)
 - [Zernio::UploadPhoneNumberPortInDocument200Response](docs/UploadPhoneNumberPortInDocument200Response.md)
 - [Zernio::UploadSmsOptInProofFile200Response](docs/UploadSmsOptInProofFile200Response.md)
 - [Zernio::UploadTokenResponse](docs/UploadTokenResponse.md)
 - [Zernio::UploadTokenStatusResponse](docs/UploadTokenStatusResponse.md)
 - [Zernio::UploadWhatsAppFlowJson200Response](docs/UploadWhatsAppFlowJson200Response.md)
 - [Zernio::UploadWhatsAppFlowJson200ResponseValidationErrorsInner](docs/UploadWhatsAppFlowJson200ResponseValidationErrorsInner.md)
 - [Zernio::UploadWhatsAppFlowJsonRequest](docs/UploadWhatsAppFlowJsonRequest.md)
 - [Zernio::UploadWhatsAppFlowJsonRequestFlowJson](docs/UploadWhatsAppFlowJsonRequestFlowJson.md)
 - [Zernio::UploadWhatsAppProfilePhotoRequest1](docs/UploadWhatsAppProfilePhotoRequest1.md)
 - [Zernio::UploadedFile](docs/UploadedFile.md)
 - [Zernio::UploadedOrDerivedAudience](docs/UploadedOrDerivedAudience.md)
 - [Zernio::UploadedOrDerivedAudienceCompaniesInner](docs/UploadedOrDerivedAudienceCompaniesInner.md)
 - [Zernio::UploadedOrDerivedAudienceMatchRulesInner](docs/UploadedOrDerivedAudienceMatchRulesInner.md)
 - [Zernio::UploadedOrDerivedAudienceRetentionDays](docs/UploadedOrDerivedAudienceRetentionDays.md)
 - [Zernio::UpsertCommerceMarketingActivity200Response](docs/UpsertCommerceMarketingActivity200Response.md)
 - [Zernio::UpsertCommerceMarketingActivity200ResponseMarketingActivity](docs/UpsertCommerceMarketingActivity200ResponseMarketingActivity.md)
 - [Zernio::UpsertCommerceMarketingActivityRequest](docs/UpsertCommerceMarketingActivityRequest.md)
 - [Zernio::UpsertCommerceMarketingActivityRequestBudget](docs/UpsertCommerceMarketingActivityRequestBudget.md)
 - [Zernio::UpsertCommerceMarketingActivityRequestUtm](docs/UpsertCommerceMarketingActivityRequestUtm.md)
 - [Zernio::UsageAttributionGroup](docs/UsageAttributionGroup.md)
 - [Zernio::UsageAttributionSlice](docs/UsageAttributionSlice.md)
 - [Zernio::UsageAttributionSliceByProduct](docs/UsageAttributionSliceByProduct.md)
 - [Zernio::UsageMetering](docs/UsageMetering.md)
 - [Zernio::UsageMeteringAttribution](docs/UsageMeteringAttribution.md)
 - [Zernio::UsageMeteringCallUsage](docs/UsageMeteringCallUsage.md)
 - [Zernio::UsageMeteringCallUsageWhatsapp](docs/UsageMeteringCallUsageWhatsapp.md)
 - [Zernio::UsageMeteringDaysInner](docs/UsageMeteringDaysInner.md)
 - [Zernio::UsageMeteringLineItemsInner](docs/UsageMeteringLineItemsInner.md)
 - [Zernio::UsageMeteringPeaks](docs/UsageMeteringPeaks.md)
 - [Zernio::UsageMeteringPeriod](docs/UsageMeteringPeriod.md)
 - [Zernio::UsageMeteringScope](docs/UsageMeteringScope.md)
 - [Zernio::UsageMeteringTax](docs/UsageMeteringTax.md)
 - [Zernio::UsageMeteringTotals](docs/UsageMeteringTotals.md)
 - [Zernio::UsageProfileRef](docs/UsageProfileRef.md)
 - [Zernio::UsageStats](docs/UsageStats.md)
 - [Zernio::UsageStatsLimits](docs/UsageStatsLimits.md)
 - [Zernio::UsageStatsProfile](docs/UsageStatsProfile.md)
 - [Zernio::UsageStatsProfileAllOfUsage](docs/UsageStatsProfileAllOfUsage.md)
 - [Zernio::UsageStatsProfilesInner](docs/UsageStatsProfilesInner.md)
 - [Zernio::UsageStatsProfilesInnerAllOfUsage](docs/UsageStatsProfilesInnerAllOfUsage.md)
 - [Zernio::UsageStatsSpend](docs/UsageStatsSpend.md)
 - [Zernio::UsageStatsUsage](docs/UsageStatsUsage.md)
 - [Zernio::UsageStatsUsageXApiCalls](docs/UsageStatsUsageXApiCalls.md)
 - [Zernio::User](docs/User.md)
 - [Zernio::UserGetResponse](docs/UserGetResponse.md)
 - [Zernio::UsersListResponse](docs/UsersListResponse.md)
 - [Zernio::ValidateMedia200Response](docs/ValidateMedia200Response.md)
 - [Zernio::ValidateMedia200ResponsePlatformLimitsValue](docs/ValidateMedia200ResponsePlatformLimitsValue.md)
 - [Zernio::ValidateMediaRequest](docs/ValidateMediaRequest.md)
 - [Zernio::ValidatePhoneNumberKycAddress200Response](docs/ValidatePhoneNumberKycAddress200Response.md)
 - [Zernio::ValidatePhoneNumberKycAddress400Response](docs/ValidatePhoneNumberKycAddress400Response.md)
 - [Zernio::ValidatePhoneNumberKycAddress400ResponseDetails](docs/ValidatePhoneNumberKycAddress400ResponseDetails.md)
 - [Zernio::ValidatePhoneNumberKycAddress400ResponseDetailsAddressSuggestionsInner](docs/ValidatePhoneNumberKycAddress400ResponseDetailsAddressSuggestionsInner.md)
 - [Zernio::ValidatePhoneNumberKycAddressRequest](docs/ValidatePhoneNumberKycAddressRequest.md)
 - [Zernio::ValidatePost200Response](docs/ValidatePost200Response.md)
 - [Zernio::ValidatePost200ResponseOneOf](docs/ValidatePost200ResponseOneOf.md)
 - [Zernio::ValidatePost200ResponseOneOf1](docs/ValidatePost200ResponseOneOf1.md)
 - [Zernio::ValidatePost200ResponseOneOf1ErrorsInner](docs/ValidatePost200ResponseOneOf1ErrorsInner.md)
 - [Zernio::ValidatePost200ResponseOneOfWarningsInner](docs/ValidatePost200ResponseOneOfWarningsInner.md)
 - [Zernio::ValidatePostLength200Response](docs/ValidatePostLength200Response.md)
 - [Zernio::ValidatePostLength200ResponsePlatformsValue](docs/ValidatePostLength200ResponsePlatformsValue.md)
 - [Zernio::ValidatePostLengthRequest](docs/ValidatePostLengthRequest.md)
 - [Zernio::ValidatePostRequest](docs/ValidatePostRequest.md)
 - [Zernio::ValidatePostRequestPlatformsInner](docs/ValidatePostRequestPlatformsInner.md)
 - [Zernio::ValidateSubreddit200Response](docs/ValidateSubreddit200Response.md)
 - [Zernio::ValidateSubreddit200ResponseOneOf](docs/ValidateSubreddit200ResponseOneOf.md)
 - [Zernio::ValidateSubreddit200ResponseOneOf1](docs/ValidateSubreddit200ResponseOneOf1.md)
 - [Zernio::ValidateSubreddit200ResponseOneOfSubreddit](docs/ValidateSubreddit200ResponseOneOfSubreddit.md)
 - [Zernio::ValueRule](docs/ValueRule.md)
 - [Zernio::ValueRuleCriterion](docs/ValueRuleCriterion.md)
 - [Zernio::ValueRuleSet](docs/ValueRuleSet.md)
 - [Zernio::Verification](docs/Verification.md)
 - [Zernio::VerifyCredential200Response](docs/VerifyCredential200Response.md)
 - [Zernio::VerifyGohighlevelFunnelTrackingRequest](docs/VerifyGohighlevelFunnelTrackingRequest.md)
 - [Zernio::VerifyManagedAdsContactEmail200Response](docs/VerifyManagedAdsContactEmail200Response.md)
 - [Zernio::VerifyOrgConnectionRequest](docs/VerifyOrgConnectionRequest.md)
 - [Zernio::VerifySmsRegistrationOtp200Response](docs/VerifySmsRegistrationOtp200Response.md)
 - [Zernio::VerifySmsRegistrationOtpRequest](docs/VerifySmsRegistrationOtpRequest.md)
 - [Zernio::VerifyWhatsAppCallerIdRequest](docs/VerifyWhatsAppCallerIdRequest.md)
 - [Zernio::VerifyWhatsAppNumber200Response](docs/VerifyWhatsAppNumber200Response.md)
 - [Zernio::VerifyWhatsAppNumberRequest](docs/VerifyWhatsAppNumberRequest.md)
 - [Zernio::VoiceCallLineRates](docs/VoiceCallLineRates.md)
 - [Zernio::VoiceCallLineRatesNetworksInner](docs/VoiceCallLineRatesNetworksInner.md)
 - [Zernio::VoteRedditThingRequest](docs/VoteRedditThingRequest.md)
 - [Zernio::Webhook](docs/Webhook.md)
 - [Zernio::WebhookAdsAccount](docs/WebhookAdsAccount.md)
 - [Zernio::WebhookAdsSyncAccount](docs/WebhookAdsSyncAccount.md)
 - [Zernio::WebhookAdsSyncAdAccount](docs/WebhookAdsSyncAdAccount.md)
 - [Zernio::WebhookAutomationRef](docs/WebhookAutomationRef.md)
 - [Zernio::WebhookBlogArticle](docs/WebhookBlogArticle.md)
 - [Zernio::WebhookEmailTrackedMessage](docs/WebhookEmailTrackedMessage.md)
 - [Zernio::WebhookLog](docs/WebhookLog.md)
 - [Zernio::WebhookPayloadAccountAdsInitialSyncCompleted](docs/WebhookPayloadAccountAdsInitialSyncCompleted.md)
 - [Zernio::WebhookPayloadAccountAdsInitialSyncCompletedAccount](docs/WebhookPayloadAccountAdsInitialSyncCompletedAccount.md)
 - [Zernio::WebhookPayloadAccountAdsInitialSyncCompletedSync](docs/WebhookPayloadAccountAdsInitialSyncCompletedSync.md)
 - [Zernio::WebhookPayloadAccountAdsSyncFailed](docs/WebhookPayloadAccountAdsSyncFailed.md)
 - [Zernio::WebhookPayloadAccountAdsSyncFailedSync](docs/WebhookPayloadAccountAdsSyncFailedSync.md)
 - [Zernio::WebhookPayloadAccountAdsSyncRecovered](docs/WebhookPayloadAccountAdsSyncRecovered.md)
 - [Zernio::WebhookPayloadAccountAdsSyncRecoveredSync](docs/WebhookPayloadAccountAdsSyncRecoveredSync.md)
 - [Zernio::WebhookPayloadAccountConnected](docs/WebhookPayloadAccountConnected.md)
 - [Zernio::WebhookPayloadAccountConnectedAccount](docs/WebhookPayloadAccountConnectedAccount.md)
 - [Zernio::WebhookPayloadAccountDisconnected](docs/WebhookPayloadAccountDisconnected.md)
 - [Zernio::WebhookPayloadAccountDisconnectedAccount](docs/WebhookPayloadAccountDisconnectedAccount.md)
 - [Zernio::WebhookPayloadAccountPermissionsChanged](docs/WebhookPayloadAccountPermissionsChanged.md)
 - [Zernio::WebhookPayloadAccountPermissionsChangedAccount](docs/WebhookPayloadAccountPermissionsChangedAccount.md)
 - [Zernio::WebhookPayloadAccountPrivacyRequest](docs/WebhookPayloadAccountPrivacyRequest.md)
 - [Zernio::WebhookPayloadAccountPrivacyRequestAccount](docs/WebhookPayloadAccountPrivacyRequestAccount.md)
 - [Zernio::WebhookPayloadAccountPrivacyRequestPrivacyRequest](docs/WebhookPayloadAccountPrivacyRequestPrivacyRequest.md)
 - [Zernio::WebhookPayloadAccountPrivacyRequestPrivacyRequestCustomer](docs/WebhookPayloadAccountPrivacyRequestPrivacyRequestCustomer.md)
 - [Zernio::WebhookPayloadAccountRateLimited](docs/WebhookPayloadAccountRateLimited.md)
 - [Zernio::WebhookPayloadAccountRateLimitedAccount](docs/WebhookPayloadAccountRateLimitedAccount.md)
 - [Zernio::WebhookPayloadAccountRecovered](docs/WebhookPayloadAccountRecovered.md)
 - [Zernio::WebhookPayloadAccountRecoveredRecovery](docs/WebhookPayloadAccountRecoveredRecovery.md)
 - [Zernio::WebhookPayloadAccountRestricted](docs/WebhookPayloadAccountRestricted.md)
 - [Zernio::WebhookPayloadAccountRestrictedRestriction](docs/WebhookPayloadAccountRestrictedRestriction.md)
 - [Zernio::WebhookPayloadAccountRestrictedRestrictionPlatformError](docs/WebhookPayloadAccountRestrictedRestrictionPlatformError.md)
 - [Zernio::WebhookPayloadAdAccountStatusChanged](docs/WebhookPayloadAdAccountStatusChanged.md)
 - [Zernio::WebhookPayloadAdAccountStatusChangedAdAccount](docs/WebhookPayloadAdAccountStatusChangedAdAccount.md)
 - [Zernio::WebhookPayloadAdAccountStatusChangedStatus](docs/WebhookPayloadAdAccountStatusChangedStatus.md)
 - [Zernio::WebhookPayloadAdCreated](docs/WebhookPayloadAdCreated.md)
 - [Zernio::WebhookPayloadAdCreatedAdObject](docs/WebhookPayloadAdCreatedAdObject.md)
 - [Zernio::WebhookPayloadAdCreatedAdObjectAdSet](docs/WebhookPayloadAdCreatedAdObjectAdSet.md)
 - [Zernio::WebhookPayloadAdCreatedAdObjectCampaign](docs/WebhookPayloadAdCreatedAdObjectCampaign.md)
 - [Zernio::WebhookPayloadAdDeliveryIssue](docs/WebhookPayloadAdDeliveryIssue.md)
 - [Zernio::WebhookPayloadAdDeliveryIssueIssue](docs/WebhookPayloadAdDeliveryIssueIssue.md)
 - [Zernio::WebhookPayloadAdReview](docs/WebhookPayloadAdReview.md)
 - [Zernio::WebhookPayloadAdReviewAdObject](docs/WebhookPayloadAdReviewAdObject.md)
 - [Zernio::WebhookPayloadAdReviewReview](docs/WebhookPayloadAdReviewReview.md)
 - [Zernio::WebhookPayloadAdReviewReviewReasonsInner](docs/WebhookPayloadAdReviewReviewReasonsInner.md)
 - [Zernio::WebhookPayloadAdRuleTriggered](docs/WebhookPayloadAdRuleTriggered.md)
 - [Zernio::WebhookPayloadAdRuleTriggeredObjectsInner](docs/WebhookPayloadAdRuleTriggeredObjectsInner.md)
 - [Zernio::WebhookPayloadAdRuleTriggeredObjectsInnerActionsInner](docs/WebhookPayloadAdRuleTriggeredObjectsInnerActionsInner.md)
 - [Zernio::WebhookPayloadAdRuleTriggeredObjectsInnerConditionsInner](docs/WebhookPayloadAdRuleTriggeredObjectsInnerConditionsInner.md)
 - [Zernio::WebhookPayloadAdRuleTriggeredRule](docs/WebhookPayloadAdRuleTriggeredRule.md)
 - [Zernio::WebhookPayloadAdRuleTriggeredRun](docs/WebhookPayloadAdRuleTriggeredRun.md)
 - [Zernio::WebhookPayloadAdSetCreated](docs/WebhookPayloadAdSetCreated.md)
 - [Zernio::WebhookPayloadAdSetCreatedAdObject](docs/WebhookPayloadAdSetCreatedAdObject.md)
 - [Zernio::WebhookPayloadAdSetCreatedAdObjectCampaign](docs/WebhookPayloadAdSetCreatedAdObjectCampaign.md)
 - [Zernio::WebhookPayloadAdSetUpdated](docs/WebhookPayloadAdSetUpdated.md)
 - [Zernio::WebhookPayloadAdStatusChanged](docs/WebhookPayloadAdStatusChanged.md)
 - [Zernio::WebhookPayloadAdStatusChangedAccount](docs/WebhookPayloadAdStatusChangedAccount.md)
 - [Zernio::WebhookPayloadAdStatusChangedAdObject](docs/WebhookPayloadAdStatusChangedAdObject.md)
 - [Zernio::WebhookPayloadAdStatusChangedError](docs/WebhookPayloadAdStatusChangedError.md)
 - [Zernio::WebhookPayloadAdStatusChangedStatus](docs/WebhookPayloadAdStatusChangedStatus.md)
 - [Zernio::WebhookPayloadAdUpdated](docs/WebhookPayloadAdUpdated.md)
 - [Zernio::WebhookPayloadAdVideoProcessed](docs/WebhookPayloadAdVideoProcessed.md)
 - [Zernio::WebhookPayloadAdVideoProcessedAccount](docs/WebhookPayloadAdVideoProcessedAccount.md)
 - [Zernio::WebhookPayloadAdVideoProcessedVideo](docs/WebhookPayloadAdVideoProcessedVideo.md)
 - [Zernio::WebhookPayloadAnalyticsSynced](docs/WebhookPayloadAnalyticsSynced.md)
 - [Zernio::WebhookPayloadAnalyticsSyncedAccount](docs/WebhookPayloadAnalyticsSyncedAccount.md)
 - [Zernio::WebhookPayloadAnalyticsSyncedSync](docs/WebhookPayloadAnalyticsSyncedSync.md)
 - [Zernio::WebhookPayloadApiChangelogPublished](docs/WebhookPayloadApiChangelogPublished.md)
 - [Zernio::WebhookPayloadAutomationAction](docs/WebhookPayloadAutomationAction.md)
 - [Zernio::WebhookPayloadAutomationActionAction](docs/WebhookPayloadAutomationActionAction.md)
 - [Zernio::WebhookPayloadAutomationAlert](docs/WebhookPayloadAutomationAlert.md)
 - [Zernio::WebhookPayloadAutomationAlertAlert](docs/WebhookPayloadAutomationAlertAlert.md)
 - [Zernio::WebhookPayloadAutomationCheckCompleted](docs/WebhookPayloadAutomationCheckCompleted.md)
 - [Zernio::WebhookPayloadAutomationCheckCompletedCheck](docs/WebhookPayloadAutomationCheckCompletedCheck.md)
 - [Zernio::WebhookPayloadBalanceAutoRechargeFailed](docs/WebhookPayloadBalanceAutoRechargeFailed.md)
 - [Zernio::WebhookPayloadBalanceAutoRechargeFailedAutoRecharge](docs/WebhookPayloadBalanceAutoRechargeFailedAutoRecharge.md)
 - [Zernio::WebhookPayloadBalanceAutoRechargeFailedBalance](docs/WebhookPayloadBalanceAutoRechargeFailedBalance.md)
 - [Zernio::WebhookPayloadBalanceCharged](docs/WebhookPayloadBalanceCharged.md)
 - [Zernio::WebhookPayloadBalanceChargedBalance](docs/WebhookPayloadBalanceChargedBalance.md)
 - [Zernio::WebhookPayloadBalanceChargedTopup](docs/WebhookPayloadBalanceChargedTopup.md)
 - [Zernio::WebhookPayloadBalanceChargedTopupCard](docs/WebhookPayloadBalanceChargedTopupCard.md)
 - [Zernio::WebhookPayloadBalanceEmpty](docs/WebhookPayloadBalanceEmpty.md)
 - [Zernio::WebhookPayloadBalanceEmptyBalance](docs/WebhookPayloadBalanceEmptyBalance.md)
 - [Zernio::WebhookPayloadBalanceLow](docs/WebhookPayloadBalanceLow.md)
 - [Zernio::WebhookPayloadBalanceLowBalance](docs/WebhookPayloadBalanceLowBalance.md)
 - [Zernio::WebhookPayloadBillingPublishingBlocked](docs/WebhookPayloadBillingPublishingBlocked.md)
 - [Zernio::WebhookPayloadBillingPublishingBlockedBilling](docs/WebhookPayloadBillingPublishingBlockedBilling.md)
 - [Zernio::WebhookPayloadBillingPublishingUnblocked](docs/WebhookPayloadBillingPublishingUnblocked.md)
 - [Zernio::WebhookPayloadBillingPublishingUnblockedBilling](docs/WebhookPayloadBillingPublishingUnblockedBilling.md)
 - [Zernio::WebhookPayloadBlogArticleFailed](docs/WebhookPayloadBlogArticleFailed.md)
 - [Zernio::WebhookPayloadBlogArticleFailedFailure](docs/WebhookPayloadBlogArticleFailedFailure.md)
 - [Zernio::WebhookPayloadBlogArticlePublished](docs/WebhookPayloadBlogArticlePublished.md)
 - [Zernio::WebhookPayloadBlogArticlePublishedAccount](docs/WebhookPayloadBlogArticlePublishedAccount.md)
 - [Zernio::WebhookPayloadCalendarEvent](docs/WebhookPayloadCalendarEvent.md)
 - [Zernio::WebhookPayloadCalendarEventAccount](docs/WebhookPayloadCalendarEventAccount.md)
 - [Zernio::WebhookPayloadCalendarEventCalendarEvent](docs/WebhookPayloadCalendarEventCalendarEvent.md)
 - [Zernio::WebhookPayloadCallEnded](docs/WebhookPayloadCallEnded.md)
 - [Zernio::WebhookPayloadCallEndedCall](docs/WebhookPayloadCallEndedCall.md)
 - [Zernio::WebhookPayloadCallEndedCallBilling](docs/WebhookPayloadCallEndedCallBilling.md)
 - [Zernio::WebhookPayloadCallFailed](docs/WebhookPayloadCallFailed.md)
 - [Zernio::WebhookPayloadCallFailedCall](docs/WebhookPayloadCallFailedCall.md)
 - [Zernio::WebhookPayloadCallPermissionRequest](docs/WebhookPayloadCallPermissionRequest.md)
 - [Zernio::WebhookPayloadCallPermissionRequestPermission](docs/WebhookPayloadCallPermissionRequestPermission.md)
 - [Zernio::WebhookPayloadCallReceived](docs/WebhookPayloadCallReceived.md)
 - [Zernio::WebhookPayloadCallReceivedCall](docs/WebhookPayloadCallReceivedCall.md)
 - [Zernio::WebhookPayloadCallRecordingReady](docs/WebhookPayloadCallRecordingReady.md)
 - [Zernio::WebhookPayloadCallRecordingReadyCall](docs/WebhookPayloadCallRecordingReadyCall.md)
 - [Zernio::WebhookPayloadCallRecordingReadyRecording](docs/WebhookPayloadCallRecordingReadyRecording.md)
 - [Zernio::WebhookPayloadCallTranscriptSegment](docs/WebhookPayloadCallTranscriptSegment.md)
 - [Zernio::WebhookPayloadCallTranscriptSegmentCall](docs/WebhookPayloadCallTranscriptSegmentCall.md)
 - [Zernio::WebhookPayloadCallTranscriptSegmentSegment](docs/WebhookPayloadCallTranscriptSegmentSegment.md)
 - [Zernio::WebhookPayloadCampaignBudgetDepleted](docs/WebhookPayloadCampaignBudgetDepleted.md)
 - [Zernio::WebhookPayloadCampaignBudgetDepletedAdObject](docs/WebhookPayloadCampaignBudgetDepletedAdObject.md)
 - [Zernio::WebhookPayloadCampaignBudgetDepletedBudget](docs/WebhookPayloadCampaignBudgetDepletedBudget.md)
 - [Zernio::WebhookPayloadCampaignCreated](docs/WebhookPayloadCampaignCreated.md)
 - [Zernio::WebhookPayloadCampaignCreatedAdObject](docs/WebhookPayloadCampaignCreatedAdObject.md)
 - [Zernio::WebhookPayloadCampaignDraft](docs/WebhookPayloadCampaignDraft.md)
 - [Zernio::WebhookPayloadCampaignDraftDraft](docs/WebhookPayloadCampaignDraftDraft.md)
 - [Zernio::WebhookPayloadCampaignParticipant](docs/WebhookPayloadCampaignParticipant.md)
 - [Zernio::WebhookPayloadCampaignParticipantParticipant](docs/WebhookPayloadCampaignParticipantParticipant.md)
 - [Zernio::WebhookPayloadCampaignPayout](docs/WebhookPayloadCampaignPayout.md)
 - [Zernio::WebhookPayloadCampaignPayoutCampaign](docs/WebhookPayloadCampaignPayoutCampaign.md)
 - [Zernio::WebhookPayloadCampaignPayoutPayout](docs/WebhookPayloadCampaignPayoutPayout.md)
 - [Zernio::WebhookPayloadCampaignPayoutPayoutFailure](docs/WebhookPayloadCampaignPayoutPayoutFailure.md)
 - [Zernio::WebhookPayloadCampaignPayoutPayoutSettlement](docs/WebhookPayloadCampaignPayoutPayoutSettlement.md)
 - [Zernio::WebhookPayloadCampaignSample](docs/WebhookPayloadCampaignSample.md)
 - [Zernio::WebhookPayloadCampaignSampleSample](docs/WebhookPayloadCampaignSampleSample.md)
 - [Zernio::WebhookPayloadCampaignStatusChanged](docs/WebhookPayloadCampaignStatusChanged.md)
 - [Zernio::WebhookPayloadCampaignStatusChangedCampaign](docs/WebhookPayloadCampaignStatusChangedCampaign.md)
 - [Zernio::WebhookPayloadCampaignStatusChangedReasons](docs/WebhookPayloadCampaignStatusChangedReasons.md)
 - [Zernio::WebhookPayloadCampaignStatusChangedStatus](docs/WebhookPayloadCampaignStatusChangedStatus.md)
 - [Zernio::WebhookPayloadCampaignSubmission](docs/WebhookPayloadCampaignSubmission.md)
 - [Zernio::WebhookPayloadCampaignSubmissionCreator](docs/WebhookPayloadCampaignSubmissionCreator.md)
 - [Zernio::WebhookPayloadCampaignSubmissionParticipant](docs/WebhookPayloadCampaignSubmissionParticipant.md)
 - [Zernio::WebhookPayloadCampaignSubmissionSubmission](docs/WebhookPayloadCampaignSubmissionSubmission.md)
 - [Zernio::WebhookPayloadCampaignSubmissionSubmissionFlagsInner](docs/WebhookPayloadCampaignSubmissionSubmissionFlagsInner.md)
 - [Zernio::WebhookPayloadCampaignUpdated](docs/WebhookPayloadCampaignUpdated.md)
 - [Zernio::WebhookPayloadComment](docs/WebhookPayloadComment.md)
 - [Zernio::WebhookPayloadCommentAccount](docs/WebhookPayloadCommentAccount.md)
 - [Zernio::WebhookPayloadCommentComment](docs/WebhookPayloadCommentComment.md)
 - [Zernio::WebhookPayloadCommentCommentAd](docs/WebhookPayloadCommentCommentAd.md)
 - [Zernio::WebhookPayloadCommentCommentAuthor](docs/WebhookPayloadCommentCommentAuthor.md)
 - [Zernio::WebhookPayloadCommentCommentAuthorInstagramProfile](docs/WebhookPayloadCommentCommentAuthorInstagramProfile.md)
 - [Zernio::WebhookPayloadCommentDeleted](docs/WebhookPayloadCommentDeleted.md)
 - [Zernio::WebhookPayloadCommentDeletedComment](docs/WebhookPayloadCommentDeletedComment.md)
 - [Zernio::WebhookPayloadCommentPost](docs/WebhookPayloadCommentPost.md)
 - [Zernio::WebhookPayloadCommentUpdated](docs/WebhookPayloadCommentUpdated.md)
 - [Zernio::WebhookPayloadCommentUpdatedComment](docs/WebhookPayloadCommentUpdatedComment.md)
 - [Zernio::WebhookPayloadCommentUpdatedCommentAuthor](docs/WebhookPayloadCommentUpdatedCommentAuthor.md)
 - [Zernio::WebhookPayloadCommerceOrder](docs/WebhookPayloadCommerceOrder.md)
 - [Zernio::WebhookPayloadCommerceOrderResource](docs/WebhookPayloadCommerceOrderResource.md)
 - [Zernio::WebhookPayloadCommerceProduct](docs/WebhookPayloadCommerceProduct.md)
 - [Zernio::WebhookPayloadCommerceProductResource](docs/WebhookPayloadCommerceProductResource.md)
 - [Zernio::WebhookPayloadCommerceProductStore](docs/WebhookPayloadCommerceProductStore.md)
 - [Zernio::WebhookPayloadContact](docs/WebhookPayloadContact.md)
 - [Zernio::WebhookPayloadContactContact](docs/WebhookPayloadContactContact.md)
 - [Zernio::WebhookPayloadContactFieldChanged](docs/WebhookPayloadContactFieldChanged.md)
 - [Zernio::WebhookPayloadContactTag](docs/WebhookPayloadContactTag.md)
 - [Zernio::WebhookPayloadContactTagContact](docs/WebhookPayloadContactTagContact.md)
 - [Zernio::WebhookPayloadConversationControlChanged](docs/WebhookPayloadConversationControlChanged.md)
 - [Zernio::WebhookPayloadConversationControlChangedControl](docs/WebhookPayloadConversationControlChangedControl.md)
 - [Zernio::WebhookPayloadConversationStarted](docs/WebhookPayloadConversationStarted.md)
 - [Zernio::WebhookPayloadConversationStartedConversation](docs/WebhookPayloadConversationStartedConversation.md)
 - [Zernio::WebhookPayloadConversion](docs/WebhookPayloadConversion.md)
 - [Zernio::WebhookPayloadConversionConversion](docs/WebhookPayloadConversionConversion.md)
 - [Zernio::WebhookPayloadConversionConversionCampaign](docs/WebhookPayloadConversionConversionCampaign.md)
 - [Zernio::WebhookPayloadCreatorCampaign](docs/WebhookPayloadCreatorCampaign.md)
 - [Zernio::WebhookPayloadCreatorCampaignCampaign](docs/WebhookPayloadCreatorCampaignCampaign.md)
 - [Zernio::WebhookPayloadEmailBounced](docs/WebhookPayloadEmailBounced.md)
 - [Zernio::WebhookPayloadEmailBouncedBounce](docs/WebhookPayloadEmailBouncedBounce.md)
 - [Zernio::WebhookPayloadEmailBouncedEmail](docs/WebhookPayloadEmailBouncedEmail.md)
 - [Zernio::WebhookPayloadEmailDeleted](docs/WebhookPayloadEmailDeleted.md)
 - [Zernio::WebhookPayloadEmailDeletedEmail](docs/WebhookPayloadEmailDeletedEmail.md)
 - [Zernio::WebhookPayloadEmailLinkClicked](docs/WebhookPayloadEmailLinkClicked.md)
 - [Zernio::WebhookPayloadEmailLinkClickedClick](docs/WebhookPayloadEmailLinkClickedClick.md)
 - [Zernio::WebhookPayloadEmailOpened](docs/WebhookPayloadEmailOpened.md)
 - [Zernio::WebhookPayloadEmailOpenedOpen](docs/WebhookPayloadEmailOpenedOpen.md)
 - [Zernio::WebhookPayloadEmailSendFailed](docs/WebhookPayloadEmailSendFailed.md)
 - [Zernio::WebhookPayloadEmailSendFailedScheduledEmail](docs/WebhookPayloadEmailSendFailedScheduledEmail.md)
 - [Zernio::WebhookPayloadEmailSent](docs/WebhookPayloadEmailSent.md)
 - [Zernio::WebhookPayloadEmailSentEmail](docs/WebhookPayloadEmailSentEmail.md)
 - [Zernio::WebhookPayloadEmailThreadReplied](docs/WebhookPayloadEmailThreadReplied.md)
 - [Zernio::WebhookPayloadEmailThreadRepliedReply](docs/WebhookPayloadEmailThreadRepliedReply.md)
 - [Zernio::WebhookPayloadEmailThreadRepliedReplyClean](docs/WebhookPayloadEmailThreadRepliedReplyClean.md)
 - [Zernio::WebhookPayloadEmailUpdated](docs/WebhookPayloadEmailUpdated.md)
 - [Zernio::WebhookPayloadEmailUpdatedChanges](docs/WebhookPayloadEmailUpdatedChanges.md)
 - [Zernio::WebhookPayloadEmailUpdatedEmail](docs/WebhookPayloadEmailUpdatedEmail.md)
 - [Zernio::WebhookPayloadExternalPost](docs/WebhookPayloadExternalPost.md)
 - [Zernio::WebhookPayloadFile](docs/WebhookPayloadFile.md)
 - [Zernio::WebhookPayloadFileFile](docs/WebhookPayloadFileFile.md)
 - [Zernio::WebhookPayloadFilePicked](docs/WebhookPayloadFilePicked.md)
 - [Zernio::WebhookPayloadFilePickedPicker](docs/WebhookPayloadFilePickedPicker.md)
 - [Zernio::WebhookPayloadFilePickedPickerFilesInner](docs/WebhookPayloadFilePickedPickerFilesInner.md)
 - [Zernio::WebhookPayloadLead](docs/WebhookPayloadLead.md)
 - [Zernio::WebhookPayloadLeadAccount](docs/WebhookPayloadLeadAccount.md)
 - [Zernio::WebhookPayloadLeadLead](docs/WebhookPayloadLeadLead.md)
 - [Zernio::WebhookPayloadManagedAds](docs/WebhookPayloadManagedAds.md)
 - [Zernio::WebhookPayloadManagedAdsAccount](docs/WebhookPayloadManagedAdsAccount.md)
 - [Zernio::WebhookPayloadManagedAdsAd](docs/WebhookPayloadManagedAdsAd.md)
 - [Zernio::WebhookPayloadManagedAdsApplication](docs/WebhookPayloadManagedAdsApplication.md)
 - [Zernio::WebhookPayloadManagedAdsBalance](docs/WebhookPayloadManagedAdsBalance.md)
 - [Zernio::WebhookPayloadManagedAdsDailyBudgetLimit](docs/WebhookPayloadManagedAdsDailyBudgetLimit.md)
 - [Zernio::WebhookPayloadManagedAdsReview](docs/WebhookPayloadManagedAdsReview.md)
 - [Zernio::WebhookPayloadManagedAdsVerification](docs/WebhookPayloadManagedAdsVerification.md)
 - [Zernio::WebhookPayloadManagedAdsWorkspace](docs/WebhookPayloadManagedAdsWorkspace.md)
 - [Zernio::WebhookPayloadMention](docs/WebhookPayloadMention.md)
 - [Zernio::WebhookPayloadMentionAccount](docs/WebhookPayloadMentionAccount.md)
 - [Zernio::WebhookPayloadMentionMention](docs/WebhookPayloadMentionMention.md)
 - [Zernio::WebhookPayloadMessage](docs/WebhookPayloadMessage.md)
 - [Zernio::WebhookPayloadMessageDeleted](docs/WebhookPayloadMessageDeleted.md)
 - [Zernio::WebhookPayloadMessageDeliveryStatus](docs/WebhookPayloadMessageDeliveryStatus.md)
 - [Zernio::WebhookPayloadMessageDeliveryStatusError](docs/WebhookPayloadMessageDeliveryStatusError.md)
 - [Zernio::WebhookPayloadMessageEdited](docs/WebhookPayloadMessageEdited.md)
 - [Zernio::WebhookPayloadMessageMessage](docs/WebhookPayloadMessageMessage.md)
 - [Zernio::WebhookPayloadMessageMessageAttachmentsInner](docs/WebhookPayloadMessageMessageAttachmentsInner.md)
 - [Zernio::WebhookPayloadMessageMessageSender](docs/WebhookPayloadMessageMessageSender.md)
 - [Zernio::WebhookPayloadMessageMessageSenderInstagramProfile](docs/WebhookPayloadMessageMessageSenderInstagramProfile.md)
 - [Zernio::WebhookPayloadMessageMetadata](docs/WebhookPayloadMessageMetadata.md)
 - [Zernio::WebhookPayloadMessageMetadataLocation](docs/WebhookPayloadMessageMetadataLocation.md)
 - [Zernio::WebhookPayloadMessageMetadataOrder](docs/WebhookPayloadMessageMetadataOrder.md)
 - [Zernio::WebhookPayloadMessageMetadataOrderProductItemsInner](docs/WebhookPayloadMessageMetadataOrderProductItemsInner.md)
 - [Zernio::WebhookPayloadMessageMetadataQuotedMessage](docs/WebhookPayloadMessageMetadataQuotedMessage.md)
 - [Zernio::WebhookPayloadMessageMetadataReferral](docs/WebhookPayloadMessageMetadataReferral.md)
 - [Zernio::WebhookPayloadMessageMetadataReferralAdsContextData](docs/WebhookPayloadMessageMetadataReferralAdsContextData.md)
 - [Zernio::WebhookPayloadMessageMetadataReferralWelcomeMessage](docs/WebhookPayloadMessageMetadataReferralWelcomeMessage.md)
 - [Zernio::WebhookPayloadMessageMetadataReferredProduct](docs/WebhookPayloadMessageMetadataReferredProduct.md)
 - [Zernio::WebhookPayloadMessageMetadataStoryReply](docs/WebhookPayloadMessageMetadataStoryReply.md)
 - [Zernio::WebhookPayloadMessageMetadataUnsupported](docs/WebhookPayloadMessageMetadataUnsupported.md)
 - [Zernio::WebhookPayloadMessageSent](docs/WebhookPayloadMessageSent.md)
 - [Zernio::WebhookPayloadMessageSentMessage](docs/WebhookPayloadMessageSentMessage.md)
 - [Zernio::WebhookPayloadMessageSentMessageAttachmentsInner](docs/WebhookPayloadMessageSentMessageAttachmentsInner.md)
 - [Zernio::WebhookPayloadMessageSentMessageSender](docs/WebhookPayloadMessageSentMessageSender.md)
 - [Zernio::WebhookPayloadMessageSentMetadata](docs/WebhookPayloadMessageSentMetadata.md)
 - [Zernio::WebhookPayloadMessageSentMetadataLocation](docs/WebhookPayloadMessageSentMetadataLocation.md)
 - [Zernio::WebhookPayloadMessageSentMetadataStoryReply](docs/WebhookPayloadMessageSentMetadataStoryReply.md)
 - [Zernio::WebhookPayloadMessageSentMetadataTemplateButtonsInner](docs/WebhookPayloadMessageSentMetadataTemplateButtonsInner.md)
 - [Zernio::WebhookPayloadMessageSentMetadataTemplateHeader](docs/WebhookPayloadMessageSentMetadataTemplateHeader.md)
 - [Zernio::WebhookPayloadMessageSentMetadataUnsupported](docs/WebhookPayloadMessageSentMetadataUnsupported.md)
 - [Zernio::WebhookPayloadNotificationSent](docs/WebhookPayloadNotificationSent.md)
 - [Zernio::WebhookPayloadNotificationSentNotification](docs/WebhookPayloadNotificationSentNotification.md)
 - [Zernio::WebhookPayloadNotificationSentNotificationActionsInner](docs/WebhookPayloadNotificationSentNotificationActionsInner.md)
 - [Zernio::WebhookPayloadNotificationSentNotificationRefs](docs/WebhookPayloadNotificationSentNotificationRefs.md)
 - [Zernio::WebhookPayloadNotificationSentNotificationRefsAccount](docs/WebhookPayloadNotificationSentNotificationRefsAccount.md)
 - [Zernio::WebhookPayloadNotificationSentNotificationRefsApiKey](docs/WebhookPayloadNotificationSentNotificationRefsApiKey.md)
 - [Zernio::WebhookPayloadNotificationSentNotificationRefsPlatformsInner](docs/WebhookPayloadNotificationSentNotificationRefsPlatformsInner.md)
 - [Zernio::WebhookPayloadNotificationSentNotificationRefsPost](docs/WebhookPayloadNotificationSentNotificationRefsPost.md)
 - [Zernio::WebhookPayloadPhoneNumberStockAvailable](docs/WebhookPayloadPhoneNumberStockAvailable.md)
 - [Zernio::WebhookPayloadPhoneNumberStockAvailableStock](docs/WebhookPayloadPhoneNumberStockAvailableStock.md)
 - [Zernio::WebhookPayloadPhoneNumberStockAvailableStockTypesInner](docs/WebhookPayloadPhoneNumberStockAvailableStockTypesInner.md)
 - [Zernio::WebhookPayloadPost](docs/WebhookPayloadPost.md)
 - [Zernio::WebhookPayloadPostAuthenticityChanged](docs/WebhookPayloadPostAuthenticityChanged.md)
 - [Zernio::WebhookPayloadPostAuthenticityChangedAuthenticity](docs/WebhookPayloadPostAuthenticityChangedAuthenticity.md)
 - [Zernio::WebhookPayloadPostAuthenticityChangedAuthenticityReasonsInner](docs/WebhookPayloadPostAuthenticityChangedAuthenticityReasonsInner.md)
 - [Zernio::WebhookPayloadPostPlatform](docs/WebhookPayloadPostPlatform.md)
 - [Zernio::WebhookPayloadPostPlatformAccount](docs/WebhookPayloadPostPlatformAccount.md)
 - [Zernio::WebhookPayloadPostPlatformPlatform](docs/WebhookPayloadPostPlatformPlatform.md)
 - [Zernio::WebhookPayloadPostPlatformPost](docs/WebhookPayloadPostPlatformPost.md)
 - [Zernio::WebhookPayloadPostPlatformPostPlatformsInner](docs/WebhookPayloadPostPlatformPostPlatformsInner.md)
 - [Zernio::WebhookPayloadPostPost](docs/WebhookPayloadPostPost.md)
 - [Zernio::WebhookPayloadPostPostPlatformsInner](docs/WebhookPayloadPostPostPlatformsInner.md)
 - [Zernio::WebhookPayloadPostTrackingCompleted](docs/WebhookPayloadPostTrackingCompleted.md)
 - [Zernio::WebhookPayloadPostTrackingCompletedFinal](docs/WebhookPayloadPostTrackingCompletedFinal.md)
 - [Zernio::WebhookPayloadPostTrackingCompletedPost](docs/WebhookPayloadPostTrackingCompletedPost.md)
 - [Zernio::WebhookPayloadPostTrackingCompletedWindow](docs/WebhookPayloadPostTrackingCompletedWindow.md)
 - [Zernio::WebhookPayloadReaction](docs/WebhookPayloadReaction.md)
 - [Zernio::WebhookPayloadReactionReaction](docs/WebhookPayloadReactionReaction.md)
 - [Zernio::WebhookPayloadReactionReactionSender](docs/WebhookPayloadReactionReactionSender.md)
 - [Zernio::WebhookPayloadReferral](docs/WebhookPayloadReferral.md)
 - [Zernio::WebhookPayloadReferralReferral](docs/WebhookPayloadReferralReferral.md)
 - [Zernio::WebhookPayloadReferralReferralAdsContextData](docs/WebhookPayloadReferralReferralAdsContextData.md)
 - [Zernio::WebhookPayloadReferralSender](docs/WebhookPayloadReferralSender.md)
 - [Zernio::WebhookPayloadReviewDeleted](docs/WebhookPayloadReviewDeleted.md)
 - [Zernio::WebhookPayloadReviewDeletedReview](docs/WebhookPayloadReviewDeletedReview.md)
 - [Zernio::WebhookPayloadReviewNew](docs/WebhookPayloadReviewNew.md)
 - [Zernio::WebhookPayloadReviewNewAccount](docs/WebhookPayloadReviewNewAccount.md)
 - [Zernio::WebhookPayloadReviewRestored](docs/WebhookPayloadReviewRestored.md)
 - [Zernio::WebhookPayloadReviewUpdated](docs/WebhookPayloadReviewUpdated.md)
 - [Zernio::WebhookPayloadSequenceEnrollment](docs/WebhookPayloadSequenceEnrollment.md)
 - [Zernio::WebhookPayloadSupportRun](docs/WebhookPayloadSupportRun.md)
 - [Zernio::WebhookPayloadTest](docs/WebhookPayloadTest.md)
 - [Zernio::WebhookPayloadTrackingSite](docs/WebhookPayloadTrackingSite.md)
 - [Zernio::WebhookPayloadTrackingSiteStatusChanged](docs/WebhookPayloadTrackingSiteStatusChanged.md)
 - [Zernio::WebhookPayloadWhatsAppAccountAlertReceived](docs/WebhookPayloadWhatsAppAccountAlertReceived.md)
 - [Zernio::WebhookPayloadWhatsAppAccountAlertReceivedAlert](docs/WebhookPayloadWhatsAppAccountAlertReceivedAlert.md)
 - [Zernio::WebhookPayloadWhatsAppAccountHealthUpdated](docs/WebhookPayloadWhatsAppAccountHealthUpdated.md)
 - [Zernio::WebhookPayloadWhatsAppAccountHealthUpdatedHealth](docs/WebhookPayloadWhatsAppAccountHealthUpdatedHealth.md)
 - [Zernio::WebhookPayloadWhatsAppAccountNameStatusUpdated](docs/WebhookPayloadWhatsAppAccountNameStatusUpdated.md)
 - [Zernio::WebhookPayloadWhatsAppAccountNameStatusUpdatedName](docs/WebhookPayloadWhatsAppAccountNameStatusUpdatedName.md)
 - [Zernio::WebhookPayloadWhatsAppAccountQualityUpdated](docs/WebhookPayloadWhatsAppAccountQualityUpdated.md)
 - [Zernio::WebhookPayloadWhatsAppAccountQualityUpdatedAccount](docs/WebhookPayloadWhatsAppAccountQualityUpdatedAccount.md)
 - [Zernio::WebhookPayloadWhatsAppAccountQualityUpdatedQuality](docs/WebhookPayloadWhatsAppAccountQualityUpdatedQuality.md)
 - [Zernio::WebhookPayloadWhatsAppAccountStatusUpdated](docs/WebhookPayloadWhatsAppAccountStatusUpdated.md)
 - [Zernio::WebhookPayloadWhatsAppAccountStatusUpdatedStatus](docs/WebhookPayloadWhatsAppAccountStatusUpdatedStatus.md)
 - [Zernio::WebhookPayloadWhatsAppAccountStatusUpdatedStatusRestrictionsInner](docs/WebhookPayloadWhatsAppAccountStatusUpdatedStatusRestrictionsInner.md)
 - [Zernio::WebhookPayloadWhatsAppContactIdentityChanged](docs/WebhookPayloadWhatsAppContactIdentityChanged.md)
 - [Zernio::WebhookPayloadWhatsAppTemplateCategoryUpdated](docs/WebhookPayloadWhatsAppTemplateCategoryUpdated.md)
 - [Zernio::WebhookPayloadWhatsAppTemplateCategoryUpdatedTemplate](docs/WebhookPayloadWhatsAppTemplateCategoryUpdatedTemplate.md)
 - [Zernio::WebhookPayloadWhatsAppTemplateStatusUpdated](docs/WebhookPayloadWhatsAppTemplateStatusUpdated.md)
 - [Zernio::WebhookPayloadWhatsAppTemplateStatusUpdatedAccount](docs/WebhookPayloadWhatsAppTemplateStatusUpdatedAccount.md)
 - [Zernio::WebhookPayloadWhatsAppTemplateStatusUpdatedTemplate](docs/WebhookPayloadWhatsAppTemplateStatusUpdatedTemplate.md)
 - [Zernio::WebhookPayloadWorkflowRun](docs/WebhookPayloadWorkflowRun.md)
 - [Zernio::WebhookPayloadWorkflowRunConversation](docs/WebhookPayloadWorkflowRunConversation.md)
 - [Zernio::WebhookPayloadWorkflowRunExecution](docs/WebhookPayloadWorkflowRunExecution.md)
 - [Zernio::WebhookPayloadWorkflowRunTrigger](docs/WebhookPayloadWorkflowRunTrigger.md)
 - [Zernio::WebhookPayloadWorkflowRunWorkflow](docs/WebhookPayloadWorkflowRunWorkflow.md)
 - [Zernio::WebhookProfilesInner](docs/WebhookProfilesInner.md)
 - [Zernio::WhatsAppBillingConversation](docs/WhatsAppBillingConversation.md)
 - [Zernio::WhatsAppBodyComponent](docs/WhatsAppBodyComponent.md)
 - [Zernio::WhatsAppBodyComponentExample](docs/WhatsAppBodyComponentExample.md)
 - [Zernio::WhatsAppButtonsComponent](docs/WhatsAppButtonsComponent.md)
 - [Zernio::WhatsAppCarouselCardComponent](docs/WhatsAppCarouselCardComponent.md)
 - [Zernio::WhatsAppCarouselComponent](docs/WhatsAppCarouselComponent.md)
 - [Zernio::WhatsAppCarouselComponentCardsInner](docs/WhatsAppCarouselComponentCardsInner.md)
 - [Zernio::WhatsAppCommerceSettings](docs/WhatsAppCommerceSettings.md)
 - [Zernio::WhatsAppConnectWarning](docs/WhatsAppConnectWarning.md)
 - [Zernio::WhatsAppContactIdentity](docs/WhatsAppContactIdentity.md)
 - [Zernio::WhatsAppConversationalAutomation](docs/WhatsAppConversationalAutomation.md)
 - [Zernio::WhatsAppConversationalAutomationCommandsInner](docs/WhatsAppConversationalAutomationCommandsInner.md)
 - [Zernio::WhatsAppFooterComponent](docs/WhatsAppFooterComponent.md)
 - [Zernio::WhatsAppHeaderComponent](docs/WhatsAppHeaderComponent.md)
 - [Zernio::WhatsAppHeaderComponentExample](docs/WhatsAppHeaderComponentExample.md)
 - [Zernio::WhatsAppLimitedTimeOfferComponent](docs/WhatsAppLimitedTimeOfferComponent.md)
 - [Zernio::WhatsAppLimitedTimeOfferComponentLimitedTimeOffer](docs/WhatsAppLimitedTimeOfferComponentLimitedTimeOffer.md)
 - [Zernio::WhatsAppMessagePricing](docs/WhatsAppMessagePricing.md)
 - [Zernio::WhatsAppNamedParamExample](docs/WhatsAppNamedParamExample.md)
 - [Zernio::WhatsAppSandboxSession](docs/WhatsAppSandboxSession.md)
 - [Zernio::WhatsAppTemplateButton](docs/WhatsAppTemplateButton.md)
 - [Zernio::WhatsAppTemplateComponent](docs/WhatsAppTemplateComponent.md)
 - [Zernio::WhatsAppTemplateLookupError](docs/WhatsAppTemplateLookupError.md)
 - [Zernio::WhatsAppTemplateLookupErrorDetails](docs/WhatsAppTemplateLookupErrorDetails.md)
 - [Zernio::WhatsAppTemplateLookupErrorDetailsProviderHeaders](docs/WhatsAppTemplateLookupErrorDetailsProviderHeaders.md)
 - [Zernio::WhatsAppTemplateLookupErrorPlatformError](docs/WhatsAppTemplateLookupErrorPlatformError.md)
 - [Zernio::WhatsAppTemplateLookupErrorPlatformErrorErrorData](docs/WhatsAppTemplateLookupErrorPlatformErrorErrorData.md)
 - [Zernio::WithdrawAdAccountUserInvitationApproval200Response](docs/WithdrawAdAccountUserInvitationApproval200Response.md)
 - [Zernio::WorkflowEdge](docs/WorkflowEdge.md)
 - [Zernio::WorkflowExecutionEvent](docs/WorkflowExecutionEvent.md)
 - [Zernio::WorkflowNode](docs/WorkflowNode.md)
 - [Zernio::WorkflowNodePosition](docs/WorkflowNodePosition.md)
 - [Zernio::Workspace](docs/Workspace.md)
 - [Zernio::WorkspaceWithBilling](docs/WorkspaceWithBilling.md)
 - [Zernio::WorkspaceWithBillingAllOfBilling](docs/WorkspaceWithBillingAllOfBilling.md)
 - [Zernio::XApiOperation](docs/XApiOperation.md)
 - [Zernio::XApiOperationTriggeredByInner](docs/XApiOperationTriggeredByInner.md)
 - [Zernio::XApiPricing](docs/XApiPricing.md)
 - [Zernio::XApiPricingTiersInner](docs/XApiPricingTiersInner.md)
 - [Zernio::XArticle](docs/XArticle.md)
 - [Zernio::XArticleBlock](docs/XArticleBlock.md)
 - [Zernio::XArticleBlockData](docs/XArticleBlockData.md)
 - [Zernio::XArticleContentState](docs/XArticleContentState.md)
 - [Zernio::XArticleCover](docs/XArticleCover.md)
 - [Zernio::XArticleEntity](docs/XArticleEntity.md)
 - [Zernio::XArticleEntityOneOf](docs/XArticleEntityOneOf.md)
 - [Zernio::XArticleEntityOneOf1](docs/XArticleEntityOneOf1.md)
 - [Zernio::XArticleEntityOneOf1Value](docs/XArticleEntityOneOf1Value.md)
 - [Zernio::XArticleEntityOneOf1ValueData](docs/XArticleEntityOneOf1ValueData.md)
 - [Zernio::XArticleEntityOneOf2](docs/XArticleEntityOneOf2.md)
 - [Zernio::XArticleEntityOneOf2Value](docs/XArticleEntityOneOf2Value.md)
 - [Zernio::XArticleEntityOneOf2ValueData](docs/XArticleEntityOneOf2ValueData.md)
 - [Zernio::XArticleEntityOneOf3](docs/XArticleEntityOneOf3.md)
 - [Zernio::XArticleEntityOneOf3Value](docs/XArticleEntityOneOf3Value.md)
 - [Zernio::XArticleEntityOneOf3ValueData](docs/XArticleEntityOneOf3ValueData.md)
 - [Zernio::XArticleEntityOneOf4](docs/XArticleEntityOneOf4.md)
 - [Zernio::XArticleEntityOneOf4Value](docs/XArticleEntityOneOf4Value.md)
 - [Zernio::XArticleEntityOneOf4ValueData](docs/XArticleEntityOneOf4ValueData.md)
 - [Zernio::XArticleEntityOneOf5](docs/XArticleEntityOneOf5.md)
 - [Zernio::XArticleEntityOneOf5Value](docs/XArticleEntityOneOf5Value.md)
 - [Zernio::XArticleEntityOneOfValue](docs/XArticleEntityOneOfValue.md)
 - [Zernio::XArticleEntityOneOfValueData](docs/XArticleEntityOneOfValueData.md)
 - [Zernio::XArticleEntityRange](docs/XArticleEntityRange.md)
 - [Zernio::XArticleInlineStyleRange](docs/XArticleInlineStyleRange.md)
 - [Zernio::XArticleTextRange](docs/XArticleTextRange.md)
 - [Zernio::YouTubeDailyViewsResponse](docs/YouTubeDailyViewsResponse.md)
 - [Zernio::YouTubeDailyViewsResponseDailyViewsInner](docs/YouTubeDailyViewsResponseDailyViewsInner.md)
 - [Zernio::YouTubeDailyViewsResponseDateRange](docs/YouTubeDailyViewsResponseDateRange.md)
 - [Zernio::YouTubeDailyViewsResponseScopeStatus](docs/YouTubeDailyViewsResponseScopeStatus.md)
 - [Zernio::YouTubeDemographicsResponse](docs/YouTubeDemographicsResponse.md)
 - [Zernio::YouTubeDemographicsResponseDateRange](docs/YouTubeDemographicsResponseDateRange.md)
 - [Zernio::YouTubeDemographicsResponseDemographicsValueInner](docs/YouTubeDemographicsResponseDemographicsValueInner.md)
 - [Zernio::YouTubePlatformData](docs/YouTubePlatformData.md)
 - [Zernio::YouTubeScopeMissingResponse](docs/YouTubeScopeMissingResponse.md)
 - [Zernio::YouTubeScopeMissingResponseScopeStatus](docs/YouTubeScopeMissingResponseScopeStatus.md)
 - [Zernio::YouTubeVideoRetentionResponse](docs/YouTubeVideoRetentionResponse.md)
 - [Zernio::YouTubeVideoRetentionResponseRetentionCurveInner](docs/YouTubeVideoRetentionResponseRetentionCurveInner.md)


## Documentation for Authorization


Authentication schemes defined for the API:
### bearerAuth

- **Type**: Bearer authentication

### oauth2


- **Type**: OAuth
- **Flow**: accessCode
- **Authorization URL**: https://zernio.com/oauth/authorize
- **Scopes**: 
  - posts:read: Read your scheduled and published posts
  - posts:write: Create, schedule, edit and delete posts
  - accounts:read: Read connected social accounts and profiles, and usage
  - accounts:write: Connect and disconnect social accounts
  - analytics:read: Read performance metrics for posts and ads. Cannot change anything
  - ads:write: Read, create, edit and run ad campaigns. Can spend ad budget
  - messaging:write: Read the inbox and mailboxes, and send messages, emails, comment replies and broadcasts
  - automations:write: Read and manage contacts, CRM records, leads, SMS opt-outs and webhooks
  - commerce:write: Read and manage the connected shop: orders, returns, refunds, catalog and promotions
  - calendar:write: Read, create, edit and RSVP to calendar events
  - files:write: List, download, upload and share files in Google Drive and OneDrive
  - campaigns:write: Create and run creator campaigns and record payouts
  - money:write: Read the balance, add funds and transfer money to payees
  - ads:read: Read ad accounts, campaigns, audiences and results
  - contacts:read: Read contacts, CRM records and leads (older read scope, prefer automations:read)
  - messaging:read: Read the inbox and mailboxes. Cannot send
  - commerce:read: Read orders, returns, products and promotions of the connected shop
  - calendar:read: Read calendar events and availability
  - files:read: List and download files in Google Drive and OneDrive
  - campaigns:read: Read creator campaigns, creators, their posts and payouts
  - money:read: Read the balance, ledger, transfers and payees
  - automations:read: Read contacts, CRM records, leads, webhooks and their delivery logs
  - analytics:write: Read performance metrics, and set up and cancel analytics tracking
  - email: Read the user&#39;s email address from /oauth/userinfo

### connectToken


- **Type**: API key
- **API key parameter name**: X-Connect-Token
- **Location**: HTTP header

