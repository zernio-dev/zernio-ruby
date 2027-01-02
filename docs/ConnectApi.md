# Zernio::ConnectApi

All URIs are relative to *https://zernio.com/api*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**add_org_connection_mailbox**](ConnectApi.md#add_org_connection_mailbox) | **POST** /v1/org-connections/{orgConnectionId}/mailboxes | Add a mailbox from an organization connection |
| [**assign_google_business_location**](ConnectApi.md#assign_google_business_location) | **POST** /v1/accounts/{accountId}/gmb-locations/assign | Assign Google Business Profile location to another profile |
| [**complete_meta_ads_business_login**](ConnectApi.md#complete_meta_ads_business_login) | **GET** /v1/connect/meta-ads/callback | Complete Meta business login |
| [**complete_telegram_connect**](ConnectApi.md#complete_telegram_connect) | **PATCH** /v1/connect/telegram | Check Telegram status |
| [**complete_whats_app_phone_selection**](ConnectApi.md#complete_whats_app_phone_selection) | **POST** /v1/connect/whatsapp/select-phone-number | Complete number selection |
| [**configure_tik_tok_ads_brand_identity**](ConnectApi.md#configure_tik_tok_ads_brand_identity) | **PATCH** /v1/connect/tiktok-ads | Set TikTok brand identity |
| [**connect_ad_roll_ads_credentials**](ConnectApi.md#connect_ad_roll_ads_credentials) | **POST** /v1/connect/adroll-ads/credentials | Connect AdRoll conversions |
| [**connect_ads**](ConnectApi.md#connect_ads) | **GET** /v1/connect/{platform}/ads | Connect ads for a platform |
| [**connect_app_lovin_ads_credentials**](ConnectApi.md#connect_app_lovin_ads_credentials) | **POST** /v1/connect/applovin-ads/credentials | Connect an AppLovin account (not available yet) |
| [**connect_attentive_credentials**](ConnectApi.md#connect_attentive_credentials) | **POST** /v1/connect/attentive/credentials | Connect an Attentive company |
| [**connect_awin_credentials**](ConnectApi.md#connect_awin_credentials) | **POST** /v1/connect/awin/credentials | Connect an Awin advertiser |
| [**connect_bluesky_credentials**](ConnectApi.md#connect_bluesky_credentials) | **POST** /v1/connect/bluesky/credentials | Connect Bluesky account |
| [**connect_chargebee_credentials**](ConnectApi.md#connect_chargebee_credentials) | **POST** /v1/connect/chargebee/credentials | Connect a Chargebee site |
| [**connect_criteo_ads_credentials**](ConnectApi.md#connect_criteo_ads_credentials) | **POST** /v1/connect/criteo-ads/credentials | Connect a Criteo partner |
| [**connect_custom_endpoint_credentials**](ConnectApi.md#connect_custom_endpoint_credentials) | **POST** /v1/connect/custom-endpoint/credentials | Connect a custom endpoint |
| [**connect_discord_channel**](ConnectApi.md#connect_discord_channel) | **POST** /v1/connect/discord | Connect a Discord channel |
| [**connect_impact_credentials**](ConnectApi.md#connect_impact_credentials) | **POST** /v1/connect/impact/credentials | Connect an Impact program |
| [**connect_klaviyo_credentials**](ConnectApi.md#connect_klaviyo_credentials) | **POST** /v1/connect/klaviyo/credentials | Connect a Klaviyo account |
| [**connect_line_credentials**](ConnectApi.md#connect_line_credentials) | **POST** /v1/connect/line/credentials | Connect LINE Official Account |
| [**connect_mailchimp_credentials**](ConnectApi.md#connect_mailchimp_credentials) | **POST** /v1/connect/mailchimp/credentials | Connect a Mailchimp account |
| [**connect_nextdoor_ads_credentials**](ConnectApi.md#connect_nextdoor_ads_credentials) | **POST** /v1/connect/nextdoor-ads/credentials | Connect Nextdoor Ads conversions |
| [**connect_open_ai_ads_credentials**](ConnectApi.md#connect_open_ai_ads_credentials) | **POST** /v1/connect/openai-ads/credentials | Connect an OpenAI Ads account |
| [**connect_outbrain_ads_credentials**](ConnectApi.md#connect_outbrain_ads_credentials) | **POST** /v1/connect/outbrain-ads/credentials | Connect an Outbrain marketer |
| [**connect_paddle_credentials**](ConnectApi.md#connect_paddle_credentials) | **POST** /v1/connect/paddle/credentials | Connect a Paddle account |
| [**connect_quora_ads_credentials**](ConnectApi.md#connect_quora_ads_credentials) | **POST** /v1/connect/quora-ads/credentials | Connect Quora Ads conversions |
| [**connect_shopify_with_token**](ConnectApi.md#connect_shopify_with_token) | **POST** /v1/connect/shopify/token | Connect a Shopify store with a custom-app Admin token |
| [**connect_slack_channel**](ConnectApi.md#connect_slack_channel) | **POST** /v1/connect/slack | Connect a Slack channel |
| [**connect_snapchat_ads_credentials**](ConnectApi.md#connect_snapchat_ads_credentials) | **POST** /v1/connect/snapchat-ads/credentials | Connect a Snapchat Ads pixel |
| [**connect_spotify_ads_credentials**](ConnectApi.md#connect_spotify_ads_credentials) | **POST** /v1/connect/spotify-ads/credentials | Connect Spotify Ads conversions |
| [**connect_taboola_ads_credentials**](ConnectApi.md#connect_taboola_ads_credentials) | **POST** /v1/connect/taboola-ads/credentials | Connect a Taboola account |
| [**connect_trade_desk_ads_credentials**](ConnectApi.md#connect_trade_desk_ads_credentials) | **POST** /v1/connect/tradedesk-ads/credentials | Connect a Trade Desk tracking tag |
| [**connect_trade_desk_ads_partner**](ConnectApi.md#connect_trade_desk_ads_partner) | **POST** /v1/connect/tradedesk-ads/partner | Connect a Trade Desk partner for ads management |
| [**connect_webflow_with_site_token**](ConnectApi.md#connect_webflow_with_site_token) | **POST** /v1/connect/webflow/token | Connect Webflow with a site API token |
| [**connect_wechat_credentials**](ConnectApi.md#connect_wechat_credentials) | **POST** /v1/connect/wechat/credentials | Connect WeChat Official Account |
| [**connect_whats_app_credentials**](ConnectApi.md#connect_whats_app_credentials) | **POST** /v1/connect/whatsapp/credentials | Connect WhatsApp via credentials |
| [**connect_whats_app_embedded_signup**](ConnectApi.md#connect_whats_app_embedded_signup) | **POST** /v1/connect/whatsapp/embedded-signup | Connect WhatsApp from Embedded Signup |
| [**connect_whop_ads_credentials**](ConnectApi.md#connect_whop_ads_credentials) | **POST** /v1/connect/whop-ads/credentials | Connect a Whop account |
| [**connect_word_press_with_application_password**](ConnectApi.md#connect_word_press_with_application_password) | **POST** /v1/connect/wordpress/token | Connect self-hosted WordPress with an application password |
| [**create_connect_custom_domain**](ConnectApi.md#create_connect_custom_domain) | **POST** /v1/connect/custom-domains | Add a custom domain |
| [**create_google_business_location**](ConnectApi.md#create_google_business_location) | **POST** /v1/accounts/{accountId}/gmb-locations | Create Google Business Profile location |
| [**create_google_org_connection**](ConnectApi.md#create_google_org_connection) | **POST** /v1/connect/google/org | Start a Google Workspace organization connection |
| [**create_microsoft_org_connection**](ConnectApi.md#create_microsoft_org_connection) | **POST** /v1/connect/microsoft/org | Start a Microsoft 365 organization connection |
| [**create_o_auth_app**](ConnectApi.md#create_o_auth_app) | **POST** /v1/connect/oauth-apps | Add an OAuth app |
| [**create_pinterest_board**](ConnectApi.md#create_pinterest_board) | **POST** /v1/accounts/{accountId}/pinterest-boards | Create Pinterest board |
| [**create_platform_invite**](ConnectApi.md#create_platform_invite) | **POST** /v1/platform-invites | Create a connect link |
| [**create_youtube_playlist**](ConnectApi.md#create_youtube_playlist) | **POST** /v1/accounts/{accountId}/youtube-playlists | Create YouTube playlist |
| [**delete_connect_custom_domain**](ConnectApi.md#delete_connect_custom_domain) | **DELETE** /v1/connect/custom-domains/{domainId} | Remove a custom domain |
| [**delete_o_auth_app**](ConnectApi.md#delete_o_auth_app) | **DELETE** /v1/connect/oauth-apps/{appId} | Remove an OAuth app |
| [**delete_org_connection**](ConnectApi.md#delete_org_connection) | **DELETE** /v1/org-connections/{orgConnectionId} | Delete an organization connection |
| [**get_amazon_ads_connect_url**](ConnectApi.md#get_amazon_ads_connect_url) | **GET** /v1/connect/amazonads | Get Amazon Ads OAuth connect URL |
| [**get_campaign_manager_connect_url**](ConnectApi.md#get_campaign_manager_connect_url) | **GET** /v1/connect/campaignmanager360 | Get Campaign Manager 360 OAuth connect URL |
| [**get_connect_custom_domain**](ConnectApi.md#get_connect_custom_domain) | **GET** /v1/connect/custom-domains/{domainId} | Get a custom domain |
| [**get_connect_handoff**](ConnectApi.md#get_connect_handoff) | **GET** /v1/connect/handoffs/{handoffId} | Get a phone handoff |
| [**get_connect_url**](ConnectApi.md#get_connect_url) | **GET** /v1/connect/{platform} | Get OAuth connect URL |
| [**get_connect_welcome_screen**](ConnectApi.md#get_connect_welcome_screen) | **GET** /v1/connect/welcome-screen | Get the saved welcome screen |
| [**get_email_connect_url**](ConnectApi.md#get_email_connect_url) | **GET** /v1/connect/email | Get a hosted link to connect any mailbox |
| [**get_facebook_pages**](ConnectApi.md#get_facebook_pages) | **GET** /v1/accounts/{accountId}/facebook-page | List Facebook pages |
| [**get_gmb_locations**](ConnectApi.md#get_gmb_locations) | **GET** /v1/accounts/{accountId}/gmb-locations | List Google Business Profile locations |
| [**get_gohighlevel_connect_url**](ConnectApi.md#get_gohighlevel_connect_url) | **GET** /v1/connect/gohighlevel | Get LeadConnector OAuth connect URL |
| [**get_google_analytics_connect_url**](ConnectApi.md#get_google_analytics_connect_url) | **GET** /v1/connect/googleanalytics | Get Google Analytics OAuth connect URL |
| [**get_google_search_console_connect_url**](ConnectApi.md#get_google_search_console_connect_url) | **GET** /v1/connect/googlesearchconsole | Get Google Search Console OAuth connect URL |
| [**get_hub_spot_connect_url**](ConnectApi.md#get_hub_spot_connect_url) | **GET** /v1/connect/hubspot | Get HubSpot OAuth connect URL |
| [**get_linked_in_organizations**](ConnectApi.md#get_linked_in_organizations) | **GET** /v1/accounts/{accountId}/linkedin-organizations | List LinkedIn orgs |
| [**get_o_auth_app**](ConnectApi.md#get_o_auth_app) | **GET** /v1/connect/oauth-apps/{appId} | Get an OAuth app |
| [**get_org_connection**](ConnectApi.md#get_org_connection) | **GET** /v1/org-connections/{orgConnectionId} | Get an organization connection |
| [**get_page_webhook_subscription**](ConnectApi.md#get_page_webhook_subscription) | **GET** /v1/accounts/{accountId}/webhook-subscription | Read an account&#39;s webhook subscription |
| [**get_pending_o_auth_data**](ConnectApi.md#get_pending_o_auth_data) | **GET** /v1/connect/pending-data | Get pending OAuth data |
| [**get_pinterest_boards**](ConnectApi.md#get_pinterest_boards) | **GET** /v1/accounts/{accountId}/pinterest-boards | List Pinterest boards |
| [**get_reddit_flairs**](ConnectApi.md#get_reddit_flairs) | **GET** /v1/accounts/{accountId}/reddit-flairs | List subreddit flairs |
| [**get_reddit_subreddits**](ConnectApi.md#get_reddit_subreddits) | **GET** /v1/accounts/{accountId}/reddit-subreddits | List Reddit subreddits |
| [**get_salesforce_connect_url**](ConnectApi.md#get_salesforce_connect_url) | **GET** /v1/connect/salesforce | Get Salesforce OAuth connect URL |
| [**get_shopify_connect_url**](ConnectApi.md#get_shopify_connect_url) | **GET** /v1/connect/shopify | Get Shopify OAuth connect URL |
| [**get_stripe_connect_url**](ConnectApi.md#get_stripe_connect_url) | **GET** /v1/connect/stripe | Get Stripe connect URL |
| [**get_subreddit_rules**](ConnectApi.md#get_subreddit_rules) | **GET** /v1/accounts/{accountId}/reddit-subreddits/{subreddit}/rules | Get subreddit rules |
| [**get_telegram_connect_status**](ConnectApi.md#get_telegram_connect_status) | **GET** /v1/connect/telegram | Generate Telegram code |
| [**get_webflow_connect_url**](ConnectApi.md#get_webflow_connect_url) | **GET** /v1/connect/webflow | Get Webflow OAuth URL |
| [**get_wechat_connect_url**](ConnectApi.md#get_wechat_connect_url) | **GET** /v1/connect/wechat | Get WeChat QR authorization URL |
| [**get_wechat_ip_whitelist**](ConnectApi.md#get_wechat_ip_whitelist) | **GET** /v1/connect/wechat/ip-whitelist | Get WeChat IP whitelist |
| [**get_whats_app_sdk_config**](ConnectApi.md#get_whats_app_sdk_config) | **GET** /v1/connect/whatsapp/sdk-config | Get Embedded Signup SDK config |
| [**get_wix_connect_url**](ConnectApi.md#get_wix_connect_url) | **GET** /v1/connect/wix | Get Wix site install URL |
| [**get_word_press_auth_url**](ConnectApi.md#get_word_press_auth_url) | **GET** /v1/connect/wordpress | Get WordPress.com OAuth connect URL |
| [**get_youtube_captions**](ConnectApi.md#get_youtube_captions) | **GET** /v1/accounts/{accountId}/youtube-captions | Get a YouTube video transcript |
| [**get_youtube_playlists**](ConnectApi.md#get_youtube_playlists) | **GET** /v1/accounts/{accountId}/youtube-playlists | List YouTube playlists |
| [**handle_o_auth_callback**](ConnectApi.md#handle_o_auth_callback) | **POST** /v1/connect/{platform} | Complete OAuth callback |
| [**initiate_telegram_connect**](ConnectApi.md#initiate_telegram_connect) | **POST** /v1/connect/telegram | Connect Telegram directly |
| [**list_campaign_manager_profiles**](ConnectApi.md#list_campaign_manager_profiles) | **GET** /v1/connect/campaignmanager360/profiles | List Campaign Manager 360 profiles for a pending connect |
| [**list_connect_custom_domains**](ConnectApi.md#list_connect_custom_domains) | **GET** /v1/connect/custom-domains | List the workspace&#39;s custom domains |
| [**list_facebook_pages**](ConnectApi.md#list_facebook_pages) | **GET** /v1/connect/facebook/select-page | List Facebook pages |
| [**list_google_analytics_properties**](ConnectApi.md#list_google_analytics_properties) | **GET** /v1/connect/googleanalytics/properties | List Google Analytics properties for a pending connect |
| [**list_google_business_categories**](ConnectApi.md#list_google_business_categories) | **GET** /v1/accounts/{accountId}/gmb-categories | List Google Business Profile categories |
| [**list_google_business_locations**](ConnectApi.md#list_google_business_locations) | **GET** /v1/connect/googlebusiness/locations | List Google Business Profile locations |
| [**list_google_search_console_sites**](ConnectApi.md#list_google_search_console_sites) | **GET** /v1/connect/googlesearchconsole/sites | List Search Console sites for a pending connect |
| [**list_instagram_pages**](ConnectApi.md#list_instagram_pages) | **GET** /v1/connect/instagram/select-account | List Pages with a linked Instagram account |
| [**list_linked_in_organizations**](ConnectApi.md#list_linked_in_organizations) | **GET** /v1/connect/linkedin/organizations | List LinkedIn orgs |
| [**list_o_auth_apps**](ConnectApi.md#list_o_auth_apps) | **GET** /v1/connect/oauth-apps | List your OAuth apps |
| [**list_org_connection_users**](ConnectApi.md#list_org_connection_users) | **GET** /v1/org-connections/{orgConnectionId}/users | List an organization&#39;s users |
| [**list_org_connections**](ConnectApi.md#list_org_connections) | **GET** /v1/org-connections | List organization connections |
| [**list_pinterest_boards_for_selection**](ConnectApi.md#list_pinterest_boards_for_selection) | **GET** /v1/connect/pinterest/select-board | List Pinterest boards |
| [**list_slack_channels**](ConnectApi.md#list_slack_channels) | **GET** /v1/connect/slack | List Slack channels for the channel picker |
| [**list_snapchat_profiles**](ConnectApi.md#list_snapchat_profiles) | **GET** /v1/connect/snapchat/select-profile | List Snapchat profiles |
| [**list_whats_app_phone_numbers**](ConnectApi.md#list_whats_app_phone_numbers) | **GET** /v1/connect/whatsapp/select-phone-number | List numbers for selection |
| [**resync_page_webhook_subscription**](ConnectApi.md#resync_page_webhook_subscription) | **POST** /v1/accounts/{accountId}/webhook-subscription | Re-subscribe an account to Zernio&#39;s webhooks |
| [**search_google_business_locations**](ConnectApi.md#search_google_business_locations) | **POST** /v1/accounts/{accountId}/gmb-locations/search | Search existing Google listings |
| [**select_campaign_manager_profile**](ConnectApi.md#select_campaign_manager_profile) | **POST** /v1/connect/campaignmanager360/select-profile | Connect the chosen Campaign Manager 360 profile |
| [**select_facebook_page**](ConnectApi.md#select_facebook_page) | **POST** /v1/connect/facebook/select-page | Select Facebook page |
| [**select_google_analytics_property**](ConnectApi.md#select_google_analytics_property) | **POST** /v1/connect/googleanalytics/select-property | Connect the chosen Google Analytics property |
| [**select_google_business_location**](ConnectApi.md#select_google_business_location) | **POST** /v1/connect/googlebusiness/select-location | Select Google Business Profile location |
| [**select_google_search_console_site**](ConnectApi.md#select_google_search_console_site) | **POST** /v1/connect/googlesearchconsole/select-site | Connect the chosen Search Console site |
| [**select_instagram_account**](ConnectApi.md#select_instagram_account) | **POST** /v1/connect/instagram/select-account | Select the Page whose Instagram account to connect |
| [**select_linked_in_organization**](ConnectApi.md#select_linked_in_organization) | **POST** /v1/connect/linkedin/select-organization | Select LinkedIn org |
| [**select_pinterest_board**](ConnectApi.md#select_pinterest_board) | **POST** /v1/connect/pinterest/select-board | Select Pinterest board |
| [**select_snapchat_profile**](ConnectApi.md#select_snapchat_profile) | **POST** /v1/connect/snapchat/select-profile | Select Snapchat profile |
| [**set_reddit_post_flair**](ConnectApi.md#set_reddit_post_flair) | **POST** /v1/accounts/{accountId}/reddit-flairs | Set Reddit post flair |
| [**start_microsoft_admin_consent**](ConnectApi.md#start_microsoft_admin_consent) | **GET** /v1/connect/microsoft/admin-consent | Admin-consent link for a Microsoft tenant |
| [**test_o_auth_app**](ConnectApi.md#test_o_auth_app) | **POST** /v1/connect/oauth-apps/{appId}/test | Check an OAuth app&#39;s keys |
| [**update_connect_custom_domain**](ConnectApi.md#update_connect_custom_domain) | **PATCH** /v1/connect/custom-domains/{domainId} | Turn a custom domain on or off for connect |
| [**update_connect_welcome_screen**](ConnectApi.md#update_connect_welcome_screen) | **PUT** /v1/connect/welcome-screen | Save the welcome screen |
| [**update_facebook_page**](ConnectApi.md#update_facebook_page) | **PUT** /v1/accounts/{accountId}/facebook-page | Update Facebook page |
| [**update_gmb_location**](ConnectApi.md#update_gmb_location) | **PUT** /v1/accounts/{accountId}/gmb-locations | Update Google Business Profile location |
| [**update_linked_in_organization**](ConnectApi.md#update_linked_in_organization) | **PUT** /v1/accounts/{accountId}/linkedin-organization | Switch LinkedIn account type |
| [**update_o_auth_app**](ConnectApi.md#update_o_auth_app) | **PATCH** /v1/connect/oauth-apps/{appId} | Update an OAuth app |
| [**update_org_connection**](ConnectApi.md#update_org_connection) | **PATCH** /v1/org-connections/{orgConnectionId} | Update an organization connection |
| [**update_pinterest_boards**](ConnectApi.md#update_pinterest_boards) | **PUT** /v1/accounts/{accountId}/pinterest-boards | Set default Pinterest board |
| [**update_reddit_subreddits**](ConnectApi.md#update_reddit_subreddits) | **PUT** /v1/accounts/{accountId}/reddit-subreddits | Set default subreddit |
| [**update_youtube_default_playlist**](ConnectApi.md#update_youtube_default_playlist) | **PUT** /v1/accounts/{accountId}/youtube-playlists | Set default YouTube playlist |
| [**verify_connect_custom_domain**](ConnectApi.md#verify_connect_custom_domain) | **POST** /v1/connect/custom-domains/{domainId}/verify | Check a custom domain&#39;s DNS records now |
| [**verify_org_connection**](ConnectApi.md#verify_org_connection) | **POST** /v1/org-connections/{orgConnectionId}/verify | Verify an organization connection |
| [**vote_reddit_thing**](ConnectApi.md#vote_reddit_thing) | **POST** /v1/accounts/{accountId}/reddit-vote | Vote on a Reddit post or comment |


## add_org_connection_mailbox

> <InlineObject3> add_org_connection_mailbox(org_connection_id, add_org_connection_mailbox_request)

Add a mailbox from an organization connection

Adds one mailbox from an active organization connection, with no sign-in from its user. It becomes a `google` or `microsoft` account on the connection's profile and works with every email, calendar, files and contacts endpoint.  `201` for a new account, `200` when the address was already on the profile and now runs on the organization grant. `account.connected` fires. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
org_connection_id = 'org_connection_id_example' # String | 
add_org_connection_mailbox_request = Zernio::AddOrgConnectionMailboxRequest.new({email: 'email_example'}) # AddOrgConnectionMailboxRequest | 

begin
  # Add a mailbox from an organization connection
  result = api_instance.add_org_connection_mailbox(org_connection_id, add_org_connection_mailbox_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->add_org_connection_mailbox: #{e}"
end
```

#### Using the add_org_connection_mailbox_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InlineObject3>, Integer, Hash)> add_org_connection_mailbox_with_http_info(org_connection_id, add_org_connection_mailbox_request)

```ruby
begin
  # Add a mailbox from an organization connection
  data, status_code, headers = api_instance.add_org_connection_mailbox_with_http_info(org_connection_id, add_org_connection_mailbox_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InlineObject3>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->add_org_connection_mailbox_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **org_connection_id** | **String** |  |  |
| **add_org_connection_mailbox_request** | [**AddOrgConnectionMailboxRequest**](AddOrgConnectionMailboxRequest.md) |  |  |

### Return type

[**InlineObject3**](InlineObject3.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## assign_google_business_location

> <AssignGoogleBusinessLocation200Response> assign_google_business_location(account_id, assign_google_business_location_request)

Assign Google Business Profile location to another profile

Connect a Google Business Profile location onto a DIFFERENT profile by reusing the OAuth grant from an already-connected Google Business Profile account, with no browser and no re-authorization.  Built for agencies whose single Google account has manager access to many client locations and who run one profile per client:  1. Connect one location the normal way (browser OAuth). 2. Bulk-assign the rest onto each client's profile via this endpoint.  ### Parameters  - The path `accountId` is a SOURCE connected Google Business Profile account (the token holder). - The body `profileId` is the TARGET profile, which may already hold other locations.  Assigning a location the target profile already holds refreshes that account. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | A source connected Google Business Profile account whose OAuth grant is reused.
assign_google_business_location_request = Zernio::AssignGoogleBusinessLocationRequest.new({profile_id: 'profile_id_example', selected_location_id: 'selected_location_id_example'}) # AssignGoogleBusinessLocationRequest | 

begin
  # Assign Google Business Profile location to another profile
  result = api_instance.assign_google_business_location(account_id, assign_google_business_location_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->assign_google_business_location: #{e}"
end
```

#### Using the assign_google_business_location_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AssignGoogleBusinessLocation200Response>, Integer, Hash)> assign_google_business_location_with_http_info(account_id, assign_google_business_location_request)

```ruby
begin
  # Assign Google Business Profile location to another profile
  data, status_code, headers = api_instance.assign_google_business_location_with_http_info(account_id, assign_google_business_location_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AssignGoogleBusinessLocation200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->assign_google_business_location_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | A source connected Google Business Profile account whose OAuth grant is reused. |  |
| **assign_google_business_location_request** | [**AssignGoogleBusinessLocationRequest**](AssignGoogleBusinessLocationRequest.md) |  |  |

### Return type

[**AssignGoogleBusinessLocation200Response**](AssignGoogleBusinessLocation200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## complete_meta_ads_business_login

> complete_meta_ads_business_login(state, opts)

Complete Meta business login

Finishes a Meta business login after the user approves access, connects the Meta ads account and sends them back to your app.  This is the Facebook Login for Business redirect target. Meta supplies the single-use authorization code and the authenticated state returned by connectAds. No bearer token is sent by the browser.  The state expires after 30 minutes and binds the user, profile, Page selection and ad-account scope.  ### Outcomes  - Success reconnects only metaads and redirects to the original redirect_url. - Invalid state returns 400. - Inaccessible profiles or missing ads access cannot connect. - Dashboard logins with several Pages redirect to the Facebook Page picker with an encrypted selectionToken valid for ten minutes. Listing and selecting require the initiating user and current profile access.  No plaintext platform token is returned to the browser. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'

api_instance = Zernio::ConnectApi.new
state = 'ENCRYPTED_STATE' # String | Authenticated state from the initial connectAds response.
opts = {
  code: 'code_example', # String | Single-use authorization code returned by Meta.
  error: 'error_example' # String | Meta authorization error when the user declines the dialog.
}

begin
  # Complete Meta business login
  api_instance.complete_meta_ads_business_login(state, opts)
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->complete_meta_ads_business_login: #{e}"
end
```

#### Using the complete_meta_ads_business_login_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> complete_meta_ads_business_login_with_http_info(state, opts)

```ruby
begin
  # Complete Meta business login
  data, status_code, headers = api_instance.complete_meta_ads_business_login_with_http_info(state, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->complete_meta_ads_business_login_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **state** | **String** | Authenticated state from the initial connectAds response. |  |
| **code** | **String** | Single-use authorization code returned by Meta. | [optional] |
| **error** | **String** | Meta authorization error when the user declines the dialog. | [optional] |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## complete_telegram_connect

> <CompleteTelegramConnect200Response> complete_telegram_connect(code)

Check Telegram status

Poll this endpoint to check if a Telegram access code has been used to connect a channel/group. Recommended polling interval: 3 seconds. Status values: pending (waiting for user), connected (channel/group linked), expired (generate a new code). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
code = 'ZRN-ABC123' # String | The access code to check status for

begin
  # Check Telegram status
  result = api_instance.complete_telegram_connect(code)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->complete_telegram_connect: #{e}"
end
```

#### Using the complete_telegram_connect_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CompleteTelegramConnect200Response>, Integer, Hash)> complete_telegram_connect_with_http_info(code)

```ruby
begin
  # Check Telegram status
  data, status_code, headers = api_instance.complete_telegram_connect_with_http_info(code)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CompleteTelegramConnect200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->complete_telegram_connect_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **code** | **String** | The access code to check status for |  |

### Return type

[**CompleteTelegramConnect200Response**](CompleteTelegramConnect200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## complete_whats_app_phone_selection

> <CompleteWhatsAppPhoneSelection200Response> complete_whats_app_phone_selection(complete_whats_app_phone_selection_request, opts)

Complete number selection

Bind a specific WhatsApp phone number to the Zernio profile after the user picks one from `listWhatsAppPhoneNumbers`. Exchanges the short-lived OAuth token for a long-lived token, subscribes the WABA to webhooks, and creates the SocialAccount. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
complete_whats_app_phone_selection_request = Zernio::CompleteWhatsAppPhoneSelectionRequest.new({profile_id: 'profile_id_example', phone_number_id: 'phone_number_id_example', waba_id: 'waba_id_example'}) # CompleteWhatsAppPhoneSelectionRequest | 
opts = {
  x_connect_token: 'x_connect_token_example', # String | Alternative auth for API users' end customers
  x_temp_token: 'x_temp_token_example' # String | The OAuth user token, in place of the tempToken query parameter. Prefer it: a query string is written to request logs along the way.
}

begin
  # Complete number selection
  result = api_instance.complete_whats_app_phone_selection(complete_whats_app_phone_selection_request, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->complete_whats_app_phone_selection: #{e}"
end
```

#### Using the complete_whats_app_phone_selection_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CompleteWhatsAppPhoneSelection200Response>, Integer, Hash)> complete_whats_app_phone_selection_with_http_info(complete_whats_app_phone_selection_request, opts)

```ruby
begin
  # Complete number selection
  data, status_code, headers = api_instance.complete_whats_app_phone_selection_with_http_info(complete_whats_app_phone_selection_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CompleteWhatsAppPhoneSelection200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->complete_whats_app_phone_selection_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **complete_whats_app_phone_selection_request** | [**CompleteWhatsAppPhoneSelectionRequest**](CompleteWhatsAppPhoneSelectionRequest.md) |  |  |
| **x_connect_token** | **String** | Alternative auth for API users&#39; end customers | [optional] |
| **x_temp_token** | **String** | The OAuth user token, in place of the tempToken query parameter. Prefer it: a query string is written to request logs along the way. | [optional] |

### Return type

[**CompleteWhatsAppPhoneSelection200Response**](CompleteWhatsAppPhoneSelection200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## configure_tik_tok_ads_brand_identity

> <ConfigureTikTokAdsBrandIdentity200Response> configure_tik_tok_ads_brand_identity(configure_tik_tok_ads_brand_identity_request)

Set TikTok brand identity

Set or update the Brand Identity (display name + avatar) for a `tiktokads` SocialAccount.  TikTok requires every ad to carry an `identity_id + identity_type` pair. The Brand Identity is the CUSTOMIZED_USER alternative to attributing ads to a real @username (TT_USER).  ### What this route does  1. Uploads the supplied image to TikTok. 2. Creates the identity via `/v2/identity/create/`. 3. Caches the resulting `identity_id` on the account, so subsequent `POST /v1/ads/create` calls can opt into it via `identityType: 'CUSTOMIZED_USER'`.  ### Linked accounts  Configurable on every `tiktokads` account, including linked-mode ones (those with a posting account on the same profile).  Configuration is idempotent and harmless when posting is also connected. The default ad-create path still prefers TT_USER, and CUSTOMIZED_USER is only used per-ad when the caller explicitly opts in.  ### Updating an identity  TikTok identities are immutable post-creation. Re-saving creates a new identity on TikTok and swaps the cached id. The old identity stays orphaned on TikTok's side (harmless, no billing impact).  Alternative: pass `brandIdentity` directly on `POST /v1/ads/create` to configure on first ad creation in a single round-trip. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
configure_tik_tok_ads_brand_identity_request = Zernio::ConfigureTikTokAdsBrandIdentityRequest.new({account_id: 'account_id_example', display_name: 'display_name_example', image_url: 'image_url_example'}) # ConfigureTikTokAdsBrandIdentityRequest | 

begin
  # Set TikTok brand identity
  result = api_instance.configure_tik_tok_ads_brand_identity(configure_tik_tok_ads_brand_identity_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->configure_tik_tok_ads_brand_identity: #{e}"
end
```

#### Using the configure_tik_tok_ads_brand_identity_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConfigureTikTokAdsBrandIdentity200Response>, Integer, Hash)> configure_tik_tok_ads_brand_identity_with_http_info(configure_tik_tok_ads_brand_identity_request)

```ruby
begin
  # Set TikTok brand identity
  data, status_code, headers = api_instance.configure_tik_tok_ads_brand_identity_with_http_info(configure_tik_tok_ads_brand_identity_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConfigureTikTokAdsBrandIdentity200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->configure_tik_tok_ads_brand_identity_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **configure_tik_tok_ads_brand_identity_request** | [**ConfigureTikTokAdsBrandIdentityRequest**](ConfigureTikTokAdsBrandIdentityRequest.md) |  |  |

### Return type

[**ConfigureTikTokAdsBrandIdentity200Response**](ConfigureTikTokAdsBrandIdentity200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_ad_roll_ads_credentials

> <ConnectAdRollAdsCredentials200Response> connect_ad_roll_ads_credentials(connect_ad_roll_ads_credentials_request)

Connect AdRoll conversions

Connect an AdRoll advertisable with its Advertisable EID, its Pixel EID and the Server Access Token for the AdRoll Conversions and Events API. The token is stored encrypted.  - Your AdRoll account manager (or AdRoll Customer Support) issues the Server Access Token on request. It is not self-serve, and it is not a Personal Access Token. - Both EIDs are in your AdRoll Pixel code (Analytics, Insights, Website, View Pixel), as `adroll_adv_id` and `adroll_pix_id`. - AdRoll cannot check a token without an event, so it is not checked here. A token AdRoll refuses makes the connection ask to be reconnected.  The account then receives the conversion events you forward to it (`POST /v1/events`, forwarding rules).  - Each event needs the AdRoll click id (`clickIds.adct`) or first-party cookie (`clickIds.adroll_fpc`), `ipAddress` and `sourceUrl`. - `PageView`, `Search`, `AddToCart` and `Purchase` map to AdRoll's events; AdRoll's own event names pass through. - AdRoll has no dedup: send each event once, from the server or the AdRoll Pixel.  Ads access is included on usage-based plans; on a legacy plan, switch to usage-based billing. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_ad_roll_ads_credentials_request = Zernio::ConnectAdRollAdsCredentialsRequest.new({access_token: 'access_token_example', advertisable_eid: 'advertisable_eid_example', pixel_eid: 'pixel_eid_example', profile_id: 'profile_id_example'}) # ConnectAdRollAdsCredentialsRequest | 

begin
  # Connect AdRoll conversions
  result = api_instance.connect_ad_roll_ads_credentials(connect_ad_roll_ads_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_ad_roll_ads_credentials: #{e}"
end
```

#### Using the connect_ad_roll_ads_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectAdRollAdsCredentials200Response>, Integer, Hash)> connect_ad_roll_ads_credentials_with_http_info(connect_ad_roll_ads_credentials_request)

```ruby
begin
  # Connect AdRoll conversions
  data, status_code, headers = api_instance.connect_ad_roll_ads_credentials_with_http_info(connect_ad_roll_ads_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectAdRollAdsCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_ad_roll_ads_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_ad_roll_ads_credentials_request** | [**ConnectAdRollAdsCredentialsRequest**](ConnectAdRollAdsCredentialsRequest.md) |  |  |

### Return type

[**ConnectAdRollAdsCredentials200Response**](ConnectAdRollAdsCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_ads

> <ConnectAds200Response> connect_ads(platform, profile_id, opts)

Connect ads for a platform

Starts connecting a platform's ads account, giving you a dedicated ads connection to manage campaigns without touching posting accounts. It creates a dedicated ads SocialAccount for the specified platform.  Ads accounts appear as regular SocialAccount documents with ads platform values (e.g., metaads, tiktokads) in GET /v1/accounts.  ### Meta business login (opt-in)  Set `loginMode=business` for `facebook` or `instagram` to use Facebook Login for Business and a Business Integration System User token. No posting account is created or required.  This mode always returns an authUrl. It returns 503 when the server has no META_ADS_CONFIG_ID. Complete the dialog in a browser.  The callback creates or reconnects only the metaads account, preserving its ID and history. Non-empty successful subscription results replace subscribedAdAccountIds to remove stale grants; an empty result leaves routing unchanged.  #### Reconnecting  A reconnect is accepted when the new grant shares at least one ad account with the existing connection, so re-running the dialog can add, drop or swap ad accounts.  The existing connection's ad accounts are its scopedAdAccountIds plus the previous grant, or the ad accounts its old token can read when neither is stored.  - A grant with zero overlap is refused before changing the account and redirects with `error=invalid_field_value` and `error_reason=reconnect_mismatch` (disconnect and connect again to switch). - When the previous ad accounts cannot be read at all, it redirects with `error=reconnect_required`.  On an accepted reconnect the scope is rebuilt from the new grant:  - `adAccountIds` passed on the re-auth become the scope. - Otherwise a stored scope keeps its ad accounts that are still granted, plus any granted for the first time. - An unscoped connection follows the new grant.  #### Page selection  Pass `pageId` to select a granted Page for creatives and lead forms. Without it, API integrations reuse the previous Page on a reconnect, or bind the first granted Page on a new connection, even when several Pages were granted.  Every granted Page is listed in metadata.availablePages; change the bound Page with PUT /v1/accounts/{accountId}/facebook-page.  Only a Page outside the grant fails (a pageId you passed, or the previous Page on a reconnect without pageId), with `error_reason=page_not_granted` and the granted Page IDs in `error_message`.  Dashboard session logins use the sole current grant automatically, or open the existing Facebook Page picker for several grants, including reconnects. Selection completes the Meta Ads connection.  Meta requires a business portfolio for business login. A grant with no ad accounts (or without the requested ones) fails with `ad_accounts_not_granted`; create a portfolio (https://www.facebook.com/business/help/1710077379203657) and connect again.  Do not send `force` with loginMode=business: it is ignored, since every business login runs the reconnect checks.  #### Result redirects  Success redirects with connected=metaads, profileId and accountId.  Every failure after Meta's dialog redirects to redirect_url (or the dashboard) with `error`, `platform=metaads`, `error_message`, `request_id` and `stage`, plus `is_user_fixable` and `error_reason` when known. `error` is the API error code:  - `invalid_field_value`, with `error_reason`:   - `no_pages_granted`: no Page ticked   - `page_not_granted`: pageId not in the grant   - `ad_accounts_not_granted`: no ad account granted, or not the requested ones (often no business portfolio)   - `reconnect_mismatch`: the grant shares no ad account with the existing connection - `reconnect_account_mismatch`: a `rebind=true` login does not reach the connection's ad account, business or (when it stores neither) Page - `reconnect_required`, `ads_addon_required`, `payment_required` and the profile gates of GET /v1/connect/{platform} - `invalid_state` with `error_reason=state_expired`: after the 30-minute window - `connection_failed`: Meta refuses the code (e.g. a replayed callback) - `meta_ads_authorization_denied`: a denial in the dialog, with the `platform_error*` params  Only a state that cannot be decrypted at all still answers 400 JSON, since it names no redirect_url.  #### Tokens  Business login reports metadata.tokenType=system-user in GET /v1/accounts. Meta sends no expiry, so tokenExpiresAt is absent, and the token is never refreshed. Meta can still revoke it (code 190, subcode 460, 464 or 465, rarely): listen for account.disconnected.  Subsequent classic requests can change the ad-account scope using the business token. force=true (or disconnecting the business connection first) switches the profile to the standard Facebook login; the ads account is then held by the user token.  When the profile's accounts are already one per ad account of a single business login, `adAccountIds` adds an account per new entry. Existing accounts are never de-scoped: disconnect an account to remove its ad account.  With several of those accounts, disconnect each of them instead of passing force=true to switch to the standard Facebook login.  ### Same-token platforms (facebook, instagram, linkedin, pinterest)  The ads SocialAccount (metaads, linkedinads, pinterestads) reuses the OAuth token of the parent posting account, but only when:  - an active parent exists, and - its login asked for the ads permissions: ads_management and ads_read for facebook and instagram, r_ads and rw_ads for linkedin, ads:read and ads:write for pinterest. A read-only ads connection needs only the read one.  In that case no extra OAuth happens and the response is alreadyConnected: true.  When no such parent exists, or the scopes are missing, the endpoint returns an authUrl and a full OAuth round trip is required.  The exception is a linkedin or pinterest ads account that already works: it keeps its own login and answers alreadyConnected, unless accountId names another posting account or scopes asks for more access than it has.  Errors:  - 400 RECONNECT_REQUIRED: a parent exists but carries no token usable for ad accounts - 403 ADS_ADDON_REQUIRED: no ads access (independently of the branch) - 402 PAYMENT_REQUIRED: the billing gate is closed (independently of the branch)  #### Meta Ads needs a Facebook Page  Connecting Meta Ads (via facebook or instagram) requires a Facebook Page. Not because the ad account is read through a Page, but because both parent posting accounts are:  - the facebook flow only offers Pages you manage - the instagram flow with loginMethod=facebook_login only offers Instagram accounts linked to one of those Pages  Without a Page there is no parent account to inherit a token from. A user who manages no Facebook Page cannot complete this connection, and the facebook flow ends with error=no_facebook_pages.  ### Separate-token platforms (tiktok, twitter)  Starts the platform-specific marketing API OAuth flow and creates an ads SocialAccount (tiktokads, xads) with its own token. If the ads account already exists, returns alreadyConnected: true.  - twitter (X Ads): accountId is REQUIRED. There's no ads-only mode, because tweets need to be authored by a real X user. - tiktok: accountId is OPTIONAL.  #### TikTok with or without accountId  - With accountId, the new tiktokads account links to that posting account (parentAccountId set), so Spark Ads + standalone ads using the posting TT_USER identity become available. - Without accountId, ads-only mode kicks in: the new tiktokads account has parentAccountId=null and standalone ads use a synthetic CUSTOMIZED_USER (\"Brand Identity\"). Spark Ads are unavailable because TikTok requires a posting account for them.  The Brand Identity is configured separately via PATCH /v1/connect/tiktok-ads (or inline on POST /v1/ads/create via the brandIdentity field).  ### Standalone platforms (googleads)  Starts the Google Ads OAuth flow and creates a standalone ads SocialAccount (googleads) with no parent.  - If the account already exists and has at least one discovered Google Ads customer account, returns alreadyConnected: true. - When the profile's accounts are already one per ad account of a single Google login, it also returns alreadyConnected: true and adds an account per new `adAccountIds` entry. Existing accounts are never de-scoped, and `accountId` is a reused account. - Accounts of several Google logins return an authUrl to sign in again. - When the existing connection has zero customer accounts (metadata.googleAdsCustomerIds is empty) or is flagged needsReconnection, it returns an authUrl instead. Completing it reconnects the same account (same accountId) and re-runs ad account discovery.  Discovery includes the client accounts under every manager (MCC) the Google user can reach. It also includes Google Ads test accounts, which Google always reports with status CLOSED.  When discovery finds no usable customer account, the callback saves nothing and redirects with `error=google_ads_no_ad_accounts`, `platform=googleads` and an `error_message`.  The message names each customer the Google user can reach and why it was left out (for example CUSTOMER_NOT_ENABLED). Sign in with a Google user that has access to the ad account or to its manager account.  When the user unticks the Google Ads permission on Google's consent screen, the callback saves nothing and redirects with `error=missing_google_permissions`, `platform=googleads`, `is_user_fixable=true` and `missing_scopes`.  An existing connection whose token lacks that permission is flagged needsReconnection, and the health endpoints report \"Google Ads permission not granted\". This endpoint then returns an authUrl for it.  ### Standalone platforms (redditads)  Starts the Reddit Ads OAuth flow (Reddit permissions `adsread`, `adsedit` and `adsconversions`) and creates a standalone ads SocialAccount (redditads) with no parent, separate from any organic `reddit` posting account. It is reached only as `redditads` in the path.  If an active Reddit Ads connection already exists on the profile, is not flagged needsReconnection and holds every one of those permissions, returns alreadyConnected: true. Otherwise it returns an authUrl; completing it reconnects the same account (same accountId).  A connection authorized without `adsconversions` keeps managing ads, but:  - the health endpoints list an issue asking to reconnect Reddit Ads and allow every permission - the Conversions API answers 403 `reconnect_required` - this endpoint returns an authUrl for it  Discovery lists every Reddit ad account the Reddit user can reach. The callback redirects with `platform=redditads` and:  - `error=reddit_ads_scope_not_granted`: the user unticks `adsread` or `adsedit` on Reddit's consent screen (nothing is saved) - `error=reddit_ads_no_ad_accounts`: the user reaches no Reddit ad account  Without `redirect_url` the browser lands on the Zernio dashboard's ad account picker for the new connection.  ### Standalone platforms (microsoftads)  Starts the Microsoft Advertising OAuth flow and creates a standalone ads SocialAccount (microsoftads) with no parent. It is reached only as `microsoftads` in the path.  Microsoft Advertising users sign in with a Microsoft account by default. A user who signs in to ads.microsoft.com with Google passes `identityProvider=google`, and the flow runs on Google's consent screen instead.  If an active Microsoft Ads connection already exists on the profile, is not flagged needsReconnection and was signed in with the same identity provider, returns alreadyConnected: true. Otherwise it returns an authUrl; completing it reconnects the same account (same accountId).  Discovery lists every Microsoft Advertising ad account the user can reach. The callback redirects with `platform=microsoftads` and:  - `error=microsoft_ads_scope_not_granted`: the user declines the Microsoft Advertising permission (nothing is saved) - `error=microsoft_ads_unknown_user`: the account that signed in is not a Microsoft Advertising user, for example a Google user connecting without `identityProvider=google` (nothing is saved) - `error=microsoft_ads_no_ad_accounts`: the user reaches no Microsoft Advertising ad account  Without `redirect_url` the browser lands on the Zernio dashboard's ad account picker for the new connection.  ### Standalone platforms (snapchatads)  Starts the Snap Marketing API OAuth flow and creates a standalone ads SocialAccount (snapchatads) with no parent. It is reached only as `snapchatads` in the path.  A profile that already sends conversions through a pasted Snap Pixel token (POST /v1/connect/snapchat-ads/credentials) keeps that connection: the OAuth upgrades it in place (same accountId) and conversions keep flowing to the same pixel.  Discovery lists every ad account of every Snapchat organization the user belongs to. The callback redirects with `platform=snapchatads` and:  - `error=snapchat_ads_auth_failed`: the user declines on Snapchat's consent screen, or Snapchat refuses the sign-in (nothing is saved) - `error=snapchat_ads_access_denied`: the signed-in Zernio user cannot reach the profile the connect was started for - `error=snapchat_ads_no_ad_accounts`: the user reaches no Snapchat ad account  Without `redirect_url` the browser lands on the Zernio dashboard's ad account picker for the new connection. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
platform = 'facebook' # String | Platform to connect ads for. Only platforms with ads support are accepted.  In classic mode, `instagram` requires an Instagram account connected with loginMethod=facebook_login whose token carries ads_management and ads_read. With an account connected through the default instagram_login flow no ads account can be created; do not use this value for those accounts. 
profile_id = 'profile_id_example' # String | Your Zernio profile ID
opts = {
  identity_provider: 'microsoft', # String | Microsoft Ads only. How the user signs in to Microsoft Advertising: `google` for a Microsoft Advertising login that is a Google account. `google` on any other platform returns 400 `invalid_field_value`.
  login_mode: 'classic', # String | Meta ads authorization mode. Business login is opt-in for Facebook and Instagram; classic preserves the posting-account flow.
  permission_level: 'full', # String | Business login only. Ad-account permission the connection's system user will hold.  - `full`: asks the owner for Full control (MANAGE). Required to create pixels and other account-level assets through Zernio. - `advertise`: asks for Manage campaigns (ADVERTISE), enough for campaigns, ad sets, creatives, ads, media and reporting. For owners who will not grant billing-level control to an integration.  Either way, Meta only lets a business admin complete the grant. 503 if the advertise configuration is not set up. 
  scopes: 'ads', # String | `ads_only` (facebook only) connects full ads access with a consent screen that asks only for the ads permissions. Leaving `scopes` out or passing `ads` keeps the full consent.  - Asked: `pages_show_list` and `pages_read_engagement` (the Page picker), `business_management`, `pages_manage_metadata` (Lead Ads webhooks), `ads_management`, `ads_read`, `leads_retrieval`, `pages_manage_ads` and `instagram_basic`. - Left out: Page posting, comments, messaging and Page insights (`pages_manage_posts`, `pages_manage_engagement`, `pages_read_user_content`, `pages_messaging`, `page_events`, `read_insights`). Ad accounts, campaigns, audiences, lead forms and Instagram placements work as with `ads`. - 400 `INVALID_FIELD_VALUE` (`param: scopes`) on other platforms and with `loginMode=business`. For Instagram ads use `facebook`: both land on the same Meta ads connection. - 409 `INVALID_RESOURCE_STATE` (`param: scopes`) when the profile's Facebook account posts or holds more than ads and must sign in again (`force=true`, or a token that needs a reconnect). Connect with `scopes=ads` instead: without `force`, it reuses that account's token when the token already holds the ads permissions. - A headless connect passes `scopes` from its `select_page` redirect on to `POST /v1/connect/facebook/select-page`.  `ads_read` connects read-only: every ad write through the connection answers 403 `ads_connection_read_only`, and reads and insights work as usual.  - facebook, linkedin and pinterest: the platform is asked only for its ads read scopes (Meta `ads_read`, LinkedIn `r_ads` and `r_ads_reporting`, Pinterest `ads:read` and `pins:read`) and the scopes every connect on it asks for (Meta `pages_show_list` and `pages_read_engagement`). - googleads, microsoftads, snapchatads, tiktok and twitter have no read-only OAuth scope: the consent screen is the same as for `ads`, and only Zernio enforces read-only. For Amazon Ads pass `scopes=ads_read` on `GET /v1/connect/amazonads`. - 400 `INVALID_FIELD_VALUE` (`param: scopes`) on other platforms and with `loginMode=business`. For Meta use `facebook`: the Instagram variant of the login always asks for Page permissions, and both land on the same Meta ads connection.  A reconnect never narrows: `ads_read` on a full connection keeps it full, and an explicit `ads` gives a read-only one write access. Leaving `scopes` out connects with full access the first time and keeps the connection's access on a reconnect.  When the profile's posting account holds more than `ads_read` and must sign in again, the request answers 409 `INVALID_RESOURCE_STATE` (`param: scopes`). Add `ads_read` to that account first with `GET /v1/connect/{platform}?scopes=<its areas>,ads_read`. 
  page_id: '811889972008357', # String | Business login only. Facebook Page ID to select from the token grants for ad creatives and lead forms. A business login must grant at least one Page: a grant without one redirects with error=invalid_field_value and error_reason=no_pages_granted.
  account_id: 'account_id_example', # String | Existing SocialAccount ID.  - `twitter` (X Ads): required. - `tiktok`: optional. Omit it for ads-only mode (no TikTok posting account linked; ad creation uses a Brand Identity instead of a TT_USER). - Same-token platforms (`facebook`, `instagram`, `linkedin`, `pinterest`): picks which posting account the ads connection uses when the profile holds several of that platform. With one, it can be omitted. - Standalone platforms (`googleads`, `redditads`, `microsoftads`, `snapchatads`): ignored.  On same-token platforms, an id that names no active account of the platform on the profile is ignored. Exception: with `force=true`, when it names the posting account the profile's ads connection hangs off, that account is no longer connected.  In that case the call returns 409 `reconnect_required` instead of reconnecting another account. Reconnect it via GET /v1/connect/{platform} first. 
  redirect_url: 'redirect_url_example', # String | Custom URL the browser is sent to once the OAuth flow finishes. When omitted, the browser lands on the Zernio dashboard. Honored on every ads platform, including the separate-token (`tiktok`, `twitter`) and standalone (`googleads`, `redditads`, `microsoftads`) flows.  MUST be an absolute http(s) URL or a custom app scheme for mobile deeplinks (e.g. myapp://callback). A relative path is rejected with 400 INVALID_REDIRECT_URL.  On success:  - `tiktok`: lands on the URL unchanged. - `twitter`, `googleads`, `redditads`, `microsoftads` and `snapchatads`: append `connected` (the ads platform id: `xads`, `googleads`, `redditads`, `microsoftads` or `snapchatads`), `profileId`, `accountId` (the ads connection) and `username`. - Same-token platforms (`facebook`, `instagram`, `linkedin`, `pinterest`): append `connected`, `profileId`, `accountId`, `username` and, on API-key calls, `connect_token`.  On failure the same error contract applies as on GET /v1/connect/{platform}: `error` and `platform` are always appended, other params are optional, and the value list there is not exhaustive.  On the tiktok, twitter, googleads, redditads, microsoftads and snapchatads flows, `platform` carries the ads platform id (`tiktokads`, `xads`, `googleads`, `redditads`, `microsoftads`, `snapchatads`), not the value used in the request path. 
  headless: true, # Boolean | Enable headless mode (same-token platforms only)
  force: true, # Boolean | Force a fresh OAuth even when an account already exists.  Normally the endpoint returns `alreadyConnected: true` whenever a connected account is found, keyed off its active state rather than token liveness. On linkedin, a login without the ads permissions gets an `authUrl` instead.  Set `force=true` to skip that check and always receive an `authUrl`. Completing the returned OAuth refreshes the stored token on the existing posting and ads accounts in place.  An `alreadyConnected` response re-runs ad discovery and webhook subscriptions in the background at most once every 15 minutes per ads account (always when the call changes the ad-account scope), so it is not a sync trigger.  To check the connection's health, read GET /v1/ads/accounts?accountId=<ads account ID>. 
  rebind: true, # Boolean | Moves an existing Meta connection to the Facebook user who completes this login, keeping its accountId and history. Only the workspace owner or an admin with access to every profile can rebind, through a dashboard session or a full-scope API key with write access; any other caller gets 403 `insufficient_permissions`.  `accountId` is required (400 `missing_required_field`), and other platforms answer 400 `invalid_field_value`.  With `loginMode=business` (facebook or instagram), `accountId` is the Meta Ads connection to move (404 `account_not_found` when it is not one on this profile). On the classic login (facebook only), it is the profile's Facebook account to move (400 `invalid_field_value` otherwise).  Nothing changes unless the new login reaches what the connection stores. With business login, that is the connection's own ad account on a connection per ad account, else its business or one of its known ad accounts, and its Page only when it stores none of those.  Otherwise business login redirects with `error=reconnect_account_mismatch`. On the classic login the same Page must be picked, else POST /v1/connect/facebook/select-page answers 409 `reconnect_account_mismatch`. 
  ad_account_id: 'act_1330190928038136', # String | Scopes ad sync to a single platform ad account. Without it, sync covers every ad account the connected token can see. For multiple accounts use `adAccountIds` instead.  Supported on:  - `facebook`/`instagram` (Meta): `act_<digits>`. - `linkedin`: bare numeric sponsored-account id. - `googleads`: bare customer id digits. - `redditads`: Reddit ad account id, `a2_<id>` or `t2_<id>`. - `microsoftads`: bare numeric account id (the Id, not the account number). - `snapchatads`: Snapchat ad account UUID. - `twitter` (X Ads): base36 account id. - `tiktok` (TikTok Ads): numeric advertiser id.  `pinterest` has no ads discovery, so it ignores it.  **Meta validation** against the connected token:  - An id the token cannot see returns 400 `invalid_field_value`. - An id it can see but that Meta marks unusable for ads (disabled, closed, under risk review, settlement pending) returns 400 `ad_account_unusable` with `details.accountStatus` (Meta's `account_status`) and, when Meta gives one, `details.disableReason`. - Unsettled and in-grace accounts are accepted, matching the `selectable` flag of `GET /v1/ads/accounts`.  **Effects**: setting a scope removes already synced ads, campaigns, ad sets and keywords from de-scoped ad accounts. On Meta it also decides which ad accounts Zernio subscribes to ad-account webhooks: only the scoped ones, instead of every ad account the login can reach.  **Through OAuth**: on Meta the scope is kept when this call returns an `authUrl`, so the Meta Ads account created after OAuth is scoped (only its scoped ad accounts synced and subscribed) from the start.  On `googleads`, `redditads`, `microsoftads` and `snapchatads` it is kept through OAuth when `redirect_url` is set, so the new connection syncs only scoped ad accounts from the first sync.  On `tiktok` it is kept through OAuth with or without `redirect_url`. The TikTok Ads connection holds only the scoped advertisers from the first sync, and is named after the first of them. Its `platformUserId` and cached Brand Identity follow that advertiser too.  A TikTok login otherwise reaches every advertiser of every Business Center it belongs to. Advertisers the login does not reach are ignored; when it reaches none of them, the connection keeps every advertiser.  On an existing TikTok Ads connection, ids it does not reach are ignored, and a list it reaches none of returns 400 `invalid_field_value`. A reconnect keeps the stored scope, minus advertisers the new login no longer reaches.  **Reconnects**: business-login reconnects preserve the existing scope; supplied IDs are checked against the new grant. To change the scope after migration, call this endpoint with the IDs and omit loginMode. 
  ad_account_ids: ['inner_example'], # Array<String> | Scope ad sync to multiple platform ad accounts (same platform support and id shapes as `adAccountId`). Repeat the param (`?adAccountIds=act_1&adAccountIds=act_2`) or comma-separate (`?adAccountIds=act_1,act_2`).  - Persisted server-side. On a connection not split into one account per ad account, the latest call wins, and de-scoped ad accounts have their synced ads, campaigns, ad sets and keywords removed. - Where ad accounts are already split into one account each, the call only adds accounts for new ids and never removes one (disconnect that account instead). - At most 25 ids per call; more returns 400 `invalid_field_value` (`param: adAccountIds`). - Meta, Google, LinkedIn, X, Reddit, Microsoft, TikTok and Snapchat: the first call with `adAccountIds` (or `adAccountId`) on a connection not split yet turns it into one account per ad account. - The connection keeps its `accountId` for the first id. Each other id gets its own account with the same token, listed in GET /v1/accounts. - If the profile already holds an account for that first ad account (an earlier connect), that account is deleted and replaced by the connection: its posts move to the connection and its old `accountId` returns 404. - On Meta only the scoped ad accounts get webhook subscriptions, including when the call starts a fresh OAuth. - On Meta, ad accounts left out of the scope are unsubscribed from Zernio's ad-account webhooks (unless another connection still holds them) and are no longer stored, so syncs do not add them back. `GET /v1/ads/accounts` lists them (`selected: false`) only with `live=true`; passing them again reselects them. - On TikTok, advertisers left out of the scope are no longer synced or stored either, and are listed (`selected: false`) only with `live=true`. - On TikTok, pixels, tracking tags, offline events, targeting search and Brand Identity default to the first selected advertiser. A TikTok Ads connection with no scope keeps every advertiser the login reaches, as before. - Omitting both `adAccountId` and `adAccountIds` keeps any previously persisted scope unchanged (no scope means every reachable ad account). 
  welcome: true, # Boolean | When `true`, `authUrl` opens on the Zernio-hosted welcome screen with your brand, as on GET /v1/connect/{platform}, naming the ads platform (\"<brandName> wants to connect to your Meta Ads\").  - With no `redirect_url`, the flow ends on the branded result page instead of the Zernio dashboard. - Shown only with `welcome=true`: the workspace's saved \"on by default\" (`PUT /v1/connect/welcome-screen`) applies to GET /v1/connect/{platform} only, so ads links behave as before unless you opt in. The saved brand still fills in what the call leaves out. - Without `adAccountId` or `adAccountIds`, on Meta, Google, LinkedIn, X, Reddit, Microsoft and TikTok, the user then picks the ad accounts to connect on a branded Zernio-hosted page (skipped when the login reaches only one). On Meta and TikTok that page starts with no ad account selected and offers Select all. - After that page the flow ends on your `redirect_url` with `connected` set to the ads platform and `accountId` to the ads connection. - Cannot be combined with `headless=true` (400 `INVALID_FIELD_VALUE`). - Responses with `alreadyConnected: true` carry no `authUrl`, so they show no screen. 
  brand_name: 'brand_name_example', # String | Welcome screen only: your product name in its heading. Same rules as on GET /v1/connect/{platform}.
  logo_url: 'logo_url_example', # String | Welcome screen only: https URL of your square logo. Rejected with 400 `INVALID_FIELD_VALUE` when the welcome screen is not shown.
  primary_color: 'primary_color_example', # String | Welcome screen only: hex colour (`#RRGGBB`) of its button.
  welcome_theme: 'welcome_theme_example' # String | Welcome screen only: a URL-encoded JSON object restyling and rewording the welcome screen and the result page, with the keys documented on GET /v1/connect/{platform}. Rejected when the welcome screen is not shown.
}

begin
  # Connect ads for a platform
  result = api_instance.connect_ads(platform, profile_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_ads: #{e}"
end
```

#### Using the connect_ads_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectAds200Response>, Integer, Hash)> connect_ads_with_http_info(platform, profile_id, opts)

```ruby
begin
  # Connect ads for a platform
  data, status_code, headers = api_instance.connect_ads_with_http_info(platform, profile_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectAds200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_ads_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **platform** | **String** | Platform to connect ads for. Only platforms with ads support are accepted.  In classic mode, &#x60;instagram&#x60; requires an Instagram account connected with loginMethod&#x3D;facebook_login whose token carries ads_management and ads_read. With an account connected through the default instagram_login flow no ads account can be created; do not use this value for those accounts.  |  |
| **profile_id** | **String** | Your Zernio profile ID |  |
| **identity_provider** | **String** | Microsoft Ads only. How the user signs in to Microsoft Advertising: &#x60;google&#x60; for a Microsoft Advertising login that is a Google account. &#x60;google&#x60; on any other platform returns 400 &#x60;invalid_field_value&#x60;. | [optional][default to &#39;microsoft&#39;] |
| **login_mode** | **String** | Meta ads authorization mode. Business login is opt-in for Facebook and Instagram; classic preserves the posting-account flow. | [optional][default to &#39;classic&#39;] |
| **permission_level** | **String** | Business login only. Ad-account permission the connection&#39;s system user will hold.  - &#x60;full&#x60;: asks the owner for Full control (MANAGE). Required to create pixels and other account-level assets through Zernio. - &#x60;advertise&#x60;: asks for Manage campaigns (ADVERTISE), enough for campaigns, ad sets, creatives, ads, media and reporting. For owners who will not grant billing-level control to an integration.  Either way, Meta only lets a business admin complete the grant. 503 if the advertise configuration is not set up.  | [optional][default to &#39;full&#39;] |
| **scopes** | **String** | &#x60;ads_only&#x60; (facebook only) connects full ads access with a consent screen that asks only for the ads permissions. Leaving &#x60;scopes&#x60; out or passing &#x60;ads&#x60; keeps the full consent.  - Asked: &#x60;pages_show_list&#x60; and &#x60;pages_read_engagement&#x60; (the Page picker), &#x60;business_management&#x60;, &#x60;pages_manage_metadata&#x60; (Lead Ads webhooks), &#x60;ads_management&#x60;, &#x60;ads_read&#x60;, &#x60;leads_retrieval&#x60;, &#x60;pages_manage_ads&#x60; and &#x60;instagram_basic&#x60;. - Left out: Page posting, comments, messaging and Page insights (&#x60;pages_manage_posts&#x60;, &#x60;pages_manage_engagement&#x60;, &#x60;pages_read_user_content&#x60;, &#x60;pages_messaging&#x60;, &#x60;page_events&#x60;, &#x60;read_insights&#x60;). Ad accounts, campaigns, audiences, lead forms and Instagram placements work as with &#x60;ads&#x60;. - 400 &#x60;INVALID_FIELD_VALUE&#x60; (&#x60;param: scopes&#x60;) on other platforms and with &#x60;loginMode&#x3D;business&#x60;. For Instagram ads use &#x60;facebook&#x60;: both land on the same Meta ads connection. - 409 &#x60;INVALID_RESOURCE_STATE&#x60; (&#x60;param: scopes&#x60;) when the profile&#39;s Facebook account posts or holds more than ads and must sign in again (&#x60;force&#x3D;true&#x60;, or a token that needs a reconnect). Connect with &#x60;scopes&#x3D;ads&#x60; instead: without &#x60;force&#x60;, it reuses that account&#39;s token when the token already holds the ads permissions. - A headless connect passes &#x60;scopes&#x60; from its &#x60;select_page&#x60; redirect on to &#x60;POST /v1/connect/facebook/select-page&#x60;.  &#x60;ads_read&#x60; connects read-only: every ad write through the connection answers 403 &#x60;ads_connection_read_only&#x60;, and reads and insights work as usual.  - facebook, linkedin and pinterest: the platform is asked only for its ads read scopes (Meta &#x60;ads_read&#x60;, LinkedIn &#x60;r_ads&#x60; and &#x60;r_ads_reporting&#x60;, Pinterest &#x60;ads:read&#x60; and &#x60;pins:read&#x60;) and the scopes every connect on it asks for (Meta &#x60;pages_show_list&#x60; and &#x60;pages_read_engagement&#x60;). - googleads, microsoftads, snapchatads, tiktok and twitter have no read-only OAuth scope: the consent screen is the same as for &#x60;ads&#x60;, and only Zernio enforces read-only. For Amazon Ads pass &#x60;scopes&#x3D;ads_read&#x60; on &#x60;GET /v1/connect/amazonads&#x60;. - 400 &#x60;INVALID_FIELD_VALUE&#x60; (&#x60;param: scopes&#x60;) on other platforms and with &#x60;loginMode&#x3D;business&#x60;. For Meta use &#x60;facebook&#x60;: the Instagram variant of the login always asks for Page permissions, and both land on the same Meta ads connection.  A reconnect never narrows: &#x60;ads_read&#x60; on a full connection keeps it full, and an explicit &#x60;ads&#x60; gives a read-only one write access. Leaving &#x60;scopes&#x60; out connects with full access the first time and keeps the connection&#39;s access on a reconnect.  When the profile&#39;s posting account holds more than &#x60;ads_read&#x60; and must sign in again, the request answers 409 &#x60;INVALID_RESOURCE_STATE&#x60; (&#x60;param: scopes&#x60;). Add &#x60;ads_read&#x60; to that account first with &#x60;GET /v1/connect/{platform}?scopes&#x3D;&lt;its areas&gt;,ads_read&#x60;.  | [optional] |
| **page_id** | **String** | Business login only. Facebook Page ID to select from the token grants for ad creatives and lead forms. A business login must grant at least one Page: a grant without one redirects with error&#x3D;invalid_field_value and error_reason&#x3D;no_pages_granted. | [optional] |
| **account_id** | **String** | Existing SocialAccount ID.  - &#x60;twitter&#x60; (X Ads): required. - &#x60;tiktok&#x60;: optional. Omit it for ads-only mode (no TikTok posting account linked; ad creation uses a Brand Identity instead of a TT_USER). - Same-token platforms (&#x60;facebook&#x60;, &#x60;instagram&#x60;, &#x60;linkedin&#x60;, &#x60;pinterest&#x60;): picks which posting account the ads connection uses when the profile holds several of that platform. With one, it can be omitted. - Standalone platforms (&#x60;googleads&#x60;, &#x60;redditads&#x60;, &#x60;microsoftads&#x60;, &#x60;snapchatads&#x60;): ignored.  On same-token platforms, an id that names no active account of the platform on the profile is ignored. Exception: with &#x60;force&#x3D;true&#x60;, when it names the posting account the profile&#39;s ads connection hangs off, that account is no longer connected.  In that case the call returns 409 &#x60;reconnect_required&#x60; instead of reconnecting another account. Reconnect it via GET /v1/connect/{platform} first.  | [optional] |
| **redirect_url** | **String** | Custom URL the browser is sent to once the OAuth flow finishes. When omitted, the browser lands on the Zernio dashboard. Honored on every ads platform, including the separate-token (&#x60;tiktok&#x60;, &#x60;twitter&#x60;) and standalone (&#x60;googleads&#x60;, &#x60;redditads&#x60;, &#x60;microsoftads&#x60;) flows.  MUST be an absolute http(s) URL or a custom app scheme for mobile deeplinks (e.g. myapp://callback). A relative path is rejected with 400 INVALID_REDIRECT_URL.  On success:  - &#x60;tiktok&#x60;: lands on the URL unchanged. - &#x60;twitter&#x60;, &#x60;googleads&#x60;, &#x60;redditads&#x60;, &#x60;microsoftads&#x60; and &#x60;snapchatads&#x60;: append &#x60;connected&#x60; (the ads platform id: &#x60;xads&#x60;, &#x60;googleads&#x60;, &#x60;redditads&#x60;, &#x60;microsoftads&#x60; or &#x60;snapchatads&#x60;), &#x60;profileId&#x60;, &#x60;accountId&#x60; (the ads connection) and &#x60;username&#x60;. - Same-token platforms (&#x60;facebook&#x60;, &#x60;instagram&#x60;, &#x60;linkedin&#x60;, &#x60;pinterest&#x60;): append &#x60;connected&#x60;, &#x60;profileId&#x60;, &#x60;accountId&#x60;, &#x60;username&#x60; and, on API-key calls, &#x60;connect_token&#x60;.  On failure the same error contract applies as on GET /v1/connect/{platform}: &#x60;error&#x60; and &#x60;platform&#x60; are always appended, other params are optional, and the value list there is not exhaustive.  On the tiktok, twitter, googleads, redditads, microsoftads and snapchatads flows, &#x60;platform&#x60; carries the ads platform id (&#x60;tiktokads&#x60;, &#x60;xads&#x60;, &#x60;googleads&#x60;, &#x60;redditads&#x60;, &#x60;microsoftads&#x60;, &#x60;snapchatads&#x60;), not the value used in the request path.  | [optional] |
| **headless** | **Boolean** | Enable headless mode (same-token platforms only) | [optional][default to false] |
| **force** | **Boolean** | Force a fresh OAuth even when an account already exists.  Normally the endpoint returns &#x60;alreadyConnected: true&#x60; whenever a connected account is found, keyed off its active state rather than token liveness. On linkedin, a login without the ads permissions gets an &#x60;authUrl&#x60; instead.  Set &#x60;force&#x3D;true&#x60; to skip that check and always receive an &#x60;authUrl&#x60;. Completing the returned OAuth refreshes the stored token on the existing posting and ads accounts in place.  An &#x60;alreadyConnected&#x60; response re-runs ad discovery and webhook subscriptions in the background at most once every 15 minutes per ads account (always when the call changes the ad-account scope), so it is not a sync trigger.  To check the connection&#39;s health, read GET /v1/ads/accounts?accountId&#x3D;&lt;ads account ID&gt;.  | [optional][default to false] |
| **rebind** | **Boolean** | Moves an existing Meta connection to the Facebook user who completes this login, keeping its accountId and history. Only the workspace owner or an admin with access to every profile can rebind, through a dashboard session or a full-scope API key with write access; any other caller gets 403 &#x60;insufficient_permissions&#x60;.  &#x60;accountId&#x60; is required (400 &#x60;missing_required_field&#x60;), and other platforms answer 400 &#x60;invalid_field_value&#x60;.  With &#x60;loginMode&#x3D;business&#x60; (facebook or instagram), &#x60;accountId&#x60; is the Meta Ads connection to move (404 &#x60;account_not_found&#x60; when it is not one on this profile). On the classic login (facebook only), it is the profile&#39;s Facebook account to move (400 &#x60;invalid_field_value&#x60; otherwise).  Nothing changes unless the new login reaches what the connection stores. With business login, that is the connection&#39;s own ad account on a connection per ad account, else its business or one of its known ad accounts, and its Page only when it stores none of those.  Otherwise business login redirects with &#x60;error&#x3D;reconnect_account_mismatch&#x60;. On the classic login the same Page must be picked, else POST /v1/connect/facebook/select-page answers 409 &#x60;reconnect_account_mismatch&#x60;.  | [optional][default to false] |
| **ad_account_id** | **String** | Scopes ad sync to a single platform ad account. Without it, sync covers every ad account the connected token can see. For multiple accounts use &#x60;adAccountIds&#x60; instead.  Supported on:  - &#x60;facebook&#x60;/&#x60;instagram&#x60; (Meta): &#x60;act_&lt;digits&gt;&#x60;. - &#x60;linkedin&#x60;: bare numeric sponsored-account id. - &#x60;googleads&#x60;: bare customer id digits. - &#x60;redditads&#x60;: Reddit ad account id, &#x60;a2_&lt;id&gt;&#x60; or &#x60;t2_&lt;id&gt;&#x60;. - &#x60;microsoftads&#x60;: bare numeric account id (the Id, not the account number). - &#x60;snapchatads&#x60;: Snapchat ad account UUID. - &#x60;twitter&#x60; (X Ads): base36 account id. - &#x60;tiktok&#x60; (TikTok Ads): numeric advertiser id.  &#x60;pinterest&#x60; has no ads discovery, so it ignores it.  **Meta validation** against the connected token:  - An id the token cannot see returns 400 &#x60;invalid_field_value&#x60;. - An id it can see but that Meta marks unusable for ads (disabled, closed, under risk review, settlement pending) returns 400 &#x60;ad_account_unusable&#x60; with &#x60;details.accountStatus&#x60; (Meta&#39;s &#x60;account_status&#x60;) and, when Meta gives one, &#x60;details.disableReason&#x60;. - Unsettled and in-grace accounts are accepted, matching the &#x60;selectable&#x60; flag of &#x60;GET /v1/ads/accounts&#x60;.  **Effects**: setting a scope removes already synced ads, campaigns, ad sets and keywords from de-scoped ad accounts. On Meta it also decides which ad accounts Zernio subscribes to ad-account webhooks: only the scoped ones, instead of every ad account the login can reach.  **Through OAuth**: on Meta the scope is kept when this call returns an &#x60;authUrl&#x60;, so the Meta Ads account created after OAuth is scoped (only its scoped ad accounts synced and subscribed) from the start.  On &#x60;googleads&#x60;, &#x60;redditads&#x60;, &#x60;microsoftads&#x60; and &#x60;snapchatads&#x60; it is kept through OAuth when &#x60;redirect_url&#x60; is set, so the new connection syncs only scoped ad accounts from the first sync.  On &#x60;tiktok&#x60; it is kept through OAuth with or without &#x60;redirect_url&#x60;. The TikTok Ads connection holds only the scoped advertisers from the first sync, and is named after the first of them. Its &#x60;platformUserId&#x60; and cached Brand Identity follow that advertiser too.  A TikTok login otherwise reaches every advertiser of every Business Center it belongs to. Advertisers the login does not reach are ignored; when it reaches none of them, the connection keeps every advertiser.  On an existing TikTok Ads connection, ids it does not reach are ignored, and a list it reaches none of returns 400 &#x60;invalid_field_value&#x60;. A reconnect keeps the stored scope, minus advertisers the new login no longer reaches.  **Reconnects**: business-login reconnects preserve the existing scope; supplied IDs are checked against the new grant. To change the scope after migration, call this endpoint with the IDs and omit loginMode.  | [optional] |
| **ad_account_ids** | [**Array&lt;String&gt;**](String.md) | Scope ad sync to multiple platform ad accounts (same platform support and id shapes as &#x60;adAccountId&#x60;). Repeat the param (&#x60;?adAccountIds&#x3D;act_1&amp;adAccountIds&#x3D;act_2&#x60;) or comma-separate (&#x60;?adAccountIds&#x3D;act_1,act_2&#x60;).  - Persisted server-side. On a connection not split into one account per ad account, the latest call wins, and de-scoped ad accounts have their synced ads, campaigns, ad sets and keywords removed. - Where ad accounts are already split into one account each, the call only adds accounts for new ids and never removes one (disconnect that account instead). - At most 25 ids per call; more returns 400 &#x60;invalid_field_value&#x60; (&#x60;param: adAccountIds&#x60;). - Meta, Google, LinkedIn, X, Reddit, Microsoft, TikTok and Snapchat: the first call with &#x60;adAccountIds&#x60; (or &#x60;adAccountId&#x60;) on a connection not split yet turns it into one account per ad account. - The connection keeps its &#x60;accountId&#x60; for the first id. Each other id gets its own account with the same token, listed in GET /v1/accounts. - If the profile already holds an account for that first ad account (an earlier connect), that account is deleted and replaced by the connection: its posts move to the connection and its old &#x60;accountId&#x60; returns 404. - On Meta only the scoped ad accounts get webhook subscriptions, including when the call starts a fresh OAuth. - On Meta, ad accounts left out of the scope are unsubscribed from Zernio&#39;s ad-account webhooks (unless another connection still holds them) and are no longer stored, so syncs do not add them back. &#x60;GET /v1/ads/accounts&#x60; lists them (&#x60;selected: false&#x60;) only with &#x60;live&#x3D;true&#x60;; passing them again reselects them. - On TikTok, advertisers left out of the scope are no longer synced or stored either, and are listed (&#x60;selected: false&#x60;) only with &#x60;live&#x3D;true&#x60;. - On TikTok, pixels, tracking tags, offline events, targeting search and Brand Identity default to the first selected advertiser. A TikTok Ads connection with no scope keeps every advertiser the login reaches, as before. - Omitting both &#x60;adAccountId&#x60; and &#x60;adAccountIds&#x60; keeps any previously persisted scope unchanged (no scope means every reachable ad account).  | [optional] |
| **welcome** | **Boolean** | When &#x60;true&#x60;, &#x60;authUrl&#x60; opens on the Zernio-hosted welcome screen with your brand, as on GET /v1/connect/{platform}, naming the ads platform (\&quot;&lt;brandName&gt; wants to connect to your Meta Ads\&quot;).  - With no &#x60;redirect_url&#x60;, the flow ends on the branded result page instead of the Zernio dashboard. - Shown only with &#x60;welcome&#x3D;true&#x60;: the workspace&#39;s saved \&quot;on by default\&quot; (&#x60;PUT /v1/connect/welcome-screen&#x60;) applies to GET /v1/connect/{platform} only, so ads links behave as before unless you opt in. The saved brand still fills in what the call leaves out. - Without &#x60;adAccountId&#x60; or &#x60;adAccountIds&#x60;, on Meta, Google, LinkedIn, X, Reddit, Microsoft and TikTok, the user then picks the ad accounts to connect on a branded Zernio-hosted page (skipped when the login reaches only one). On Meta and TikTok that page starts with no ad account selected and offers Select all. - After that page the flow ends on your &#x60;redirect_url&#x60; with &#x60;connected&#x60; set to the ads platform and &#x60;accountId&#x60; to the ads connection. - Cannot be combined with &#x60;headless&#x3D;true&#x60; (400 &#x60;INVALID_FIELD_VALUE&#x60;). - Responses with &#x60;alreadyConnected: true&#x60; carry no &#x60;authUrl&#x60;, so they show no screen.  | [optional] |
| **brand_name** | **String** | Welcome screen only: your product name in its heading. Same rules as on GET /v1/connect/{platform}. | [optional] |
| **logo_url** | **String** | Welcome screen only: https URL of your square logo. Rejected with 400 &#x60;INVALID_FIELD_VALUE&#x60; when the welcome screen is not shown. | [optional] |
| **primary_color** | **String** | Welcome screen only: hex colour (&#x60;#RRGGBB&#x60;) of its button. | [optional] |
| **welcome_theme** | **String** | Welcome screen only: a URL-encoded JSON object restyling and rewording the welcome screen and the result page, with the keys documented on GET /v1/connect/{platform}. Rejected when the welcome screen is not shown. | [optional] |

### Return type

[**ConnectAds200Response**](ConnectAds200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## connect_app_lovin_ads_credentials

> <ConnectAppLovinAdsCredentials200Response> connect_app_lovin_ads_credentials(connect_app_lovin_ads_credentials_request)

Connect an AppLovin account (not available yet)

**Not available yet.** AppLovin has not given Zernio access to its Campaign Management API, so this call answers 403 `platform_not_available_yet` and saves nothing. The rest of this description is how it will work once AppLovin opens.  Connect an AppLovin account (Axon ads) with the Conversion API key and Event Key from the Keys page of AppLovin Axon Ads Manager, the Campaign Management API key with its account id, or all of them.  Zernio checks each key set with AppLovin before saving it.  - With the conversion keys, the account receives the conversion events you forward to it (`POST /v1/events`, forwarding rules), and its Event Key works as a site tag on tracking sites. - With the Campaign Management keys, Zernio reads, creates and manages the account's campaigns and creative sets (`/v1/ads`). - Connecting the Campaign Management keys to a profile that already has the conversion keys adds them to the same connection. A connection made with the Campaign Management keys only cannot take the conversion keys later: connect all keys together instead.  Add the optional Report Key to sync AppLovin spend. Every few hours Zernio reads spend, impressions and clicks per campaign and creative set for the last 7 days, so AppLovin campaigns show in the ads campaign listings and in campaign results.  Connecting again without a key keeps the one already saved.  Ads access is included on usage-based plans; on a legacy plan, switch to usage-based billing. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_app_lovin_ads_credentials_request = Zernio::ConnectAppLovinAdsCredentialsRequest.new({profile_id: 'profile_id_example'}) # ConnectAppLovinAdsCredentialsRequest | 

begin
  # Connect an AppLovin account (not available yet)
  result = api_instance.connect_app_lovin_ads_credentials(connect_app_lovin_ads_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_app_lovin_ads_credentials: #{e}"
end
```

#### Using the connect_app_lovin_ads_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectAppLovinAdsCredentials200Response>, Integer, Hash)> connect_app_lovin_ads_credentials_with_http_info(connect_app_lovin_ads_credentials_request)

```ruby
begin
  # Connect an AppLovin account (not available yet)
  data, status_code, headers = api_instance.connect_app_lovin_ads_credentials_with_http_info(connect_app_lovin_ads_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectAppLovinAdsCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_app_lovin_ads_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_app_lovin_ads_credentials_request** | [**ConnectAppLovinAdsCredentialsRequest**](ConnectAppLovinAdsCredentialsRequest.md) |  |  |

### Return type

[**ConnectAppLovinAdsCredentials200Response**](ConnectAppLovinAdsCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_attentive_credentials

> <ConnectAttentiveCredentials200Response> connect_attentive_credentials(connect_attentive_credentials_request)

Connect an Attentive company

Connect Attentive with the API key of a custom app (Integrations, Custom apps) that can write Custom Events and eCommerce events.  Zernio reads the key's company from Attentive once to check it, then sends the events you forward to it to Attentive. Connecting the same company again replaces its key.  Ads access is included on usage-based plans; on a legacy plan, switch to usage-based billing. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_attentive_credentials_request = Zernio::ConnectAttentiveCredentialsRequest.new({api_key: 'api_key_example', profile_id: 'profile_id_example'}) # ConnectAttentiveCredentialsRequest | 

begin
  # Connect an Attentive company
  result = api_instance.connect_attentive_credentials(connect_attentive_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_attentive_credentials: #{e}"
end
```

#### Using the connect_attentive_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectAttentiveCredentials200Response>, Integer, Hash)> connect_attentive_credentials_with_http_info(connect_attentive_credentials_request)

```ruby
begin
  # Connect an Attentive company
  data, status_code, headers = api_instance.connect_attentive_credentials_with_http_info(connect_attentive_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectAttentiveCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_attentive_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_attentive_credentials_request** | [**ConnectAttentiveCredentialsRequest**](ConnectAttentiveCredentialsRequest.md) |  |  |

### Return type

[**ConnectAttentiveCredentials200Response**](ConnectAttentiveCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_awin_credentials

> <ConnectAwinCredentials200Response> connect_awin_credentials(connect_awin_credentials_request)

Connect an Awin advertiser

Connect Awin with your advertiser id and an API key (Settings, User settings, API credentials).  Zernio checks the key with one test order (`isTest`, not tracked by Awin) before saving it. Events sent with `testCode` reach Awin the same way.  Ads access is included on usage-based plans; on a legacy plan, switch to usage-based billing. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_awin_credentials_request = Zernio::ConnectAwinCredentialsRequest.new({api_key: 'api_key_example', advertiser_id: 'advertiser_id_example', profile_id: 'profile_id_example'}) # ConnectAwinCredentialsRequest | 

begin
  # Connect an Awin advertiser
  result = api_instance.connect_awin_credentials(connect_awin_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_awin_credentials: #{e}"
end
```

#### Using the connect_awin_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectAwinCredentials200Response>, Integer, Hash)> connect_awin_credentials_with_http_info(connect_awin_credentials_request)

```ruby
begin
  # Connect an Awin advertiser
  data, status_code, headers = api_instance.connect_awin_credentials_with_http_info(connect_awin_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectAwinCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_awin_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_awin_credentials_request** | [**ConnectAwinCredentialsRequest**](ConnectAwinCredentialsRequest.md) |  |  |

### Return type

[**ConnectAwinCredentials200Response**](ConnectAwinCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_bluesky_credentials

> <ConnectBlueskyCredentials200Response> connect_bluesky_credentials(connect_bluesky_credentials_request)

Connect Bluesky account

Connect a Bluesky account using identifier (handle or email) and an app password. To get your userId for the state parameter, call GET /v1/users which includes a currentUserId field. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_bluesky_credentials_request = Zernio::ConnectBlueskyCredentialsRequest.new({identifier: 'identifier_example', app_password: 'app_password_example', state: '6507a1b2c3d4e5f6a7b8c9d0-6507a1b2c3d4e5f6a7b8c9d1'}) # ConnectBlueskyCredentialsRequest | 

begin
  # Connect Bluesky account
  result = api_instance.connect_bluesky_credentials(connect_bluesky_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_bluesky_credentials: #{e}"
end
```

#### Using the connect_bluesky_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectBlueskyCredentials200Response>, Integer, Hash)> connect_bluesky_credentials_with_http_info(connect_bluesky_credentials_request)

```ruby
begin
  # Connect Bluesky account
  data, status_code, headers = api_instance.connect_bluesky_credentials_with_http_info(connect_bluesky_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectBlueskyCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_bluesky_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_bluesky_credentials_request** | [**ConnectBlueskyCredentialsRequest**](ConnectBlueskyCredentialsRequest.md) |  |  |

### Return type

[**ConnectBlueskyCredentials200Response**](ConnectBlueskyCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_chargebee_credentials

> <ConnectChargebeeCredentials200Response> connect_chargebee_credentials(connect_chargebee_credentials_request)

Connect a Chargebee site

Connect a Chargebee site with its name (the part of its URL before `.chargebee.com`) and a Full-Access API key (Settings, Configure Chargebee, API Keys). A test site (`<name>-test`) connects the same way.  Zernio checks the key, then registers its own webhook endpoint on the site (`payment_succeeded`, `payment_refunded`, `credit_note_created`). A site holds at most five webhook endpoints.  Chargebee signs no webhook, so the endpoint is protected with basic auth: Zernio generates the password and keeps it and the key encrypted. Disconnecting removes the endpoint; connecting the same profile again replaces both.  Paid invoices and refunds are stored as `Purchase` events (source `chargebee`) and counted in campaign results. They go to the ad platforms only once forwarding is turned on (`PATCH /v1/accounts/{accountId}/chargebee-settings`). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_chargebee_credentials_request = Zernio::ConnectChargebeeCredentialsRequest.new({site: 'site_example', api_key: 'api_key_example', profile_id: 'profile_id_example'}) # ConnectChargebeeCredentialsRequest | 

begin
  # Connect a Chargebee site
  result = api_instance.connect_chargebee_credentials(connect_chargebee_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_chargebee_credentials: #{e}"
end
```

#### Using the connect_chargebee_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectChargebeeCredentials200Response>, Integer, Hash)> connect_chargebee_credentials_with_http_info(connect_chargebee_credentials_request)

```ruby
begin
  # Connect a Chargebee site
  data, status_code, headers = api_instance.connect_chargebee_credentials_with_http_info(connect_chargebee_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectChargebeeCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_chargebee_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_chargebee_credentials_request** | [**ConnectChargebeeCredentialsRequest**](ConnectChargebeeCredentialsRequest.md) |  |  |

### Return type

[**ConnectChargebeeCredentials200Response**](ConnectChargebeeCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_criteo_ads_credentials

> <ConnectCriteoAdsCredentials200Response> connect_criteo_ads_credentials(connect_criteo_ads_credentials_request)

Connect a Criteo partner

Connect a Criteo partner by its partner ID, the account your Criteo OneTag sets. Criteo's server-to-server website events endpoint takes no credential, so nothing secret is stored and nothing is checked with Criteo.  The account then receives the conversion events you forward to it (`POST /v1/events`, forwarding rules). Each event needs the person's `email` (sent SHA-256 hashed), `ipAddress` and `sourceUrl`. `Purchase`, `AddToCart`, `InitiateCheckout`, `AddPaymentInfo`, `ViewContent` and `PageView` are sent as Criteo's events; any other name is refused.  Criteo does not dedupe a server event against the same event from the browser OneTag, so send each event one way only. Your Criteo representative may need to turn on server-to-server events for the partner.  Ads access is included on usage-based plans; on a legacy plan, switch to usage-based billing. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_criteo_ads_credentials_request = Zernio::ConnectCriteoAdsCredentialsRequest.new({criteo_partner_id: 'criteo_partner_id_example', profile_id: 'profile_id_example'}) # ConnectCriteoAdsCredentialsRequest | 

begin
  # Connect a Criteo partner
  result = api_instance.connect_criteo_ads_credentials(connect_criteo_ads_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_criteo_ads_credentials: #{e}"
end
```

#### Using the connect_criteo_ads_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectCriteoAdsCredentials200Response>, Integer, Hash)> connect_criteo_ads_credentials_with_http_info(connect_criteo_ads_credentials_request)

```ruby
begin
  # Connect a Criteo partner
  data, status_code, headers = api_instance.connect_criteo_ads_credentials_with_http_info(connect_criteo_ads_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectCriteoAdsCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_criteo_ads_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_criteo_ads_credentials_request** | [**ConnectCriteoAdsCredentialsRequest**](ConnectCriteoAdsCredentialsRequest.md) |  |  |

### Return type

[**ConnectCriteoAdsCredentials200Response**](ConnectCriteoAdsCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_custom_endpoint_credentials

> <ConnectCustomEndpointCredentials200Response> connect_custom_endpoint_credentials(connect_custom_endpoint_credentials_request)

Connect a custom endpoint

Connect your own HTTP endpoint as a conversions destination. It then works like any other destination: `GET /v1/ads/conversions/destinations` lists it, forwarding rules send to it with their filters, value rules, dedup and consent, and every send shows in the delivery log.  The `url` must use https, resolve to a public address (private, loopback, link-local and cloud metadata addresses are refused, on every request) and answer without redirecting: redirects are never followed.  Before saving, Zernio posts a test event (`test: true`) to the URL. Nothing is saved unless the endpoint answers it with a 2xx.  Every request is a JSON batch of up to 100 events:  - Signed the Standard Webhooks way: `webhook-id`, `webhook-timestamp` and `webhook-signature` (`v1,` and the base64 HMAC-SHA256 of `{webhook-id}.{webhook-timestamp}.{body}`, keyed with the signing secret). - Emails, phone numbers, external ids, names and addresses arrive SHA-256 hashed after Meta's and Google's normalization. - A 429, a 5xx or no answer is retried. A 2xx body `{\"rejected\":[{\"eventId\":\"...\",\"message\":\"...\"}]}` fails just those events.  One connection per URL in a profile: connecting the same URL again replaces its headers and keeps its signing secret, which the response returns again.  Ads access is included on usage-based plans; on a legacy plan, switch to usage-based billing. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_custom_endpoint_credentials_request = Zernio::ConnectCustomEndpointCredentialsRequest.new({url: 'url_example', profile_id: 'profile_id_example'}) # ConnectCustomEndpointCredentialsRequest | 

begin
  # Connect a custom endpoint
  result = api_instance.connect_custom_endpoint_credentials(connect_custom_endpoint_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_custom_endpoint_credentials: #{e}"
end
```

#### Using the connect_custom_endpoint_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectCustomEndpointCredentials200Response>, Integer, Hash)> connect_custom_endpoint_credentials_with_http_info(connect_custom_endpoint_credentials_request)

```ruby
begin
  # Connect a custom endpoint
  data, status_code, headers = api_instance.connect_custom_endpoint_credentials_with_http_info(connect_custom_endpoint_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectCustomEndpointCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_custom_endpoint_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_custom_endpoint_credentials_request** | [**ConnectCustomEndpointCredentialsRequest**](ConnectCustomEndpointCredentialsRequest.md) |  |  |

### Return type

[**ConnectCustomEndpointCredentials200Response**](ConnectCustomEndpointCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_discord_channel

> connect_discord_channel(connect_discord_channel_request)

Connect a Discord channel

Finalize a Discord connect by binding channels to a profile. Served by a dedicated route, so it is not reachable through POST /v1/connect/{platform}. One connected account per channel: send channelIds to connect several channels of the server at once, or repeat the call with a different channelId.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_discord_channel_request = Zernio::ConnectDiscordChannelRequest.new({guild_id: 'guild_id_example', profile_id: 'profile_id_example'}) # ConnectDiscordChannelRequest | 

begin
  # Connect a Discord channel
  api_instance.connect_discord_channel(connect_discord_channel_request)
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_discord_channel: #{e}"
end
```

#### Using the connect_discord_channel_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> connect_discord_channel_with_http_info(connect_discord_channel_request)

```ruby
begin
  # Connect a Discord channel
  data, status_code, headers = api_instance.connect_discord_channel_with_http_info(connect_discord_channel_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_discord_channel_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_discord_channel_request** | [**ConnectDiscordChannelRequest**](ConnectDiscordChannelRequest.md) |  |  |

### Return type

nil (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_impact_credentials

> <ConnectImpactCredentials200Response> connect_impact_credentials(connect_impact_credentials_request)

Connect an Impact program

Connect impact.com with an access token (Settings, API) that can read Campaigns and write Conversions, the program the conversions count in and the event type they count as.  Zernio lists the account's programs once to check the token, then sends the conversions you forward to it to `<programId>:<eventTypeId>`. Another event type of the same account is another forwarding rule with that `destinationId`.  Ads access is included on usage-based plans; on a legacy plan, switch to usage-based billing. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_impact_credentials_request = Zernio::ConnectImpactCredentialsRequest.new({account_sid: 'account_sid_example', auth_token: 'auth_token_example', program_id: 'program_id_example', event_type_id: 'event_type_id_example', profile_id: 'profile_id_example'}) # ConnectImpactCredentialsRequest | 

begin
  # Connect an Impact program
  result = api_instance.connect_impact_credentials(connect_impact_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_impact_credentials: #{e}"
end
```

#### Using the connect_impact_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectImpactCredentials200Response>, Integer, Hash)> connect_impact_credentials_with_http_info(connect_impact_credentials_request)

```ruby
begin
  # Connect an Impact program
  data, status_code, headers = api_instance.connect_impact_credentials_with_http_info(connect_impact_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectImpactCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_impact_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_impact_credentials_request** | [**ConnectImpactCredentialsRequest**](ConnectImpactCredentialsRequest.md) |  |  |

### Return type

[**ConnectImpactCredentials200Response**](ConnectImpactCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_klaviyo_credentials

> <ConnectKlaviyoCredentials200Response> connect_klaviyo_credentials(connect_klaviyo_credentials_request)

Connect a Klaviyo account

Connect Klaviyo with a private API key (Settings, API keys) that has the Events (write) and Accounts (read) scopes.  Zernio reads the key's account once to check it, then sends the events you forward to it (`POST /v1/events`, forwarding rules) to Klaviyo's Events API. Connecting the same account again replaces its key.  Ads access is included on usage-based plans; on a legacy plan, switch to usage-based billing. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_klaviyo_credentials_request = Zernio::ConnectKlaviyoCredentialsRequest.new({api_key: 'api_key_example', profile_id: 'profile_id_example'}) # ConnectKlaviyoCredentialsRequest | 

begin
  # Connect a Klaviyo account
  result = api_instance.connect_klaviyo_credentials(connect_klaviyo_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_klaviyo_credentials: #{e}"
end
```

#### Using the connect_klaviyo_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectKlaviyoCredentials200Response>, Integer, Hash)> connect_klaviyo_credentials_with_http_info(connect_klaviyo_credentials_request)

```ruby
begin
  # Connect a Klaviyo account
  data, status_code, headers = api_instance.connect_klaviyo_credentials_with_http_info(connect_klaviyo_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectKlaviyoCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_klaviyo_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_klaviyo_credentials_request** | [**ConnectKlaviyoCredentialsRequest**](ConnectKlaviyoCredentialsRequest.md) |  |  |

### Return type

[**ConnectKlaviyoCredentials200Response**](ConnectKlaviyoCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_line_credentials

> <ConnectLineCredentials200Response> connect_line_credentials(connect_line_credentials_request)

Connect LINE Official Account

Connect a LINE Official Account with the Channel ID and Channel secret of its Messaging API channel (LINE Official Account Manager > Settings > Messaging API, also shown in the LINE Developers Console under the channel's Basic settings).  Zernio issues a channel access token, reads the bot's profile and sets the channel's webhook URL for you. A channel has one webhook URL, so if it already pointed somewhere else, that integration stops receiving events; the response names it in `webhook.previousUrl`.  Two settings stay on the customer's side, in LINE Official Account Manager > Settings > Response settings. `nextSteps` in the response lists them:  - Turn on Webhooks. Until it is on, LINE delivers nothing to Zernio. LINE's API cannot turn it on, so Zernio reads it back as `webhook.active`.   When it is `false`, `message` and the first entry of `nextSteps` say to turn it on. `GET /v1/accounts/{accountId}/health` keeps reporting it after connect. - Turn off auto-response and greeting messages.  Reconnecting the same channel on the same profile updates the existing account. To get your userId for the state parameter, call GET /v1/users which includes a currentUserId field. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_line_credentials_request = Zernio::ConnectLineCredentialsRequest.new({channel_id: 'channel_id_example', channel_secret: 'channel_secret_example', state: '6507a1b2c3d4e5f6a7b8c9d0-6507a1b2c3d4e5f6a7b8c9d1'}) # ConnectLineCredentialsRequest | 

begin
  # Connect LINE Official Account
  result = api_instance.connect_line_credentials(connect_line_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_line_credentials: #{e}"
end
```

#### Using the connect_line_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectLineCredentials200Response>, Integer, Hash)> connect_line_credentials_with_http_info(connect_line_credentials_request)

```ruby
begin
  # Connect LINE Official Account
  data, status_code, headers = api_instance.connect_line_credentials_with_http_info(connect_line_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectLineCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_line_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_line_credentials_request** | [**ConnectLineCredentialsRequest**](ConnectLineCredentialsRequest.md) |  |  |

### Return type

[**ConnectLineCredentials200Response**](ConnectLineCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_mailchimp_credentials

> <ConnectMailchimpCredentials200Response> connect_mailchimp_credentials(connect_mailchimp_credentials_request)

Connect a Mailchimp account

Connect Mailchimp with an API key (Profile, Extras, API keys). The key ends with its data center, such as `-us6`.  Zernio reads the key's account once to check it. Connecting the same account again replaces its key.  Each event you forward to one of its audiences (`POST /v1/events`, forwarding rules) adds the email as a transactional contact when it is new (an existing member keeps its status), tags it with the event name and records the event on it.  Ads access is included on usage-based plans; on a legacy plan, switch to usage-based billing. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_mailchimp_credentials_request = Zernio::ConnectMailchimpCredentialsRequest.new({api_key: 'api_key_example', profile_id: 'profile_id_example'}) # ConnectMailchimpCredentialsRequest | 

begin
  # Connect a Mailchimp account
  result = api_instance.connect_mailchimp_credentials(connect_mailchimp_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_mailchimp_credentials: #{e}"
end
```

#### Using the connect_mailchimp_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectMailchimpCredentials200Response>, Integer, Hash)> connect_mailchimp_credentials_with_http_info(connect_mailchimp_credentials_request)

```ruby
begin
  # Connect a Mailchimp account
  data, status_code, headers = api_instance.connect_mailchimp_credentials_with_http_info(connect_mailchimp_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectMailchimpCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_mailchimp_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_mailchimp_credentials_request** | [**ConnectMailchimpCredentialsRequest**](ConnectMailchimpCredentialsRequest.md) |  |  |

### Return type

[**ConnectMailchimpCredentials200Response**](ConnectMailchimpCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_nextdoor_ads_credentials

> <ConnectNextdoorAdsCredentials200Response> connect_nextdoor_ads_credentials(connect_nextdoor_ads_credentials_request)

Connect Nextdoor Ads conversions

Connect a Nextdoor pixel with its pixel ID and a Conversions API access token. The token is stored encrypted.  - Nextdoor must first approve Conversions API access for the advertiser: request it with the Ads and Conversion API Request Form (developer.nextdoor.com/reference/applying-for-access); Nextdoor signs a Conversions API agreement per advertiser. - Once approved, generate the token in Nextdoor Ads Manager under Business Settings, Ads API, Generate token. The pixel ID is under Assets, Pixels. - Nextdoor cannot check a token without an event, so it is not checked here. A token Nextdoor refuses later makes the connection ask to be reconnected.  The pixel then receives the conversion events you forward to it (`POST /v1/events`, forwarding rules).  - Each event needs `clickIds.ndclid` (the Nextdoor click id on the landing URL), an `email` or a US `phone`. Personal details are sent SHA-256 hashed. - `eventId` is sent as Nextdoor's `event_id` and the pixel ID as its `data_source_id`, so the same event from the Nextdoor pixel and from Zernio counts once. - `Purchase`, `Lead`, `CompleteRegistration` (`sign_up`), `AddToCart`, `InitiateCheckout`, `PageView`, `Search`, `ViewContent`, `AddToWishlist` and `Subscribe` map to Nextdoor's names; `custom_conversion_1` to `custom_conversion_10` pass through.  Needs ads access: included on usage-based plans; on a legacy plan, switch to usage-based billing. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_nextdoor_ads_credentials_request = Zernio::ConnectNextdoorAdsCredentialsRequest.new({access_token: 'access_token_example', nextdoor_pixel_id: 'nextdoor_pixel_id_example', profile_id: 'profile_id_example'}) # ConnectNextdoorAdsCredentialsRequest | 

begin
  # Connect Nextdoor Ads conversions
  result = api_instance.connect_nextdoor_ads_credentials(connect_nextdoor_ads_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_nextdoor_ads_credentials: #{e}"
end
```

#### Using the connect_nextdoor_ads_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectNextdoorAdsCredentials200Response>, Integer, Hash)> connect_nextdoor_ads_credentials_with_http_info(connect_nextdoor_ads_credentials_request)

```ruby
begin
  # Connect Nextdoor Ads conversions
  data, status_code, headers = api_instance.connect_nextdoor_ads_credentials_with_http_info(connect_nextdoor_ads_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectNextdoorAdsCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_nextdoor_ads_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_nextdoor_ads_credentials_request** | [**ConnectNextdoorAdsCredentialsRequest**](ConnectNextdoorAdsCredentialsRequest.md) |  |  |

### Return type

[**ConnectNextdoorAdsCredentials200Response**](ConnectNextdoorAdsCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_open_ai_ads_credentials

> <ConnectOpenAIAdsCredentials200Response> connect_open_ai_ads_credentials(connect_open_ai_ads_credentials_request)

Connect an OpenAI Ads account

Connect an OpenAI Ads account using an API key from ChatGPT Ads Manager.  The key grants full campaign write access on OpenAI's side (OpenAI does not offer a read-only key scope).  Zernio uses it to:  - read ads and performance - create and manage campaigns you set up through Zernio (create, status, budget, and cancel)  Campaigns created directly in ChatGPT Ads Manager can still be managed there. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_open_ai_ads_credentials_request = Zernio::ConnectOpenAIAdsCredentialsRequest.new({api_key: 'api_key_example', profile_id: 'profile_id_example'}) # ConnectOpenAIAdsCredentialsRequest | 

begin
  # Connect an OpenAI Ads account
  result = api_instance.connect_open_ai_ads_credentials(connect_open_ai_ads_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_open_ai_ads_credentials: #{e}"
end
```

#### Using the connect_open_ai_ads_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectOpenAIAdsCredentials200Response>, Integer, Hash)> connect_open_ai_ads_credentials_with_http_info(connect_open_ai_ads_credentials_request)

```ruby
begin
  # Connect an OpenAI Ads account
  data, status_code, headers = api_instance.connect_open_ai_ads_credentials_with_http_info(connect_open_ai_ads_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectOpenAIAdsCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_open_ai_ads_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_open_ai_ads_credentials_request** | [**ConnectOpenAIAdsCredentialsRequest**](ConnectOpenAIAdsCredentialsRequest.md) |  |  |

### Return type

[**ConnectOpenAIAdsCredentials200Response**](ConnectOpenAIAdsCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_outbrain_ads_credentials

> <ConnectOutbrainAdsCredentials200Response> connect_outbrain_ads_credentials(connect_outbrain_ads_credentials_request)

Connect an Outbrain marketer

Connect an Outbrain marketer by its marketer id from Outbrain Amplify. Outbrain's server-to-server pixel takes no credential, so nothing secret is stored and nothing is checked with Outbrain.  The account then receives the conversion events you forward to it (`POST /v1/events`, forwarding rules). Each event needs the Outbrain click ID (`clickIds.ob_click_id`), which the campaign's Track box passes with `ob_click_id={{ob_click_id}}`.  Outbrain counts an event only when its name equals the name of an Event-Based Conversion in Amplify, case included. Rename events in the forwarding rule when they differ.  Ads access is included on usage-based plans; on a legacy plan, switch to usage-based billing. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_outbrain_ads_credentials_request = Zernio::ConnectOutbrainAdsCredentialsRequest.new({outbrain_marketer_id: 'outbrain_marketer_id_example', profile_id: 'profile_id_example'}) # ConnectOutbrainAdsCredentialsRequest | 

begin
  # Connect an Outbrain marketer
  result = api_instance.connect_outbrain_ads_credentials(connect_outbrain_ads_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_outbrain_ads_credentials: #{e}"
end
```

#### Using the connect_outbrain_ads_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectOutbrainAdsCredentials200Response>, Integer, Hash)> connect_outbrain_ads_credentials_with_http_info(connect_outbrain_ads_credentials_request)

```ruby
begin
  # Connect an Outbrain marketer
  data, status_code, headers = api_instance.connect_outbrain_ads_credentials_with_http_info(connect_outbrain_ads_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectOutbrainAdsCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_outbrain_ads_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_outbrain_ads_credentials_request** | [**ConnectOutbrainAdsCredentialsRequest**](ConnectOutbrainAdsCredentialsRequest.md) |  |  |

### Return type

[**ConnectOutbrainAdsCredentials200Response**](ConnectOutbrainAdsCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_paddle_credentials

> <ConnectPaddleCredentials200Response> connect_paddle_credentials(connect_paddle_credentials_request)

Connect a Paddle account

Connect Paddle Billing with an API key (Developer tools, Authentication) that has the Notification settings (write), Transactions (read) and Customers (read) permissions. A sandbox key connects the sandbox account.  Zernio checks the key, then registers its own webhook on the account and keeps the key and the webhook's signing secret encrypted. Disconnecting removes the webhook; connecting the same account again replaces both.  Paid sales and refunds are stored as `Purchase` events (source `paddle`) and counted in campaign results. They go to the ad platforms only once forwarding is turned on (`PATCH /v1/accounts/{accountId}/paddle-settings`). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_paddle_credentials_request = Zernio::ConnectPaddleCredentialsRequest.new({api_key: 'api_key_example', profile_id: 'profile_id_example'}) # ConnectPaddleCredentialsRequest | 

begin
  # Connect a Paddle account
  result = api_instance.connect_paddle_credentials(connect_paddle_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_paddle_credentials: #{e}"
end
```

#### Using the connect_paddle_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectPaddleCredentials200Response>, Integer, Hash)> connect_paddle_credentials_with_http_info(connect_paddle_credentials_request)

```ruby
begin
  # Connect a Paddle account
  data, status_code, headers = api_instance.connect_paddle_credentials_with_http_info(connect_paddle_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectPaddleCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_paddle_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_paddle_credentials_request** | [**ConnectPaddleCredentialsRequest**](ConnectPaddleCredentialsRequest.md) |  |  |

### Return type

[**ConnectPaddleCredentials200Response**](ConnectPaddleCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_quora_ads_credentials

> <ConnectQuoraAdsCredentials200Response> connect_quora_ads_credentials(connect_quora_ads_credentials_request)

Connect Quora Ads conversions

Connect a Quora Ads account with its Account ID and a Conversion API token from Quora Ads Manager (Conversion API tab, Generate Token). The token is stored encrypted.  - Quora cannot check a token without an event, so it is not checked here. A token Quora refuses later makes the connection ask to be reconnected.  The account then receives the conversion events you forward to it (`POST /v1/events`, forwarding rules).  - Each event needs `clickIds.qclid`, the Quora click id of the ad click. The Quora pixel keeps it in the `quora_qclid` cookie. - `eventId` is sent as Quora's `event_id`, so the same event from the Quora pixel and from Zernio counts once. - `Lead` maps to `GenerateLead`; `Purchase`, `CompleteRegistration`, `ViewContent`, `Search`, `AddToCart`, `AddToWishlist`, `InitiateCheckout` and `AddPaymentInfo` keep their names; `Generic` and `AppInstall` pass through.  Needs ads access: included on usage-based plans; on a legacy plan, switch to usage-based billing. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_quora_ads_credentials_request = Zernio::ConnectQuoraAdsCredentialsRequest.new({access_token: 'access_token_example', quora_account_id: 'quora_account_id_example', profile_id: 'profile_id_example'}) # ConnectQuoraAdsCredentialsRequest | 

begin
  # Connect Quora Ads conversions
  result = api_instance.connect_quora_ads_credentials(connect_quora_ads_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_quora_ads_credentials: #{e}"
end
```

#### Using the connect_quora_ads_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectQuoraAdsCredentials200Response>, Integer, Hash)> connect_quora_ads_credentials_with_http_info(connect_quora_ads_credentials_request)

```ruby
begin
  # Connect Quora Ads conversions
  data, status_code, headers = api_instance.connect_quora_ads_credentials_with_http_info(connect_quora_ads_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectQuoraAdsCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_quora_ads_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_quora_ads_credentials_request** | [**ConnectQuoraAdsCredentialsRequest**](ConnectQuoraAdsCredentialsRequest.md) |  |  |

### Return type

[**ConnectQuoraAdsCredentials200Response**](ConnectQuoraAdsCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_shopify_with_token

> <ConnectShopifyWithToken200Response> connect_shopify_with_token(connect_shopify_with_token_request)

Connect a Shopify store with a custom-app Admin token

Token-paste alternative to the OAuth flow: connect a store using the Admin API access token of a custom app the merchant created in their own Shopify admin.  The custom app is created under Settings → Apps and sales channels → Develop apps, with the `read_content`, `write_content`, `read_products` and `write_products` scopes.  Use this when the one-click OAuth connect is unavailable or when your users prefer not to install a third-party app on their store.  - The token is validated against the store before anything is saved. - Custom-app tokens do not expire. - Connecting the same profile to a store again replaces the stored token in place. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_shopify_with_token_request = Zernio::ConnectShopifyWithTokenRequest.new({profile_id: 'profile_id_example', shop: 'shop_example', access_token: 'access_token_example'}) # ConnectShopifyWithTokenRequest | 

begin
  # Connect a Shopify store with a custom-app Admin token
  result = api_instance.connect_shopify_with_token(connect_shopify_with_token_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_shopify_with_token: #{e}"
end
```

#### Using the connect_shopify_with_token_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectShopifyWithToken200Response>, Integer, Hash)> connect_shopify_with_token_with_http_info(connect_shopify_with_token_request)

```ruby
begin
  # Connect a Shopify store with a custom-app Admin token
  data, status_code, headers = api_instance.connect_shopify_with_token_with_http_info(connect_shopify_with_token_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectShopifyWithToken200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_shopify_with_token_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_shopify_with_token_request** | [**ConnectShopifyWithTokenRequest**](ConnectShopifyWithTokenRequest.md) |  |  |

### Return type

[**ConnectShopifyWithToken200Response**](ConnectShopifyWithToken200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_slack_channel

> connect_slack_channel(connect_slack_channel_request)

Connect a Slack channel

Finalize a Slack connect by creating the per-channel account. Served by a dedicated route, so it is not reachable through POST /v1/connect/{platform}. Send pendingDataToken for a first connect (the nonce from the OAuth redirect) or accountId to add another channel to a workspace already connected.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_slack_channel_request = Zernio::ConnectSlackChannelRequest.new({profile_id: 'profile_id_example'}) # ConnectSlackChannelRequest | 

begin
  # Connect a Slack channel
  api_instance.connect_slack_channel(connect_slack_channel_request)
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_slack_channel: #{e}"
end
```

#### Using the connect_slack_channel_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> connect_slack_channel_with_http_info(connect_slack_channel_request)

```ruby
begin
  # Connect a Slack channel
  data, status_code, headers = api_instance.connect_slack_channel_with_http_info(connect_slack_channel_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_slack_channel_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_slack_channel_request** | [**ConnectSlackChannelRequest**](ConnectSlackChannelRequest.md) |  |  |

### Return type

nil (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_snapchat_ads_credentials

> <ConnectSnapchatAdsCredentials200Response> connect_snapchat_ads_credentials(connect_snapchat_ads_credentials_request)

Connect a Snapchat Ads pixel

Connect a Snap Pixel with its Pixel ID and a Conversions API token generated in Snapchat Ads Manager (Business Details, Conversions API Tokens, visible to Organization Admins).  Zernio checks the token against the pixel on Snap's validate endpoint before saving it. The account then receives the conversion events you forward to it (`POST /v1/events`, forwarding rules). Connecting the same pixel again replaces its token.  Ads access is included on usage-based plans; on a legacy plan, switch to usage-based billing. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_snapchat_ads_credentials_request = Zernio::ConnectSnapchatAdsCredentialsRequest.new({access_token: 'access_token_example', pixel_id: 'pixel_id_example', profile_id: 'profile_id_example'}) # ConnectSnapchatAdsCredentialsRequest | 

begin
  # Connect a Snapchat Ads pixel
  result = api_instance.connect_snapchat_ads_credentials(connect_snapchat_ads_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_snapchat_ads_credentials: #{e}"
end
```

#### Using the connect_snapchat_ads_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectSnapchatAdsCredentials200Response>, Integer, Hash)> connect_snapchat_ads_credentials_with_http_info(connect_snapchat_ads_credentials_request)

```ruby
begin
  # Connect a Snapchat Ads pixel
  data, status_code, headers = api_instance.connect_snapchat_ads_credentials_with_http_info(connect_snapchat_ads_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectSnapchatAdsCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_snapchat_ads_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_snapchat_ads_credentials_request** | [**ConnectSnapchatAdsCredentialsRequest**](ConnectSnapchatAdsCredentialsRequest.md) |  |  |

### Return type

[**ConnectSnapchatAdsCredentials200Response**](ConnectSnapchatAdsCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_spotify_ads_credentials

> <ConnectSpotifyAdsCredentials200Response> connect_spotify_ads_credentials(connect_spotify_ads_credentials_request)

Connect Spotify Ads conversions

Connect a Spotify Ads Conversions API connection with its Connection ID and the long-lived access token Spotify Ads Manager generates for it (Events, Connect data source, Conversions API, Generate token; Business Admins only). The token is stored encrypted.  - Spotify cannot check a token without an event, and a new one can take 20 minutes to work, so it is not checked here. - Events Spotify refuses in the first 30 minutes are sent again. After that, a refused token makes the connection ask to be reconnected.  The account then receives the conversion events you forward to it (`POST /v1/events`, forwarding rules).  - Each event needs `ipAddress`, an `email` or a `phone` (both sent SHA-256 hashed). - `eventId` is sent as Spotify's `event_id`, so the same event from the Spotify Pixel and from Zernio counts once. - `PageView`, `ViewContent`, `AddToCart`, `InitiateCheckout`, `Purchase`, `Lead` and `CompleteRegistration` map to Spotify's events; `CUSTOM_EVENT_1` to `CUSTOM_EVENT_5` pass through.  Ads access is included on usage-based plans; on a legacy plan, switch to usage-based billing. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_spotify_ads_credentials_request = Zernio::ConnectSpotifyAdsCredentialsRequest.new({access_token: 'access_token_example', spotify_connection_id: 'spotify_connection_id_example', profile_id: 'profile_id_example'}) # ConnectSpotifyAdsCredentialsRequest | 

begin
  # Connect Spotify Ads conversions
  result = api_instance.connect_spotify_ads_credentials(connect_spotify_ads_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_spotify_ads_credentials: #{e}"
end
```

#### Using the connect_spotify_ads_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectSpotifyAdsCredentials200Response>, Integer, Hash)> connect_spotify_ads_credentials_with_http_info(connect_spotify_ads_credentials_request)

```ruby
begin
  # Connect Spotify Ads conversions
  data, status_code, headers = api_instance.connect_spotify_ads_credentials_with_http_info(connect_spotify_ads_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectSpotifyAdsCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_spotify_ads_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_spotify_ads_credentials_request** | [**ConnectSpotifyAdsCredentialsRequest**](ConnectSpotifyAdsCredentialsRequest.md) |  |  |

### Return type

[**ConnectSpotifyAdsCredentials200Response**](ConnectSpotifyAdsCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_taboola_ads_credentials

> <ConnectTaboolaAdsCredentials200Response> connect_taboola_ads_credentials(connect_taboola_ads_credentials_request)

Connect a Taboola account

Connect a Taboola advertiser account by its numeric Account ID from Taboola Realize. Taboola's S2S postback takes no credential, so with the Account ID alone nothing secret is stored and nothing is checked with Taboola.  The account then receives the conversion events you forward to it (`POST /v1/events`, forwarding rules). Each event needs the Taboola click ID (`clickIds.tblci`).  Send `clientId` and `clientSecret` (the Backstage API credentials your Taboola account manager gives you) to also read the account's results. Zernio checks them with Taboola and stores them encrypted. Connecting again without them keeps the stored ones.  Zernio then reads spend, clicks, viewable impressions, conversions and conversion value per campaign and day into the ads analytics (`GET /v1/ads/campaigns`, `/v1/ads/tree`, `/v1/ads/performance` with `platform=taboola`).  The first read covers the last 90 days. Later reads, every 6 hours, re-read the last 30 days, because Taboola restates conversions for 30 days.  Taboola counts an event only when its name equals the Event Name of a conversion rule in Realize. Rename events in the forwarding rule when they differ.  Ads access is included on usage-based plans; on a legacy plan, switch to usage-based billing. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_taboola_ads_credentials_request = Zernio::ConnectTaboolaAdsCredentialsRequest.new({taboola_account_id: 'taboola_account_id_example', profile_id: 'profile_id_example'}) # ConnectTaboolaAdsCredentialsRequest | 

begin
  # Connect a Taboola account
  result = api_instance.connect_taboola_ads_credentials(connect_taboola_ads_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_taboola_ads_credentials: #{e}"
end
```

#### Using the connect_taboola_ads_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectTaboolaAdsCredentials200Response>, Integer, Hash)> connect_taboola_ads_credentials_with_http_info(connect_taboola_ads_credentials_request)

```ruby
begin
  # Connect a Taboola account
  data, status_code, headers = api_instance.connect_taboola_ads_credentials_with_http_info(connect_taboola_ads_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectTaboolaAdsCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_taboola_ads_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_taboola_ads_credentials_request** | [**ConnectTaboolaAdsCredentialsRequest**](ConnectTaboolaAdsCredentialsRequest.md) |  |  |

### Return type

[**ConnectTaboolaAdsCredentials200Response**](ConnectTaboolaAdsCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_trade_desk_ads_credentials

> <ConnectTradeDeskAdsCredentials200Response> connect_trade_desk_ads_credentials(connect_trade_desk_ads_credentials_request)

Connect a Trade Desk tracking tag

Connect a Trade Desk advertiser and the tracking tag your conversions count against, for the Real-Time Conversions API. The API takes no secret, so nothing secret is stored: get the Advertiser ID from Advertiser Preferences and ask your Trade Desk representative for a Real-Time Conversion tracking tag.  The Trade Desk does not check either id when it receives events, so a wrong id loses conversions silently: check the tag's conversions in The Trade Desk after the first sends. Connecting the same tag again replaces its advertiser.  Ads access is included on usage-based plans; on a legacy plan, switch to usage-based billing. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_trade_desk_ads_credentials_request = Zernio::ConnectTradeDeskAdsCredentialsRequest.new({advertiser_id: 'advertiser_id_example', tracker_id: 'tracker_id_example', profile_id: 'profile_id_example'}) # ConnectTradeDeskAdsCredentialsRequest | 

begin
  # Connect a Trade Desk tracking tag
  result = api_instance.connect_trade_desk_ads_credentials(connect_trade_desk_ads_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_trade_desk_ads_credentials: #{e}"
end
```

#### Using the connect_trade_desk_ads_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectTradeDeskAdsCredentials200Response>, Integer, Hash)> connect_trade_desk_ads_credentials_with_http_info(connect_trade_desk_ads_credentials_request)

```ruby
begin
  # Connect a Trade Desk tracking tag
  data, status_code, headers = api_instance.connect_trade_desk_ads_credentials_with_http_info(connect_trade_desk_ads_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectTradeDeskAdsCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_trade_desk_ads_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_trade_desk_ads_credentials_request** | [**ConnectTradeDeskAdsCredentialsRequest**](ConnectTradeDeskAdsCredentialsRequest.md) |  |  |

### Return type

[**ConnectTradeDeskAdsCredentials200Response**](ConnectTradeDeskAdsCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_trade_desk_ads_partner

> <ConnectTradeDeskAdsPartner200Response> connect_trade_desk_ads_partner(connect_trade_desk_ads_partner_request)

Connect a Trade Desk partner for ads management

Connects a Trade Desk partner with an API token for ads management. Sending conversions to a tracking tag is a separate connection: `POST /v1/connect/tradedesk-ads/credentials`.  Connects a Trade Desk partner with an API token. The Trade Desk has no OAuth: your Trade Desk account manager enables API access for your user, who then creates a token in the Partner Portal under Manage API Tokens.  Zernio lists the partner's advertisers with the token before saving anything. Each advertiser becomes an ad account of the connection (`GET /v1/ads/accounts`), and `adAccountIds` keeps only some of them. The token is stored encrypted and never returned.  Ads access is included on usage-based plans; on a legacy plan, switch to usage-based billing. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_trade_desk_ads_partner_request = Zernio::ConnectTradeDeskAdsPartnerRequest.new({partner_id: 'partner_id_example', api_token: 'api_token_example', profile_id: 'profile_id_example'}) # ConnectTradeDeskAdsPartnerRequest | 

begin
  # Connect a Trade Desk partner for ads management
  result = api_instance.connect_trade_desk_ads_partner(connect_trade_desk_ads_partner_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_trade_desk_ads_partner: #{e}"
end
```

#### Using the connect_trade_desk_ads_partner_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectTradeDeskAdsPartner200Response>, Integer, Hash)> connect_trade_desk_ads_partner_with_http_info(connect_trade_desk_ads_partner_request)

```ruby
begin
  # Connect a Trade Desk partner for ads management
  data, status_code, headers = api_instance.connect_trade_desk_ads_partner_with_http_info(connect_trade_desk_ads_partner_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectTradeDeskAdsPartner200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_trade_desk_ads_partner_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_trade_desk_ads_partner_request** | [**ConnectTradeDeskAdsPartnerRequest**](ConnectTradeDeskAdsPartnerRequest.md) |  |  |

### Return type

[**ConnectTradeDeskAdsPartner200Response**](ConnectTradeDeskAdsPartner200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_webflow_with_site_token

> <ConnectWebflowWithSiteToken200Response> connect_webflow_with_site_token(connect_webflow_with_site_token_request)

Connect Webflow with a site API token

Connects one Webflow site using a site API token. Zernio checks the token's scopes, reads its site, and stores the token encrypted.  Create the token in the site's Site settings > Apps & integrations > API access, with Sites read-only and CMS read and write access.  ### What it supports  Webflow is a connect-only blog platform: each CMS collection with a rich text field is a blog in the Blogs API (`/v1/accounts/{accountId}/blogs`). It does not support social posts, inbox, analytics or ads.  - Publishing an article needs a site that has been published once. - Reconnecting the same site and profile updates the connection in place. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_webflow_with_site_token_request = Zernio::ConnectWebflowWithSiteTokenRequest.new({profile_id: 'profile_id_example', site_token: 'site_token_example'}) # ConnectWebflowWithSiteTokenRequest | 

begin
  # Connect Webflow with a site API token
  result = api_instance.connect_webflow_with_site_token(connect_webflow_with_site_token_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_webflow_with_site_token: #{e}"
end
```

#### Using the connect_webflow_with_site_token_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectWebflowWithSiteToken200Response>, Integer, Hash)> connect_webflow_with_site_token_with_http_info(connect_webflow_with_site_token_request)

```ruby
begin
  # Connect Webflow with a site API token
  data, status_code, headers = api_instance.connect_webflow_with_site_token_with_http_info(connect_webflow_with_site_token_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectWebflowWithSiteToken200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_webflow_with_site_token_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_webflow_with_site_token_request** | [**ConnectWebflowWithSiteTokenRequest**](ConnectWebflowWithSiteTokenRequest.md) |  |  |

### Return type

[**ConnectWebflowWithSiteToken200Response**](ConnectWebflowWithSiteToken200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_wechat_credentials

> <ConnectWechatCredentials200Response> connect_wechat_credentials(connect_wechat_credentials_request)

Connect WeChat Official Account

Connect a verified WeChat Official Account (Service Account) with its AppID and AppSecret (Weixin Official Accounts Platform > Settings and Development > Basic Configuration).  Before calling this, add every IP from GET /v1/connect/wechat/ip-whitelist to the account's API IP whitelist on the same page. WeChat refuses calls from any other IP, and this endpoint then returns 400 with code `wechat_ip_not_whitelisted`.  The response carries a Server URL, a Token and an EncodingAESKey. Paste them into Server Configuration on the same page, choose Safe mode for message encryption, and enable the configuration. Until then WeChat delivers nothing to Zernio.  Enabling Server Configuration turns off the auto-replies and menus set in the WeChat dashboard.  Reconnecting the same AppID on the same profile keeps the existing Token and EncodingAESKey, so nothing has to be pasted again. To get your userId for the state parameter, call GET /v1/users which includes a currentUserId field. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_wechat_credentials_request = Zernio::ConnectWechatCredentialsRequest.new({app_id: 'app_id_example', app_secret: 'app_secret_example', state: '6507a1b2c3d4e5f6a7b8c9d0-6507a1b2c3d4e5f6a7b8c9d1'}) # ConnectWechatCredentialsRequest | 

begin
  # Connect WeChat Official Account
  result = api_instance.connect_wechat_credentials(connect_wechat_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_wechat_credentials: #{e}"
end
```

#### Using the connect_wechat_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectWechatCredentials200Response>, Integer, Hash)> connect_wechat_credentials_with_http_info(connect_wechat_credentials_request)

```ruby
begin
  # Connect WeChat Official Account
  data, status_code, headers = api_instance.connect_wechat_credentials_with_http_info(connect_wechat_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectWechatCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_wechat_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_wechat_credentials_request** | [**ConnectWechatCredentialsRequest**](ConnectWechatCredentialsRequest.md) |  |  |

### Return type

[**ConnectWechatCredentials200Response**](ConnectWechatCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_whats_app_credentials

> <ConnectWhatsAppCredentials200Response> connect_whats_app_credentials(connect_whats_app_credentials_request)

Connect WhatsApp via credentials

Connect a WhatsApp Business Account by providing Meta credentials directly. This is the headless alternative to the Embedded Signup browser flow.  ### Getting the credentials  1. Go to Meta Business Suite (business.facebook.com) 2. Create or select a WhatsApp Business Account 3. In Business Settings > System Users, create a System User 4. Assign it the whatsapp_business_management and whatsapp_business_messaging permissions 5. Generate a permanent access token 6. Get the WABA ID from WhatsApp Manager > Account Tools > Phone Numbers 7. Get the Phone Number ID from the same page (click on the number)  ### Warning: webhook delivery moves to Zernio  Zernio requests a callback override for your Meta app's subscription to this WABA. Once it succeeds, events for this WABA go to Zernio immediately and stop reaching that app's previous callback.  Do not unsubscribe your app from the WABA afterward: that also cuts off Zernio's delivery, and recovery requires calling this endpoint again. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_whats_app_credentials_request = Zernio::ConnectWhatsAppCredentialsRequest.new({profile_id: 'profile_id_example', access_token: 'access_token_example', waba_id: 'waba_id_example', phone_number_id: 'phone_number_id_example'}) # ConnectWhatsAppCredentialsRequest | 

begin
  # Connect WhatsApp via credentials
  result = api_instance.connect_whats_app_credentials(connect_whats_app_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_whats_app_credentials: #{e}"
end
```

#### Using the connect_whats_app_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectWhatsAppCredentials200Response>, Integer, Hash)> connect_whats_app_credentials_with_http_info(connect_whats_app_credentials_request)

```ruby
begin
  # Connect WhatsApp via credentials
  data, status_code, headers = api_instance.connect_whats_app_credentials_with_http_info(connect_whats_app_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectWhatsAppCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_whats_app_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_whats_app_credentials_request** | [**ConnectWhatsAppCredentialsRequest**](ConnectWhatsAppCredentialsRequest.md) |  |  |

### Return type

[**ConnectWhatsAppCredentials200Response**](ConnectWhatsAppCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_whats_app_embedded_signup

> <ConnectWhatsAppEmbeddedSignup200Response> connect_whats_app_embedded_signup(connect_whats_app_embedded_signup_request, opts)

Connect WhatsApp from Embedded Signup

Exchange the authorization code Meta's Embedded Signup popup returned.  This is the call the Zernio-hosted signup page makes after the popup closes (`GET /v1/connect/whatsapp?signup=hosted`). It sends the `wabaId` and `phoneNumberId` Meta reported, so exactly the chosen number is connected. When both are omitted, the first number the token can see is used.  The code never passes through a `redirect_uri`, so `POST /v1/connect/{platform}` cannot accept it.  Authenticates with an API key, or with the connect token the hosted flow issues (`X-Connect-Token` header). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_whats_app_embedded_signup_request = Zernio::ConnectWhatsAppEmbeddedSignupRequest.new({code: 'code_example', profile_id: 'profile_id_example'}) # ConnectWhatsAppEmbeddedSignupRequest | 
opts = {
  x_connect_token: 'x_connect_token_example' # String | Connect token issued by the hosted signup flow, accepted instead of an API key.
}

begin
  # Connect WhatsApp from Embedded Signup
  result = api_instance.connect_whats_app_embedded_signup(connect_whats_app_embedded_signup_request, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_whats_app_embedded_signup: #{e}"
end
```

#### Using the connect_whats_app_embedded_signup_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectWhatsAppEmbeddedSignup200Response>, Integer, Hash)> connect_whats_app_embedded_signup_with_http_info(connect_whats_app_embedded_signup_request, opts)

```ruby
begin
  # Connect WhatsApp from Embedded Signup
  data, status_code, headers = api_instance.connect_whats_app_embedded_signup_with_http_info(connect_whats_app_embedded_signup_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectWhatsAppEmbeddedSignup200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_whats_app_embedded_signup_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_whats_app_embedded_signup_request** | [**ConnectWhatsAppEmbeddedSignupRequest**](ConnectWhatsAppEmbeddedSignupRequest.md) |  |  |
| **x_connect_token** | **String** | Connect token issued by the hosted signup flow, accepted instead of an API key. | [optional] |

### Return type

[**ConnectWhatsAppEmbeddedSignup200Response**](ConnectWhatsAppEmbeddedSignup200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_whop_ads_credentials

> <ConnectWhopAdsCredentials200Response> connect_whop_ads_credentials(connect_whop_ads_credentials_request)

Connect a Whop account

Connect a Whop account with an Account API key from the Whop dashboard (Developer > API keys). The key only has to be able to read its own account: Zernio calls `GET /accounts/me` once to learn the account id (`biz_...`) and name, then stores the key.  The connection unlocks the Whop Pixel through the tracking-tags API: the account id is the pixel, so `GET /v1/accounts/{accountId}/tracking-tags` lists it and `POST .../tracking-tags/{biz_...}/install` puts it on a Shopify store or WordPress site. Whop campaigns are not managed through Zernio. One Whop account per profile.  It also counts Whop sales: when the key has the `developer:manage_webhook` permission, Zernio registers its own webhook on the account (`payment.succeeded`, `refund.created`, `refund.updated`) and keeps its signing secret encrypted. Disconnecting removes the webhook.  Payments and refunds are stored as `Purchase` events (source `whop`) and go to the ad platforms once forwarding is turned on (`PATCH /v1/accounts/{accountId}/whop-settings`). A key without the permission still connects, with `salesWebhookRegistered: false`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_whop_ads_credentials_request = Zernio::ConnectWhopAdsCredentialsRequest.new({api_key: 'api_key_example', profile_id: 'profile_id_example'}) # ConnectWhopAdsCredentialsRequest | 

begin
  # Connect a Whop account
  result = api_instance.connect_whop_ads_credentials(connect_whop_ads_credentials_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_whop_ads_credentials: #{e}"
end
```

#### Using the connect_whop_ads_credentials_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectWhopAdsCredentials200Response>, Integer, Hash)> connect_whop_ads_credentials_with_http_info(connect_whop_ads_credentials_request)

```ruby
begin
  # Connect a Whop account
  data, status_code, headers = api_instance.connect_whop_ads_credentials_with_http_info(connect_whop_ads_credentials_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectWhopAdsCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_whop_ads_credentials_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_whop_ads_credentials_request** | [**ConnectWhopAdsCredentialsRequest**](ConnectWhopAdsCredentialsRequest.md) |  |  |

### Return type

[**ConnectWhopAdsCredentials200Response**](ConnectWhopAdsCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## connect_word_press_with_application_password

> <ConnectWordPressWithApplicationPassword200Response> connect_word_press_with_application_password(connect_word_press_with_application_password_request)

Connect self-hosted WordPress with an application password

Connects one self-hosted WordPress site using a WordPress username and application password.  - `siteUrl` must use HTTPS and may include the path where WordPress is installed. - Create an application password in the WordPress user's profile; do not send the user's login password.  Zernio discovers the REST API, verifies the credentials and required post/media/taxonomy capabilities, then stores the password encrypted.  Reconnecting the same site and profile updates the connection in place. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
connect_word_press_with_application_password_request = Zernio::ConnectWordPressWithApplicationPasswordRequest.new({profile_id: 'profile_id_example', site_url: 'site_url_example', username: 'username_example', application_password: 'application_password_example'}) # ConnectWordPressWithApplicationPasswordRequest | 

begin
  # Connect self-hosted WordPress with an application password
  result = api_instance.connect_word_press_with_application_password(connect_word_press_with_application_password_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_word_press_with_application_password: #{e}"
end
```

#### Using the connect_word_press_with_application_password_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectWordPressWithApplicationPassword200Response>, Integer, Hash)> connect_word_press_with_application_password_with_http_info(connect_word_press_with_application_password_request)

```ruby
begin
  # Connect self-hosted WordPress with an application password
  data, status_code, headers = api_instance.connect_word_press_with_application_password_with_http_info(connect_word_press_with_application_password_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectWordPressWithApplicationPassword200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->connect_word_press_with_application_password_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **connect_word_press_with_application_password_request** | [**ConnectWordPressWithApplicationPasswordRequest**](ConnectWordPressWithApplicationPasswordRequest.md) |  |  |

### Return type

[**ConnectWordPressWithApplicationPassword200Response**](ConnectWordPressWithApplicationPassword200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_connect_custom_domain

> <CreateConnectCustomDomain201Response> create_connect_custom_domain(create_connect_custom_domain_request)

Add a custom domain

Adds a subdomain you control. The answer lists the two DNS records to add at your DNS provider: a CNAME that points the subdomain at Zernio and a TXT record that proves it is yours.  Nothing is registered until the TXT record is found; then the certificate is issued and `status` turns `active`, usually within minutes.  Connect links only move to the domain once it is active and `connectEnabled` is true. Requires the workspace settings permission (owner or admin).

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
create_connect_custom_domain_request = Zernio::CreateConnectCustomDomainRequest.new({hostname: 'connect.yourbrand.com'}) # CreateConnectCustomDomainRequest | 

begin
  # Add a custom domain
  result = api_instance.create_connect_custom_domain(create_connect_custom_domain_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->create_connect_custom_domain: #{e}"
end
```

#### Using the create_connect_custom_domain_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateConnectCustomDomain201Response>, Integer, Hash)> create_connect_custom_domain_with_http_info(create_connect_custom_domain_request)

```ruby
begin
  # Add a custom domain
  data, status_code, headers = api_instance.create_connect_custom_domain_with_http_info(create_connect_custom_domain_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateConnectCustomDomain201Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->create_connect_custom_domain_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_connect_custom_domain_request** | [**CreateConnectCustomDomainRequest**](CreateConnectCustomDomainRequest.md) |  |  |

### Return type

[**CreateConnectCustomDomain201Response**](CreateConnectCustomDomain201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_google_business_location

> <CreateGoogleBusinessLocation200Response> create_google_business_location(account_id, create_google_business_location_request, opts)

Create Google Business Profile location

Creates a Google Business Profile listing under the Google account of this Zernio account and attaches it to this account, so verification, details, posts and reviews work on it right away.  Only for an account with no location yet (connected with `allowNoLocation`). If the account already has a location, the request is rejected with 409 and nothing is created.  Search first with `POST /v1/accounts/{accountId}/gmb-locations/search` to avoid duplicating an existing listing, and pick `primaryCategory` from `GET /v1/accounts/{accountId}/gmb-categories`.  Required by Google: `title`, `languageCode` (immutable once set) and `primaryCategory`. At least one of `storefrontAddress` or `serviceArea` is required. When `storefrontAddress` is absent, at least one of `phone` or `websiteUri` is required. Both rules are checked before Google is called and a violation returns 400 naming the field.  Set `validateOnly` to check the request with Google without creating anything: the response carries the would-be `location` and nothing is attached.  A new listing is not on Google Maps until it is verified. `voiceOfMerchantState.hasVoiceOfMerchant` is `false` after creation; start verification with the `gmb-verifications` endpoints. `voiceOfMerchantState` is `null` if Google could not return it, and the listing was still created.  If Google creates the listing but it cannot be attached, the error message names the created `locations/<id>`; attach it with `PUT /v1/accounts/{accountId}/gmb-locations`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | 
create_google_business_location_request = Zernio::CreateGoogleBusinessLocationRequest.new({title: 'title_example', language_code: 'language_code_example', primary_category: 'primary_category_example'}) # CreateGoogleBusinessLocationRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | Optional client-generated unique key (e.g. a UUID) that makes retries safe.  - Same key + same body: replays the original response. - Same key + different body: 422. - Key still processing: 409.  A request cut off mid-handler (e.g. by a function timeout) can leave its key in progress, answering 409 until the key expires after 24 hours.  On the Ads create, boost and duplicate endpoints, a same-body retry runs again once the cut-off request started more than 15 minutes ago. 
}

begin
  # Create Google Business Profile location
  result = api_instance.create_google_business_location(account_id, create_google_business_location_request, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->create_google_business_location: #{e}"
end
```

#### Using the create_google_business_location_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateGoogleBusinessLocation200Response>, Integer, Hash)> create_google_business_location_with_http_info(account_id, create_google_business_location_request, opts)

```ruby
begin
  # Create Google Business Profile location
  data, status_code, headers = api_instance.create_google_business_location_with_http_info(account_id, create_google_business_location_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateGoogleBusinessLocation200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->create_google_business_location_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |
| **create_google_business_location_request** | [**CreateGoogleBusinessLocationRequest**](CreateGoogleBusinessLocationRequest.md) |  |  |
| **idempotency_key** | **String** | Optional client-generated unique key (e.g. a UUID) that makes retries safe.  - Same key + same body: replays the original response. - Same key + different body: 422. - Key still processing: 409.  A request cut off mid-handler (e.g. by a function timeout) can leave its key in progress, answering 409 until the key expires after 24 hours.  On the Ads create, boost and duplicate endpoints, a same-body retry runs again once the cut-off request started more than 15 minutes ago.  | [optional] |

### Return type

[**CreateGoogleBusinessLocation200Response**](CreateGoogleBusinessLocation200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_google_org_connection

> <CreateGoogleOrgConnection201Response> create_google_org_connection(create_google_org_connection_request)

Start a Google Workspace organization connection

Creates an organization connection for a Google Workspace domain. A super admin then delegates Zernio's client ID with the returned scopes, and you add mailboxes without each user signing in.  ### Flow  1. Add `setup.dnsRecord` (a TXT record) to the domain. It proves the domain's owner set up this connection. 2. A super admin adds `setup.clientId` with `setup.scopes` under domain-wide delegation in the Admin console. 3. Call `POST /v1/org-connections/{orgConnectionId}/verify` with any mailbox in the domain. 4. Add mailboxes with `POST /v1/org-connections/{orgConnectionId}/mailboxes`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
create_google_org_connection_request = Zernio::CreateGoogleOrgConnectionRequest.new({profile_id: 'profile_id_example', domain: 'acme.com', scopes: ['email']}) # CreateGoogleOrgConnectionRequest | 

begin
  # Start a Google Workspace organization connection
  result = api_instance.create_google_org_connection(create_google_org_connection_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->create_google_org_connection: #{e}"
end
```

#### Using the create_google_org_connection_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateGoogleOrgConnection201Response>, Integer, Hash)> create_google_org_connection_with_http_info(create_google_org_connection_request)

```ruby
begin
  # Start a Google Workspace organization connection
  data, status_code, headers = api_instance.create_google_org_connection_with_http_info(create_google_org_connection_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateGoogleOrgConnection201Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->create_google_org_connection_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_google_org_connection_request** | [**CreateGoogleOrgConnectionRequest**](CreateGoogleOrgConnectionRequest.md) |  |  |

### Return type

[**CreateGoogleOrgConnection201Response**](CreateGoogleOrgConnection201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_microsoft_org_connection

> <CreateGoogleOrgConnection201Response> create_microsoft_org_connection(create_microsoft_org_connection_request)

Start a Microsoft 365 organization connection

Creates an organization connection for a Microsoft 365 tenant. An administrator opens `setup.adminConsentUrl` and approves Zernio's application permissions once, then you add mailboxes without each user signing in.  After consent Microsoft sends the administrator to `redirectUrl` with `orgConnectionId`, `status` (`active`, `pending` or `denied`) and `tenant`.  Application permissions reach every mailbox in the tenant. Administrators can scope them with an Exchange Online application access policy or RBAC for Applications. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
create_microsoft_org_connection_request = Zernio::CreateMicrosoftOrgConnectionRequest.new({profile_id: 'profile_id_example', scopes: ['email']}) # CreateMicrosoftOrgConnectionRequest | 

begin
  # Start a Microsoft 365 organization connection
  result = api_instance.create_microsoft_org_connection(create_microsoft_org_connection_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->create_microsoft_org_connection: #{e}"
end
```

#### Using the create_microsoft_org_connection_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateGoogleOrgConnection201Response>, Integer, Hash)> create_microsoft_org_connection_with_http_info(create_microsoft_org_connection_request)

```ruby
begin
  # Start a Microsoft 365 organization connection
  data, status_code, headers = api_instance.create_microsoft_org_connection_with_http_info(create_microsoft_org_connection_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateGoogleOrgConnection201Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->create_microsoft_org_connection_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_microsoft_org_connection_request** | [**CreateMicrosoftOrgConnectionRequest**](CreateMicrosoftOrgConnectionRequest.md) |  |  |

### Return type

[**CreateGoogleOrgConnection201Response**](CreateGoogleOrgConnection201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_o_auth_app

> <CreateOAuthApp201Response> create_o_auth_app(create_o_auth_app_request)

Add an OAuth app

Saves your app's client ID and secret for a platform.  The keys are checked with the platform first:  - Keys it rejects return 400 OAUTH_APP_KEYS_REJECTED and are not saved. - Keys it could not check are saved with status `unchecked`.  Allow the returned `redirectUri` in your app's settings on the platform before connecting.  Only the account owner or a full-access team member can add apps, and not with a profile-scoped API key. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
create_o_auth_app_request = Zernio::CreateOAuthAppRequest.new({platform: 'platform_example', label: 'label_example', client_id: 'client_id_example', client_secret: 'client_secret_example'}) # CreateOAuthAppRequest | 

begin
  # Add an OAuth app
  result = api_instance.create_o_auth_app(create_o_auth_app_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->create_o_auth_app: #{e}"
end
```

#### Using the create_o_auth_app_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateOAuthApp201Response>, Integer, Hash)> create_o_auth_app_with_http_info(create_o_auth_app_request)

```ruby
begin
  # Add an OAuth app
  data, status_code, headers = api_instance.create_o_auth_app_with_http_info(create_o_auth_app_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateOAuthApp201Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->create_o_auth_app_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_o_auth_app_request** | [**CreateOAuthAppRequest**](CreateOAuthAppRequest.md) |  |  |

### Return type

[**CreateOAuthApp201Response**](CreateOAuthApp201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_pinterest_board

> <CreatePinterestBoard201Response> create_pinterest_board(account_id, create_pinterest_board_request)

Create Pinterest board

Creates a new board on the connected Pinterest account. The returned board ID can be used immediately as `platformSpecificData.boardId` when creating a Pinterest post.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | 
create_pinterest_board_request = Zernio::CreatePinterestBoardRequest.new({name: 'name_example'}) # CreatePinterestBoardRequest | 

begin
  # Create Pinterest board
  result = api_instance.create_pinterest_board(account_id, create_pinterest_board_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->create_pinterest_board: #{e}"
end
```

#### Using the create_pinterest_board_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreatePinterestBoard201Response>, Integer, Hash)> create_pinterest_board_with_http_info(account_id, create_pinterest_board_request)

```ruby
begin
  # Create Pinterest board
  data, status_code, headers = api_instance.create_pinterest_board_with_http_info(account_id, create_pinterest_board_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreatePinterestBoard201Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->create_pinterest_board_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |
| **create_pinterest_board_request** | [**CreatePinterestBoardRequest**](CreatePinterestBoardRequest.md) |  |  |

### Return type

[**CreatePinterestBoard201Response**](CreatePinterestBoard201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_platform_invite

> <CreatePlatformInvite200Response> create_platform_invite(create_platform_invite_request)

Create a connect link

Create a single-use link that lets someone else connect their account to one of your profiles, without a Zernio login.  For Instagram, choose how they sign in with loginMethod. With facebook_login they sign in with Facebook and pick the Page linked to their Instagram account. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
create_platform_invite_request = Zernio::CreatePlatformInviteRequest.new({profile_id: 'profile_id_example', platform: 'facebook'}) # CreatePlatformInviteRequest | 

begin
  # Create a connect link
  result = api_instance.create_platform_invite(create_platform_invite_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->create_platform_invite: #{e}"
end
```

#### Using the create_platform_invite_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreatePlatformInvite200Response>, Integer, Hash)> create_platform_invite_with_http_info(create_platform_invite_request)

```ruby
begin
  # Create a connect link
  data, status_code, headers = api_instance.create_platform_invite_with_http_info(create_platform_invite_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreatePlatformInvite200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->create_platform_invite_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_platform_invite_request** | [**CreatePlatformInviteRequest**](CreatePlatformInviteRequest.md) |  |  |

### Return type

[**CreatePlatformInvite200Response**](CreatePlatformInvite200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_youtube_playlist

> <CreateYoutubePlaylist201Response> create_youtube_playlist(account_id, create_youtube_playlist_request)

Create YouTube playlist

Creates an empty playlist on the connected YouTube channel. Requires a title; privacy defaults to private.  Returns the same playlist shape as the list endpoint. Pass the returned playlist.id as platformSpecificData.playlistId when publishing a video. Does not change the account's default playlist.  ### Requirements and cost  - Requires the youtube or youtube.force-ssl OAuth scope. - Costs 50 YouTube quota units.  ### Retries  This operation is not idempotent and is not automatically retried. Repeating a request can create another playlist, including after a timeout. List playlists before retrying an ambiguous failure.  ### Official series  Official series settings are not exposed by YouTube's public API and must be enabled manually in YouTube's desktop playlist settings. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | 
create_youtube_playlist_request = Zernio::CreateYoutubePlaylistRequest.new({title: 'title_example'}) # CreateYoutubePlaylistRequest | 

begin
  # Create YouTube playlist
  result = api_instance.create_youtube_playlist(account_id, create_youtube_playlist_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->create_youtube_playlist: #{e}"
end
```

#### Using the create_youtube_playlist_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateYoutubePlaylist201Response>, Integer, Hash)> create_youtube_playlist_with_http_info(account_id, create_youtube_playlist_request)

```ruby
begin
  # Create YouTube playlist
  data, status_code, headers = api_instance.create_youtube_playlist_with_http_info(account_id, create_youtube_playlist_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateYoutubePlaylist201Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->create_youtube_playlist_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |
| **create_youtube_playlist_request** | [**CreateYoutubePlaylistRequest**](CreateYoutubePlaylistRequest.md) |  |  |

### Return type

[**CreateYoutubePlaylist201Response**](CreateYoutubePlaylist201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_connect_custom_domain

> delete_connect_custom_domain(domain_id)

Remove a custom domain

Removes the domain and its certificate. New connect links open on zernio.com again and links already sent on the domain stop working; you can then delete both DNS records. Requires the workspace settings permission (owner or admin).

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
domain_id = 'domain_id_example' # String | The custom domain's id.

begin
  # Remove a custom domain
  api_instance.delete_connect_custom_domain(domain_id)
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->delete_connect_custom_domain: #{e}"
end
```

#### Using the delete_connect_custom_domain_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_connect_custom_domain_with_http_info(domain_id)

```ruby
begin
  # Remove a custom domain
  data, status_code, headers = api_instance.delete_connect_custom_domain_with_http_info(domain_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->delete_connect_custom_domain_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **domain_id** | **String** | The custom domain&#39;s id. |  |

### Return type

nil (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_o_auth_app

> <DeleteOAuthApp200Response> delete_o_auth_app(app_id, opts)

Remove an OAuth app

Removes the app. Accounts connected through it can no longer refresh their tokens, so when any are connected the call returns 409 OAUTH_APP_IN_USE with `details.accountCount` unless `confirm=true` is passed. With confirm, those accounts are marked as needing reconnection and each fires `account.disconnected`.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
app_id = 'app_id_example' # String | 
opts = {
  confirm: true # Boolean | 
}

begin
  # Remove an OAuth app
  result = api_instance.delete_o_auth_app(app_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->delete_o_auth_app: #{e}"
end
```

#### Using the delete_o_auth_app_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DeleteOAuthApp200Response>, Integer, Hash)> delete_o_auth_app_with_http_info(app_id, opts)

```ruby
begin
  # Remove an OAuth app
  data, status_code, headers = api_instance.delete_o_auth_app_with_http_info(app_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DeleteOAuthApp200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->delete_o_auth_app_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **app_id** | **String** |  |  |
| **confirm** | **Boolean** |  | [optional][default to false] |

### Return type

[**DeleteOAuthApp200Response**](DeleteOAuthApp200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## delete_org_connection

> <DeleteOrgConnection200Response> delete_org_connection(org_connection_id)

Delete an organization connection

Deletes the connection. Mailboxes added from it stay on the profile and answer `401` `reconnect_required` until you disconnect them or connect them another way.  `mailboxAccountIds` lists them. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
org_connection_id = 'org_connection_id_example' # String | 

begin
  # Delete an organization connection
  result = api_instance.delete_org_connection(org_connection_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->delete_org_connection: #{e}"
end
```

#### Using the delete_org_connection_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DeleteOrgConnection200Response>, Integer, Hash)> delete_org_connection_with_http_info(org_connection_id)

```ruby
begin
  # Delete an organization connection
  data, status_code, headers = api_instance.delete_org_connection_with_http_info(org_connection_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DeleteOrgConnection200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->delete_org_connection_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **org_connection_id** | **String** |  |  |

### Return type

[**DeleteOrgConnection200Response**](DeleteOrgConnection200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_amazon_ads_connect_url

> <GetAmazonAdsConnectUrl200Response> get_amazon_ads_connect_url(profile_id, opts)

Get Amazon Ads OAuth connect URL

Starts Login with Amazon for Amazon Ads (scope `advertising::campaign_management`). The Amazon login becomes an account with platform `amazonads`.  Every seller and vendor advertiser profile it reaches, in the NA, EU and FE regions, is an ad account (`GET /v1/ads/accounts`) and a conversions destination (`GET /v1/ads/conversions/destinations`).  Pass `region` so the user signs in on their own region's Amazon consent page; the connection still reaches the profiles of every region.  Errors on the redirect: `amazonads_no_profiles` (the login reaches no advertiser), `amazonads_no_refresh_token`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
profile_id = 'profile_id_example' # String | Your Zernio profile ID (get from /v1/profiles).
opts = {
  redirect_url: 'redirect_url_example', # String | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme.
  reconnect_account_id: 'reconnect_account_id_example', # String | Zernio account ID of the Amazon Ads account being reconnected.
  region: 'NA' # String | Amazon region whose consent page the user signs in on: NA (amazon.com), EU (Europe, Middle East, India) or FE (Japan, Australia, Singapore).
}

begin
  # Get Amazon Ads OAuth connect URL
  result = api_instance.get_amazon_ads_connect_url(profile_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_amazon_ads_connect_url: #{e}"
end
```

#### Using the get_amazon_ads_connect_url_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetAmazonAdsConnectUrl200Response>, Integer, Hash)> get_amazon_ads_connect_url_with_http_info(profile_id, opts)

```ruby
begin
  # Get Amazon Ads OAuth connect URL
  data, status_code, headers = api_instance.get_amazon_ads_connect_url_with_http_info(profile_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetAmazonAdsConnectUrl200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_amazon_ads_connect_url_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Your Zernio profile ID (get from /v1/profiles). |  |
| **redirect_url** | **String** | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme. | [optional] |
| **reconnect_account_id** | **String** | Zernio account ID of the Amazon Ads account being reconnected. | [optional] |
| **region** | **String** | Amazon region whose consent page the user signs in on: NA (amazon.com), EU (Europe, Middle East, India) or FE (Japan, Australia, Singapore). | [optional][default to &#39;NA&#39;] |

### Return type

[**GetAmazonAdsConnectUrl200Response**](GetAmazonAdsConnectUrl200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_campaign_manager_connect_url

> <GetGoogleAnalyticsConnectUrl200Response> get_campaign_manager_connect_url(profile_id, opts)

Get Campaign Manager 360 OAuth connect URL

Starts Google OAuth for Campaign Manager 360 (Floodlight). Each connected CM360 user profile becomes an account with platform `campaignmanager360`; it receives the conversions you forward to its Floodlight activities and does not post.  Requested scopes:  - `https://www.googleapis.com/auth/datamanager`: conversions go through Google's Data Manager API. - `https://www.googleapis.com/auth/dfatrafficking`: only to list advertisers and Floodlight activities; Campaign Manager has no read-only trafficking scope. - `https://www.googleapis.com/auth/dfareporting`: to read the standard and Floodlight reports. Accounts connected before Campaign Manager 360 reports launched lack it and must reconnect once to read reports. `metadata.campaignmanager360.reportsEnabled` says whether an account has it.  ### Flow  Redirect the user to `authUrl`.  - **One CM360 user profile:** Zernio connects it and redirects to `redirect_url` (or the dashboard) with `connected=campaignmanager360`, `profileId`, `accountId` and `username`. - **Several:** the user first picks one on a Zernio-hosted page, which then redirects the same way.  Then list the Floodlight activities with `GET /v1/ads/conversions/destinations?accountId=...`.  ### Your own picker  Add `headless=true` to `redirect_url`. Zernio then redirects there with `step=select_profile`, `profileId`, `platform=campaignmanager360` and a `pendingDataToken` for `GET /v1/connect/campaignmanager360/profiles` and `POST /v1/connect/campaignmanager360/select-profile`.  ### Errors  On failure the redirect carries `error`, `platform=campaignmanager360` and `error_message`. Errors include:  - `campaignmanager360_scope_missing`: the user unticked the conversions or the Floodlight permission. - `campaignmanager360_no_profiles`: the Google account has no Campaign Manager 360 user profile. - `campaignmanager360_no_refresh_token`: Google returned no refresh token; connect again. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
profile_id = 'profile_id_example' # String | Your Zernio profile ID (get from /v1/profiles).
opts = {
  redirect_url: 'redirect_url_example', # String | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as `myapp://callback`; relative and unsafe URLs return 400.
  reconnect_account_id: 'reconnect_account_id_example' # String | Zernio account ID of the Campaign Manager 360 account being reconnected. Picking a different CM360 profile then fails instead of adding a second account.
}

begin
  # Get Campaign Manager 360 OAuth connect URL
  result = api_instance.get_campaign_manager_connect_url(profile_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_campaign_manager_connect_url: #{e}"
end
```

#### Using the get_campaign_manager_connect_url_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetGoogleAnalyticsConnectUrl200Response>, Integer, Hash)> get_campaign_manager_connect_url_with_http_info(profile_id, opts)

```ruby
begin
  # Get Campaign Manager 360 OAuth connect URL
  data, status_code, headers = api_instance.get_campaign_manager_connect_url_with_http_info(profile_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetGoogleAnalyticsConnectUrl200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_campaign_manager_connect_url_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Your Zernio profile ID (get from /v1/profiles). |  |
| **redirect_url** | **String** | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as &#x60;myapp://callback&#x60;; relative and unsafe URLs return 400. | [optional] |
| **reconnect_account_id** | **String** | Zernio account ID of the Campaign Manager 360 account being reconnected. Picking a different CM360 profile then fails instead of adding a second account. | [optional] |

### Return type

[**GetGoogleAnalyticsConnectUrl200Response**](GetGoogleAnalyticsConnectUrl200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_connect_custom_domain

> <CreateConnectCustomDomain201Response> get_connect_custom_domain(domain_id)

Get a custom domain

The custom domain with its status and DNS records.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
domain_id = 'domain_id_example' # String | The custom domain's id.

begin
  # Get a custom domain
  result = api_instance.get_connect_custom_domain(domain_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_connect_custom_domain: #{e}"
end
```

#### Using the get_connect_custom_domain_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateConnectCustomDomain201Response>, Integer, Hash)> get_connect_custom_domain_with_http_info(domain_id)

```ruby
begin
  # Get a custom domain
  data, status_code, headers = api_instance.get_connect_custom_domain_with_http_info(domain_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateConnectCustomDomain201Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_connect_custom_domain_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **domain_id** | **String** | The custom domain&#39;s id. |  |

### Return type

[**CreateConnectCustomDomain201Response**](CreateConnectCustomDomain201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_connect_handoff

> <ConnectHandoff> get_connect_handoff(handoff_id)

Get a phone handoff

Shows where a connect started with `handoff=true` on `GET /v1/connect/{platform}` stands.  ### States  - `waiting`: until the QR code is scanned - `opened`: the phone opened it - `connected`: with the new accounts - `failed`: with the error the flow ended on (the same `error` codes as the redirect flow) - `expired`: nobody opened the QR code within its 30 minutes  ### Polling  Poll it every 2 to 5 seconds while your QR code is shown, and stop once it is `connected`, `failed` or `expired`.  It is readable for 60 minutes after it was created, then 404. A handoff created by another workspace is also 404. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
handoff_id = '38400000-8cf0-11bd-b23e-10b96e4ef00d' # String | `handoff.id` from the connect response.

begin
  # Get a phone handoff
  result = api_instance.get_connect_handoff(handoff_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_connect_handoff: #{e}"
end
```

#### Using the get_connect_handoff_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectHandoff>, Integer, Hash)> get_connect_handoff_with_http_info(handoff_id)

```ruby
begin
  # Get a phone handoff
  data, status_code, headers = api_instance.get_connect_handoff_with_http_info(handoff_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectHandoff>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_connect_handoff_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **handoff_id** | **String** | &#x60;handoff.id&#x60; from the connect response. |  |

### Return type

[**ConnectHandoff**](ConnectHandoff.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_connect_url

> <GetConnectUrl200Response> get_connect_url(platform, profile_id, opts)

Get OAuth connect URL

Initiate an OAuth connection flow. Returns an authUrl to redirect the user to.  **X on prepaid-balance billing:** connecting is free, but every X post is paid from the balance ($0.015, or $0.20 with a link). At a $0 balance, POST /v1/posts to X returns 402 `insufficient_balance` (or waits for funds when scheduled), so fund the balance before the first post.  ### Modes  - Standard flow: Zernio hosts the selection UI, then redirects to your redirect_url. - Headless mode (headless=true): user is redirected to your redirect_url with OAuth data for custom UI. Use the platform-specific selection endpoints to complete.  ### Several accounts per platform  A profile can hold several accounts of the same platform. Connecting a different account adds it as a new account, and reconnecting the SAME account keeps it and all of its history.  Ads connections stay one per profile.  On a legacy plan limited to N profiles, a new account is refused with 403 `platform_account_limit` once N accounts of its platform are connected.  ### TikTok  Every connection now goes through the TikTok for Business app.  An authorization that leaves out a permission the connected account needs changes nothing at all and comes back as `missing_tiktok_permissions`. Connect again and accept every permission on TikTok's screen. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
platform = 'facebook' # String | Social media platform to connect. `snapchat` is a closed beta with no public release date: it returns 403 `PLATFORM_BETA_RESTRICTED` until the account is approved.
profile_id = 'profile_id_example' # String | Your Zernio profile ID (get from /v1/profiles). For WhatsApp, a Zernio-provisioned number can only be connected on the profile it was provisioned to; connecting from any other profile is rejected with a 409.
opts = {
  reconnect_account_id: 'reconnect_account_id_example', # String | Refresh this existing account: a Zernio account id of the same platform on this profile (otherwise 400).  The OAuth callback and the selection endpoints (select-page, select-organization, select-board, select-location, Instagram and Snapchat selection) refuse with `reconnect_account_mismatch` a login that would write to a different account of the platform on this profile instead of this one.  In headless mode the marker travels in the redirect_url we hand you, so pass that URL back unchanged to the selection endpoint. On X it counts toward the OAuth state limit described under redirect_url. 
  oauth_app_id: 'oauth_app_id_example', # String | Connect through one of your own OAuth apps (see /v1/connect/oauth-apps), so the consent screen shows your app and the platform's limits are your app's. Without it the connect runs on Zernio's app, whatever apps the workspace has saved.  - Only platforms listed in `platforms` of GET /v1/connect/oauth-apps accept an app. Any other returns 400, and so do ads connects (`adsConnect=true` in the redirect URL). - Connects that end on a destination picker also return 400, except Facebook Pages, Google Business locations, Pinterest boards and Snapchat public profiles (Instagram through Facebook Login, for example). - A LinkedIn connect through an app saves the member's own profile: organization pages, and mention lookups, stay on Zernio's app. - The connect requests the app's `scopeAreas`. `scopes` may narrow them but not add an area the app does not enable (400). - If the user does not grant every requested area, the account still connects and the redirect carries `missing_permissions=<areas>` (the headless POST returns `missingPermissions`). - A Microsoft login that connected with `email` or `calendar` but has no Exchange Online mailbox still connects (files work), and the redirect carries `mailboxNotice=mailbox_not_available`. Mail and calendar requests then answer 412 `mailbox_not_available`. - If the platform refuses a permission your app is not approved for, the redirect carries `error=oauth_app_scope_not_allowed`.  The account remembers the app, and token refresh, publishing and inbox run on it. Reconnecting through another app, or without one, moves the account to that app. 
  purpose: 'notifications', # String | Connect the account for notifications only. Slack and Telegram only: `GET /v1/connect/{platform}` returns 400 for any other platform, and other platforms' own connect endpoints ignore it.  The account is free, receives Zernio notifications, and cannot publish. To publish with it, connect it again without `purpose`. Refused with 400 when the channel or chat is already connected for publishing: connect a separate one for notifications. 
  expected_platform_user_id: 'expected_platform_user_id_example', # String | Only connect if the login lands on this platform account. Any other account ends the flow with `error=account_mismatch` (a 409 `account_mismatch` on POST /v1/connect/instagram/select-account) and nothing is written.  Compared with every id the platform reports for the authorized account:  - Any platform: the `platformUserId` of a Zernio account on this platform. - Instagram: either the app-scoped id or the professional account id (`metadata.instagramScopedId`, the `17841...` id that Facebook Login accounts hold as platformUserId). - TikTok: open_ids are app-scoped, so an id from your own TikTok app never matches. Use expectedUsername there.  Honoured by the OAuth callback (every platform that connects without a selection step, Instagram Login included) and by the Instagram selection step. On the other selection endpoints you choose the destination yourself.  In headless mode the marker travels in the redirect_url we hand you, so pass that URL back unchanged. On X it counts toward the OAuth state limit described under redirect_url. 
  expected_username: 'expected_username_example', # String | Only connect if the authorized account's handle is this one (case-insensitive, a leading @ is ignored). Otherwise the flow ends with `error=account_mismatch` and `error_message` naming the handle that was authorized, and nothing is written.  Same coverage and transport as expectedPlatformUserId; when both are sent, both must match. Use this on a first connection, where you hold the handle the user typed but no Zernio id yet. 
  expected_phone_number: 'expected_phone_number_example', # String | WhatsApp with `signup=hosted` only; ignored on other flows. The number (E.164) the user must connect. If they pick a different number in Meta's popup, the hosted page ends with a 409 `NUMBER_MISMATCH` naming the number they picked, and nothing is saved.  The full international number is compared, country code included. A number that differs only in its country code, or shares only its last digits, is a mismatch.  The only spellings treated as the same number are national re-spellings of one line, such as a Brazilian mobile with or without its ninth digit, or a Mexican mobile with or without the `1` after `+52`.  The pin is held server-side on the connect token, not in the hosted page URL, so removing it from the URL does not lift it.  It is also enforced on late completions: when the browser closes before the signup finishes, Zernio only connects the number in the background if it matches.  Use it to reconnect a known number safely. For a number bought from Zernio, the hosted page already expects that number and this value is ignored. 
  force_reauth: true, # Boolean | Instagram Login only (the default loginMethod); ignored elsewhere. Makes Instagram show its login page and ask for the credentials of the account to connect, even when another Instagram account is logged in on the device or app. Also hides the Facebook login option on that page.  Use it when the person connecting manages several Instagram accounts on one phone: otherwise Instagram logs in, and converts to a professional account, whichever account is active, before any consent screen. Pair it with expectedUsername to also refuse a wrong account at the end. 
  allow_no_location: true, # Boolean | Google Business only (`platform=googlebusiness`); any other platform answers 400. Lets a Google account with no Business Profile location finish the connect instead of ending with `error=no_google_locations`.  The selection step (`step=select_location`, or the hosted page) then lists no locations. Call `POST /v1/connect/googlebusiness/select-location` without `locationId` or `locations` to connect the account with no location (`needsLocation: true`).  Without it, a sign-in that lists no location still ends with `no_google_locations`. The marker travels in the redirect_url we hand you, so pass that URL back unchanged in headless mode. 
  redirect_url: 'redirect_url_example', # String | Your custom redirect URL after the connection completes. It MUST be an absolute http(s) URL or a custom app scheme for mobile deeplinks (e.g. myapp://callback). A relative path is rejected with 400 `INVALID_REDIRECT_URL`.  Redirects go straight to your `redirect_url` (both `http(s)` URLs and custom app schemes like `myapp://callback`) with the parameters below appended.  **X (twitter) length limit:** X caps the OAuth `state` at 500 characters and `redirect_url` travels directly inside it. Its URL-encoded form must be at most 258 characters for API callers, 310 for dashboard sessions.  In headless mode the appended `headless=true` counts toward that limit. A longer URL is rejected with 400 `INVALID_REDIRECT_URL`, naming how much to trim.  **Success params** are appended with the URL API, so an existing query string is preserved:  - Standard mode: connected={platform}&profileId=X&accountId=Y&username=Z. - X on prepaid-balance billing at a $0 balance: `billingNotice=x_balance_required` is added. The account is connected, but X posts wait or are refused (402 `insufficient_balance`) until the balance is funded. - The login landed on an account the profile already had connected, on a connect that named none (no `reconnectAccountId`, `expectedUsername` or `expectedPlatformUserId`): `accountNotice=already_connected` is added. No new account was added: `accountId` is that account, with its connection refreshed. - Platforms sign in whoever is logged in on the device, so to connect a different account the user logs out of the platform first, or uses a private window. On Instagram Login, `forceReauth=true` asks for the credentials of the account to connect instead. - Headless mode: OAuth data params for platforms requiring selection (e.g. LinkedIn orgs, Facebook pages). If no selection is needed, the account is created directly and the redirect includes accountId.  **Failure params:** the browser goes to the same redirect_url with `error` and `platform` appended (always present). `error_message`, `is_user_fixable`, `reason`, `dashboard_url`, `missing_scopes`, `error_reason` and the `platform_error*` params are conditional: treat them as optional.  An error Instagram shows on its own page never reaches redirect_url, for example when the user cancels the switch to a professional account. If no redirect arrives in time, offer a retry with a new connect URL.  Your own query params are kept on every redirect, but ours overwrite one of yours with the same name. On an error redirect we remove the internal `headless`, `adsConnect`, `adsScope`, `reconnectAccountId`, `expectedPlatformUserId` and `expectedUsername` markers added during the flow.  **Correlation** params appear on every redirect from an OAuth callback (success and failure) and on the `redirect_url` returned by the selection endpoints such as POST /v1/connect/facebook/select-page:  - `request_id`: the id we log that request under. Quote it when reporting a problem. - `stage`: where the flow ended. `authorize` = the platform's consent dialog returned an error or denial instead of a code. `callback` = we processed the returned code (success, a selection step, or a failure). - `stage` = `select_page`: the destination-selection endpoint (page, account, organization, board, location, profile or phone number) completed it.  **Error details:**  - `oauth_denied`: carries `error_message` and, when the platform sent them, its own `platform_error` (e.g. `access_denied`), `platform_error_reason` (e.g. `user_denied`) and `platform_error_description` (truncated to 500 characters). `is_user_fixable=true` when the platform reported that the user cancelled or declined. - `no_facebook_pages`: comes with `is_user_fixable=true`, an `error_message` telling the user to click \"Edit previous settings\" in Meta's dialog and tick the Page (or create one), and `error_reason` when Meta's token debug answered (values below). - `code_already_redeemed`: an earlier request already processed this authorization code and its result could not be replayed (a repeat from the same client gets that result instead). Not a failure: check GET /v1/accounts or wait for the `account.connected` webhook. - `missing_google_permissions` (YouTube, Google Business and Google Ads): the user unchecked permissions on Google's consent screen. Always with `is_user_fixable=true`. When Google reported granted scopes, `missing_scopes` lists the requested scopes not granted (comma-separated). Ask the user to connect again keeping every permission checked. - `no_youtube_channel`: Google authorized the account but it has no YouTube channel we can connect. Always with `is_user_fixable=true` and an `error_message`. - `account_suspended`: the account owner is on a hold, so no account can be connected until it is lifted. Connecting again does not help. - `platform_account_limit`: a legacy plan limited to N profiles already has N accounts of this platform connected. - `oauth_app_unavailable`: the connect named one of your own OAuth apps (`oauthAppId`) that can no longer be used. Comes with `is_user_fixable=true` and an `error_message`. - `oauth_app_scope_not_allowed`: the platform refused a requested scope for your own OAuth app (`invalid_scope`). Ask for fewer scopes or get the app approved for them.  Usual causes of `no_youtube_channel`: the user picked their personal Google identity instead of the Brand Account in Google's account chooser, they only have YouTube Studio access (not Brand Account owner or manager), or the account has no channel yet.  `error_reason` values for `no_facebook_pages`:  - `pages_permission_declined`: the user declined the pages_show_list permission. - `no_pages_granted`: the permission was granted with no Page ticked. Meta reports a user who manages no Page the same way, so this covers both. - `granted_pages_not_listed`: Pages were ticked but Meta listed none the user can manage, and a direct read of each ticked Page returned no access token.  **Headless `userProfile`:** on headless Facebook success (`step=select_page`) and headless Instagram `facebook_login` success (`step=select_account`), `userProfile` is JSON percent-encoded once before being set as a query param, so it is encoded twice on the wire.  After your framework decodes the query string once, run one more decodeURIComponent (or equivalent), then JSON.parse it. `tempToken` and `connect_token` are plain values.  **Error values.** This list is NOT exhaustive and new values may be added at any time: treat an unrecognized value as a generic failure rather than matching exhaustively. Existing values are not renamed or removed without notice.  - OAuth and callback: `oauth_denied`, `invalid_callback`, `invalid_state`, `unsupported_platform`, `connection_failed`, `internal_error`, `token_exchange_failed`, `byok_config_error`, `personal_account_not_supported`, `missing_google_permissions`, `missing_tiktok_permissions`, `platform_requires_destination`, `reconnect_account_mismatch`, `account_mismatch`, `instagram_login_method_mismatch`, `invalid_request`, `code_already_redeemed`, `oauth_app_unavailable`, `oauth_app_scope_not_allowed`. - Access and limits: `profile_not_found`, `invalid_profile_id`, `access_denied`, `account_suspended`, `account_limit_exceeded`, `platform_account_limit`, `profile_limit_exceeded`, `payment_required`. - Destination selection: `no_facebook_pages`, `facebook_pages_error`, `no_google_locations`, `google_locations_error`, `google_permission_denied`, `no_snapchat_public_profiles`, `snapchat_profiles_error`, `no_youtube_channel`, `discord_no_guild`, `slack_no_team`. - WhatsApp: `whatsapp_error`, `one_whatsapp_per_profile`, `whatsapp_number_already_connected`, `whatsapp_number_pinned_to_profile`, `whatsapp_coexistence_not_registered`, `connection_cancelled`. - Google Ads (platform=googleads): `google_ads_auth_failed`, `google_ads_invalid_state`, `google_ads_access_denied`, `google_ads_config_error`, `google_ads_token_failed`, `google_ads_quota_exhausted`, `google_ads_no_ad_accounts`, `google_ads_callback_error`. - TikTok Ads (platform=tiktokads): `tiktok_ads_auth_failed`, `tiktok_ads_invalid_state`, `tiktok_ads_access_denied`, `tiktok_ads_config_error`, `tiktok_ads_token_failed`, `tiktok_ads_account_not_found`, `tiktok_ads_callback_error`. - X Ads (platform=xads): `x_ads_denied`, `x_ads_auth_failed`, `x_ads_config_error`, `x_ads_account_not_found`, `x_ads_state_error`, `x_ads_token_failed`, `x_ads_token_missing`, `x_ads_callback_error`. - Reddit Ads (platform=redditads): `reddit_ads_auth_failed`, `reddit_ads_invalid_state`, `reddit_ads_access_denied`, `reddit_ads_scope_not_granted`, `reddit_ads_no_ad_accounts`, `reddit_ads_callback_error`. - Microsoft Ads (platform=microsoftads): `microsoft_ads_auth_failed`, `microsoft_ads_invalid_state`, `microsoft_ads_access_denied`, `microsoft_ads_scope_not_granted`, `microsoft_ads_unknown_user`, `microsoft_ads_no_ad_accounts`, `microsoft_ads_callback_error`. - Snapchat Ads (platform=snapchatads): `snapchat_ads_auth_failed`, `snapchat_ads_invalid_state`, `snapchat_ads_access_denied`, `snapchat_ads_no_ad_accounts`, `snapchat_ads_callback_error`. - Shopify (platform=shopify): `shopify_auth_failed`, `shopify_config_error`, `shopify_invalid_state`, `shopify_invalid_hmac`, `shopify_invalid_shop`, `shopify_missing_scopes`, `shopify_callback_error`.  Notes:  1. On this endpoint every upstream OAuth error collapses into `oauth_denied`, with the provider's values in the `platform_error*` params. The dedicated ads flows differ: they use their own denial slugs, and `google_ads_auth_failed` and `tiktok_ads_auth_failed` may carry the provider's raw error string in `error_message`. 2. On the tiktok and twitter ads flows `platform` carries the ads platform id (`tiktokads`, `xads`), not the value in the request path. The googleads, redditads, microsoftads, snapchatads and shopify flows report `googleads`, `redditads`, `microsoftads`, `snapchatads` and `shopify`. 3. `missing_tiktok_permissions`: the TikTok authorization left out a permission the already-connected account needs, so nothing changed and it keeps working as before. User-fixable: connect again and accept every permission on TikTok's screen. 4. `instagram_login_method_mismatch`: an Instagram Login authorization landed on a profile whose Instagram account is connected through Facebook Login, so nothing changed. To refresh it, connect again with `loginMethod=facebook_login`. To move it to Instagram Login, disconnect it first. 
  scopes: 'posting,analytics', # String | Comma-separated permission areas to request instead of the platform's full permission set.  **Values:** `read` (the read-only preset, below), or `posting`, `analytics`, `comments`, `messaging`, `comments_read`, `messaging_read`, `ads`, `ads_read`; on google and microsoft, `email`, `calendar`, `files`, `contacts`, `directory`; on microsoft only, `shared_mailboxes`. `directory` adds people search (Google: `directory.readonly` and `contacts.other.readonly`; Microsoft: `People.Read` and `User.ReadBasic.All`).  `shared_mailboxes` (Microsoft only) adds `Mail.ReadWrite.Shared` and `Mail.Send.Shared`, so the account can add shared mailboxes it has access to with `POST /v1/email/shared-mailboxes`. Pass it next to `email`. To add it to a connected account, reconnect with `scopes=email,shared_mailboxes`.  **Default:** omit it (what the dashboard does) to request everything the platform supports. Google and microsoft REQUIRE it (400 `INVALID_FIELD_VALUE` when absent) because their consent screens are reviewed per area.  When present, the consent dialog asks only for the scopes behind those areas, plus the scopes every connection needs (identity, token refresh, listing the pages, organizations or channels the user picks from).  - Scopes never asked for are absent from the account's `permissions`. The account keeps the requested areas in `scopeAreas`. - The health endpoints judge the account against those areas: an area never asked for reads `not_requested` and does not make it unhealthy, so an `analytics`-only account reports `canPost: false` with `status: healthy`. - A `posting`-only account cannot read analytics or the inbox until reconnected with more areas. - First comments need `comments`: a `posting`-only account publishes the post and skips the first comment. - Scopes in none of the areas (X likes, bookmarks and follows, Pinterest ads-only extras) are requested only when the parameter is omitted.  **Supported on** facebook, instagram (both login methods), linkedin, twitter, tiktok, youtube, threads, reddit, pinterest, googlebusiness and slack (via `GET /v1/connect/slack`).  **Rejected** with 400 `INVALID_FIELD_VALUE` (`param: scopes`) on bluesky, telegram, discord, snapchat and whatsapp (their dialog cannot be reduced), and for an empty list or an unknown area. Bluesky, Discord and Snapchat still take `read`, `comments_read` and `messaging_read` (see Read-only accounts); Telegram and WhatsApp have no read-only option yet.  **Read-only accounts.** `scopes=read` connects the account read-only. It expands to `analytics,comments_read,messaging_read`.  - `comments_read` and `messaging_read` can also be listed on their own, e.g. `scopes=posting,comments_read`. - A read area asks the platform for the same scopes as its write area where the platform cannot separate read from write (Meta comments and inbox, X, TikTok, Reddit, YouTube). Zernio refuses the writes itself. - Platforms whose dialog cannot be reduced (e.g. discord) show the full consent and store the account read-only. - Analytics, comments and the inbox read as usual. - Publishing (`POST /v1/posts`, `PUT /v1/posts/{postId}`, retry), comment writes (reply, edit, delete, hide, like, pin, private reply) and messages (send, start a conversation) answer 403 `account_read_only` (`permission_error`). - `details.requiredScope` names the missing area: `posting`, `comments` or `messaging`. With `posting,comments_read`, only comment writes get this 403. - Posts already scheduled on the account fail with \"This account was connected read-only. Reconnect it with Posting to publish, then reschedule the post.\" - To give it write access, reconnect it (`reconnectAccountId`) without `scopes` for full access, or with the area it needs. - Rejected with 400 `INVALID_FIELD_VALUE` on google and microsoft: pass their mailbox areas instead. - Accounts connected without `scopes`, or with a list that has no read area (e.g. `scopes=analytics`), keep every write.  What each area asks for, per platform (Google scopes shortened to their last path segment):  | Platform | `posting` | `analytics` | `comments` | `messaging` | `ads` | Always requested | |---|---|---|---|---|---|---| | facebook | `pages_manage_posts`, `pages_manage_metadata` | `read_insights`, `pages_read_user_content` | `pages_manage_engagement`, `pages_read_user_content`, `pages_manage_metadata` | `pages_messaging`, `pages_manage_metadata` | `ads_management`, `ads_read`, `leads_retrieval`, `pages_manage_ads`, `instagram_basic`, `business_management`, `pages_manage_metadata` | `pages_show_list`, `pages_read_engagement` | | instagram (Instagram Login) | `instagram_business_content_publish` | `instagram_business_manage_insights` | `instagram_business_manage_comments` | `instagram_business_manage_messages` | none | `instagram_business_basic` | | instagram (`loginMethod=facebook_login`) | `instagram_content_publish` | `instagram_manage_insights` | `instagram_manage_comments` | `instagram_manage_messages` | `ads_management`, `ads_read`, `leads_retrieval`, `pages_manage_ads` | `instagram_basic`, `pages_show_list`, `pages_read_engagement`, `business_management`, `pages_messaging`, `pages_manage_metadata` | | linkedin | `w_member_social`, `w_organization_social`, `r_organization_social`, `r_organization_followers` | `r_member_postAnalytics`, `r_member_profileAnalytics`, `rw_organization_admin`, `r_organization_social`, `r_organization_followers` | `w_member_social`, `w_member_social_feed`, `w_organization_social`, `w_organization_social_feed`, `r_organization_social`, `r_organization_social_feed` | none | `r_ads`, `rw_ads`, `r_ads_reporting`, `r_marketing_leadgen_automation`, `rw_conversions` | `openid`, `profile`, `email`, `r_basicprofile`, `rw_organization_admin` | | twitter | `tweet.write`, `media` | (in the always-requested set) | `tweet.write`, `like.write`, `tweet.moderate.write` | `dm.read`, `dm.write`, `media` | none | `tweet.read`, `users.read`, `offline.access` | | tiktok | `video.publish`, `video.upload` | `user.info.stats`, `user.insights`, `video.list`, `video.insights` | `comment.list`, `comment.list.manage`, `video.list` | `message.list.read`, `message.list.send`, `message.list.manage` | none | `user.info.basic`, `user.info.username`, `user.info.profile`, `user.account.type`, `video.list` | | youtube | `youtube.upload` | `yt-analytics.readonly` | `youtube.force-ssl` | none | none | `youtube` | | threads | `threads_content_publish`, `threads_manage_replies`, `threads_delete` | `threads_manage_insights` | `threads_content_publish`, `threads_read_replies`, `threads_manage_replies`, `threads_delete` | none | none | `threads_basic` | | reddit | `submit`, `read`, `mysubreddits`, `flair`, `history`, `edit` | `read`, `history` | `read`, `history`, `edit`, `vote` | `privatemessages` | none | `identity` | | pinterest | `boards:write`, `pins:read`, `pins:write` | `pins:read`, `user_accounts:read` | none | none | `ads:read`, `ads:write`, `boards:write`, `pins:read`, `pins:write` | `boards:read`, `user_accounts:read` | | googlebusiness | `business.manage` | `business.manage` | `business.manage` | none | none | `business.manage`, `userinfo.profile`, `userinfo.email` | | slack | `chat:write`, `chat:write.public`, `chat:write.customize`, `files:write`, `files:read` | none | none | `chat:write`, `chat:write.customize`, `files:write`, `files:read`, `channels:history`, `groups:history`, `im:history`, `mpim:history`, `im:read`, `im:write`, `mpim:read`, `users:read`, `reactions:read`, `reactions:write` | none | `channels:join`, `channels:read`, `groups:read`, `team:read` |  Google and Microsoft accounts use the mailbox areas instead (`scopes` is required there):  | Platform | `email` | `calendar` | `files` | `contacts` | Always requested | |---|---|---|---|---|---| | google | `gmail.modify` | `calendar` | `drive.file` (only files Zernio created or the user picked, see the Files tag) | `contacts.readonly` | `openid`, `userinfo.email`, `userinfo.profile` | | microsoft | `Mail.ReadWrite`, `Mail.Send` | `Calendars.ReadWrite` | `Files.ReadWrite` | `Contacts.Read` | `openid`, `profile`, `email`, `offline_access`, `User.Read` |  Areas accumulate: reconnecting with more areas widens the grant, and `GET /v1/accounts/{accountId}/health` reports the result.  On amazonads, `scopes` takes `ads` or `ads_read`: the consent is unchanged and `ads_read` makes the connection read-only in Zernio. Left out, a reconnect keeps the connection's access.  `ads_read` (facebook, linkedin, pinterest) connects ads read-only:  - It asks for the ads read scopes and the platform's always-requested scopes (table above): facebook `ads_read`, `pages_show_list` and `pages_read_engagement`; linkedin `r_ads` and `r_ads_reporting`; pinterest `ads:read` and `pins:read`. Nothing that can change ads or audiences, or read leads, is requested. LinkedIn also leaves out `rw_organization_admin`, so no Company Page picker opens. - Ad reads and insights work. Every ad write through a connection made with `ads_read` and without `ads` answers 403 `ads_connection_read_only`. - Reconnect with `ads` to give it write access. - To connect a Meta ad account read-only, use `GET /v1/connect/facebook/ads?scopes=ads_read`.  On tiktok, a connect without `posting` returns 409 `INVALID_RESOURCE_STATE` (`param: scopes`) when the profile already holds an account from Zernio's older TikTok app: that account can only be replaced by a grant that includes posting. 
  login_hint: 'login_hint_example', # String | google and microsoft only: pre-fills the account picker with this address so the user lands on the right mailbox.
  headless: true, # Boolean | When true, the user is redirected to your redirect_url with raw OAuth data (code, state) instead of Zernio's default account selection UI. Use this to build a custom connect experience.
  login_method: 'instagram_login', # String | Instagram only: which of the two Instagram connection methods to use. Ignored for every other platform.  - `instagram_login` (default when omitted): the Instagram Login dialog. The user authorizes their Instagram professional account directly, no Facebook Page required. Exception: if omitted and `reconnectAccountId` names an account connected with `facebook_login`, the reconnect keeps that method. - `facebook_login`: the Facebook Login dialog (\"Instagram API with Facebook Login\"). The user authorizes a Facebook Page with a linked Instagram professional account, and every API call for that account runs through the Page. Use it when the customer manages Instagram through a Page and expects the Facebook consent screen.  With `facebook_login` the user picks a Page, so the callback continues at the account-selection step, `/v1/connect/instagram/select-account`. The default `instagram_login` has no selection step and connects directly.  `facebook_login` supports `headless=true` like the other selection platforms. The callback redirects to your `redirect_url` with `profileId`, `tempToken`, `platform=instagram`, `step=select_account`, `userProfile` and `connect_token`.  `userProfile` is the Facebook user's profile, same shape and encoding as the Facebook `step=select_page` redirect. Pass `profileId`, `tempToken` and `connect_token` into the select-account endpoints to finish. 
  onboarding: 'api', # String | WhatsApp only. Ignored for every other platform. Controls which screen Meta's Embedded Signup popup shows.  If omitted, the connection defaults to coexistence (same as `business_app` below), preserving existing behavior for numbers already on the WhatsApp Business app.  `api`: standard Embedded Signup, showing Meta's WABA/number picker. Use this to connect a phone number already on Cloud API elsewhere.  `business_app`: coexistence, i.e. 'Connect existing WhatsApp Business app' (a number shared between Cloud API and the consumer WhatsApp Business app). 
  signup: 'hosted', # String | WhatsApp only. Rejected with 400 `INVALID_FIELD_VALUE` on any other platform.  `hosted`: `authUrl` points at a Zernio-hosted page on zernio.com instead of Meta's OAuth dialog, and the response carries `authUrl` only (no `state`). That page opens Meta's Embedded Signup popup itself, so it connects exactly the WhatsApp Business Account and number the user picked in the popup.  **When to use it**: your users' Facebook logins manage several WhatsApp accounts. On the default redirect flow Meta only returns an authorization code, so when that login can see more than one number the user lands on Zernio's number picker and has to choose again.  **Flow**: nothing to embed and no domain setup. Send the user to `authUrl`; they come back to `redirect_url` with the same params as the redirect flow.  - Success: `connected=whatsapp`, `profileId`, `accountId`, `username` (plus `connect_token` for API-key callers). - Failure: `error` and `platform=whatsapp`, with the same values and extras as the redirect flow (see below), plus two of its own.  Redirect-flow failures: `one_whatsapp_per_profile`, `whatsapp_number_already_connected`, `whatsapp_number_pinned_to_profile` and `whatsapp_coexistence_not_registered` with `is_user_fixable=true`; `payment_required` with `reason` and `dashboard_url`; `whatsapp_error` with `error_message` when Meta reported one.  Hosted-only failures:  - `connection_cancelled`: the popup was closed before finishing (`error_message` carries Meta's last reported step or error when there is one). - `session_expired`: the user took longer than the 60 minute window the hosted page is valid for. Restart the flow with a new call.  **Same as the redirect flow**: `onboarding` is carried through, and a pre-verified Zernio-provisioned number is attached.  When a previously disconnected account for this profile can simply be re-enabled, this endpoint re-enables it and returns the account directly instead of a URL. `headless` has no effect, because there is no selection step left to hand you.  **The page** shows the same guidance as the Zernio dashboard: a pre-verified Zernio-provisioned number is called out by name (\"choose it in Meta's list, no code will be asked\").  Coexistence and standard signups get their explainer video, and a step-by-step checklist stays visible while Meta's popup is open. Skin it with `brandName`, `primaryColor` and `language` below. 
  brand_name: 'brand_name_example', # String | Your product name, for the two branded pages. Trimmed; 1 to 60 characters.  - With `signup=hosted` (WhatsApp): replaces Zernio in the page title (\"Connect your WhatsApp number to <brandName>\"). - With `welcome=true`: fills the heading (\"<brandName> wants to connect to your <platform>\"). Without it the screen shows Zernio and the Zernio mark.  Both pages keep a Zernio mark: they are co-branded, not white-label. Rejected with 400 `INVALID_FIELD_VALUE` without `signup=hosted` or `welcome=true`. Sealed into the page link at issue time, so editing the URL cannot change it. 
  primary_color: 'primary_color_example', # String | Hex colour (`#RRGGBB`) for the primary button on the hosted WhatsApp signup page (`signup=hosted`) or the welcome screen (`welcome=true`). Validated server-side; anything else is a 400 `INVALID_FIELD_VALUE`. Rejected without one of the two.
  welcome: true, # Boolean | Any platform. When `true`, `authUrl` points to a Zernio-hosted welcome screen showing your brand next to the platform (\"<brandName> wants to connect to your <platform>\"). Its button reads Connecting for about a second, then sends the user to the platform's authorization screen with no click.  The rest of the flow is unchanged.  - `brandName`, `logoUrl`, `primaryColor` and `welcomeTheme` are optional and default to Zernio's own name, mark and look. - The link is valid for 30 minutes; after that the page asks the user to start again. - The brand also carries to the account and channel pickers Zernio shows after authorization. - With no `redirect_url`, the flow ends on a branded Zernio-hosted page saying whether the account connected, instead of the Zernio dashboard. - Cannot be combined with `headless=true` or `signup=hosted` (400 `INVALID_FIELD_VALUE`). - The platform's authorization screen still names the Zernio app.  Recommended. When left out, the screen is shown if the workspace saved it as on by default (`PUT /v1/connect/welcome-screen`), except with `headless=true` or `signup=hosted`. Pass `false` to skip it.  Branding you leave out of the call comes from those saved settings, and a `welcomeTheme` you send is merged key by key over the saved theme. 
  welcome_theme: 'welcome_theme_example', # String | Welcome screen only (`welcome=true`). A URL-encoded JSON object that restyles and rewords the screen. All keys are optional.  - **Copy**: `heading` (up to 120 characters); `trustLine`, `consentLine` and `statusLine` (up to 200 each, `statusLine` being the line above the button); `buttonLabel` (up to 30, the label of the link the button becomes if the redirect stalls). - **Closing page** (shown when there is no `redirect_url`): `successHeading` and `errorHeading` (up to 120), `successBody` and `errorBody` (up to 200). All copy may contain the placeholders `{brand}` and `{platform}`. - **Colors**: `primaryColor` (the button), `accentColor` (the header gradient, built as a scale of that colour, and the icons), `pageColor`, `cardColor` and `textColor`, all as `#RRGGBB`. - **Style**: `cornerRadius` as an integer from 0 to 24 (pixels); `font` as `sans`, `serif` or `mono`; `bannerStyle` as `waves` (default, halftone waves in `accentColor`), `solid` (a flat tint of `accentColor`) or `plain` (no banner fill); `halftone`, the former default, is still accepted and shows as `waves`. - **Icons**: `trustLineIcon` (default `shield`) and `consentLineIcon` (default `user`), each one of `shield`, `lock`, `link`, `check`, `user`, `sparkles` or `none`. - **Visibility**: `hide`, an array of any of `heading`, `trustLine`, `consentLine`, `statusLine`, `successBody` and `errorBody`, removes those lines from the screens. - **Links**: `termsUrl` and `privacyUrl` (https, up to 2048 characters) add small Terms and Privacy links at the bottom of every hosted screen.  A `primaryColor` here wins over the `primaryColor` parameter. Unknown keys, invalid JSON or an invalid value are a 400 `INVALID_FIELD_VALUE`. Rejected when the welcome screen is not shown.  Example: `{\"heading\":\"Link your {platform} to {brand}\",\"cardColor\":\"#FFF7ED\",\"cornerRadius\":12}`. 
  logo_url: 'logo_url_example', # String | Welcome screen only (`welcome=true`): https URL of your logo, shown in a square tile, so use a square image. Without it the tile shows the first letter of `brandName`, or the Zernio mark when there is no `brandName` either. Rejected with 400 `INVALID_FIELD_VALUE` when the welcome screen is not shown.
  language: 'en', # String | Hosted signup page only (`signup=hosted`, WhatsApp): language of the page and its follow-along guide. Explainer videos stay in English. Default `en`. Rejected without `signup=hosted`.
  handoff: true # Boolean | Let the user finish on their phone. When `true`, the response also carries `handoff`. Show `handoff.url` as a QR code in your app (any QR library); the user scans it and the welcome screen opens on the phone, already carrying this connect.  They log in to the platform there without signing in to anything else. The phone ends on a Zernio result screen telling them to go back to their computer.  - Learn the outcome by polling `GET /v1/connect/handoffs/{handoffId}` (every 2 to 5 seconds is fine) or from the `account.connected` webhook. - Shows the welcome screen with your branding parameters or saved settings. - Cannot be combined with `welcome=false`, `headless=true`, `signup`, `redirect=true` or `redirect_url` (400 `INVALID_FIELD_VALUE`). - `handoff.url` works for 30 minutes. - When the account is re-enabled straight away, the response carries `account` instead, as without `handoff`. 
}

begin
  # Get OAuth connect URL
  result = api_instance.get_connect_url(platform, profile_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_connect_url: #{e}"
end
```

#### Using the get_connect_url_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetConnectUrl200Response>, Integer, Hash)> get_connect_url_with_http_info(platform, profile_id, opts)

```ruby
begin
  # Get OAuth connect URL
  data, status_code, headers = api_instance.get_connect_url_with_http_info(platform, profile_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetConnectUrl200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_connect_url_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **platform** | **String** | Social media platform to connect. &#x60;snapchat&#x60; is a closed beta with no public release date: it returns 403 &#x60;PLATFORM_BETA_RESTRICTED&#x60; until the account is approved. |  |
| **profile_id** | **String** | Your Zernio profile ID (get from /v1/profiles). For WhatsApp, a Zernio-provisioned number can only be connected on the profile it was provisioned to; connecting from any other profile is rejected with a 409. |  |
| **reconnect_account_id** | **String** | Refresh this existing account: a Zernio account id of the same platform on this profile (otherwise 400).  The OAuth callback and the selection endpoints (select-page, select-organization, select-board, select-location, Instagram and Snapchat selection) refuse with &#x60;reconnect_account_mismatch&#x60; a login that would write to a different account of the platform on this profile instead of this one.  In headless mode the marker travels in the redirect_url we hand you, so pass that URL back unchanged to the selection endpoint. On X it counts toward the OAuth state limit described under redirect_url.  | [optional] |
| **oauth_app_id** | **String** | Connect through one of your own OAuth apps (see /v1/connect/oauth-apps), so the consent screen shows your app and the platform&#39;s limits are your app&#39;s. Without it the connect runs on Zernio&#39;s app, whatever apps the workspace has saved.  - Only platforms listed in &#x60;platforms&#x60; of GET /v1/connect/oauth-apps accept an app. Any other returns 400, and so do ads connects (&#x60;adsConnect&#x3D;true&#x60; in the redirect URL). - Connects that end on a destination picker also return 400, except Facebook Pages, Google Business locations, Pinterest boards and Snapchat public profiles (Instagram through Facebook Login, for example). - A LinkedIn connect through an app saves the member&#39;s own profile: organization pages, and mention lookups, stay on Zernio&#39;s app. - The connect requests the app&#39;s &#x60;scopeAreas&#x60;. &#x60;scopes&#x60; may narrow them but not add an area the app does not enable (400). - If the user does not grant every requested area, the account still connects and the redirect carries &#x60;missing_permissions&#x3D;&lt;areas&gt;&#x60; (the headless POST returns &#x60;missingPermissions&#x60;). - A Microsoft login that connected with &#x60;email&#x60; or &#x60;calendar&#x60; but has no Exchange Online mailbox still connects (files work), and the redirect carries &#x60;mailboxNotice&#x3D;mailbox_not_available&#x60;. Mail and calendar requests then answer 412 &#x60;mailbox_not_available&#x60;. - If the platform refuses a permission your app is not approved for, the redirect carries &#x60;error&#x3D;oauth_app_scope_not_allowed&#x60;.  The account remembers the app, and token refresh, publishing and inbox run on it. Reconnecting through another app, or without one, moves the account to that app.  | [optional] |
| **purpose** | **String** | Connect the account for notifications only. Slack and Telegram only: &#x60;GET /v1/connect/{platform}&#x60; returns 400 for any other platform, and other platforms&#39; own connect endpoints ignore it.  The account is free, receives Zernio notifications, and cannot publish. To publish with it, connect it again without &#x60;purpose&#x60;. Refused with 400 when the channel or chat is already connected for publishing: connect a separate one for notifications.  | [optional] |
| **expected_platform_user_id** | **String** | Only connect if the login lands on this platform account. Any other account ends the flow with &#x60;error&#x3D;account_mismatch&#x60; (a 409 &#x60;account_mismatch&#x60; on POST /v1/connect/instagram/select-account) and nothing is written.  Compared with every id the platform reports for the authorized account:  - Any platform: the &#x60;platformUserId&#x60; of a Zernio account on this platform. - Instagram: either the app-scoped id or the professional account id (&#x60;metadata.instagramScopedId&#x60;, the &#x60;17841...&#x60; id that Facebook Login accounts hold as platformUserId). - TikTok: open_ids are app-scoped, so an id from your own TikTok app never matches. Use expectedUsername there.  Honoured by the OAuth callback (every platform that connects without a selection step, Instagram Login included) and by the Instagram selection step. On the other selection endpoints you choose the destination yourself.  In headless mode the marker travels in the redirect_url we hand you, so pass that URL back unchanged. On X it counts toward the OAuth state limit described under redirect_url.  | [optional] |
| **expected_username** | **String** | Only connect if the authorized account&#39;s handle is this one (case-insensitive, a leading @ is ignored). Otherwise the flow ends with &#x60;error&#x3D;account_mismatch&#x60; and &#x60;error_message&#x60; naming the handle that was authorized, and nothing is written.  Same coverage and transport as expectedPlatformUserId; when both are sent, both must match. Use this on a first connection, where you hold the handle the user typed but no Zernio id yet.  | [optional] |
| **expected_phone_number** | **String** | WhatsApp with &#x60;signup&#x3D;hosted&#x60; only; ignored on other flows. The number (E.164) the user must connect. If they pick a different number in Meta&#39;s popup, the hosted page ends with a 409 &#x60;NUMBER_MISMATCH&#x60; naming the number they picked, and nothing is saved.  The full international number is compared, country code included. A number that differs only in its country code, or shares only its last digits, is a mismatch.  The only spellings treated as the same number are national re-spellings of one line, such as a Brazilian mobile with or without its ninth digit, or a Mexican mobile with or without the &#x60;1&#x60; after &#x60;+52&#x60;.  The pin is held server-side on the connect token, not in the hosted page URL, so removing it from the URL does not lift it.  It is also enforced on late completions: when the browser closes before the signup finishes, Zernio only connects the number in the background if it matches.  Use it to reconnect a known number safely. For a number bought from Zernio, the hosted page already expects that number and this value is ignored.  | [optional] |
| **force_reauth** | **Boolean** | Instagram Login only (the default loginMethod); ignored elsewhere. Makes Instagram show its login page and ask for the credentials of the account to connect, even when another Instagram account is logged in on the device or app. Also hides the Facebook login option on that page.  Use it when the person connecting manages several Instagram accounts on one phone: otherwise Instagram logs in, and converts to a professional account, whichever account is active, before any consent screen. Pair it with expectedUsername to also refuse a wrong account at the end.  | [optional][default to false] |
| **allow_no_location** | **Boolean** | Google Business only (&#x60;platform&#x3D;googlebusiness&#x60;); any other platform answers 400. Lets a Google account with no Business Profile location finish the connect instead of ending with &#x60;error&#x3D;no_google_locations&#x60;.  The selection step (&#x60;step&#x3D;select_location&#x60;, or the hosted page) then lists no locations. Call &#x60;POST /v1/connect/googlebusiness/select-location&#x60; without &#x60;locationId&#x60; or &#x60;locations&#x60; to connect the account with no location (&#x60;needsLocation: true&#x60;).  Without it, a sign-in that lists no location still ends with &#x60;no_google_locations&#x60;. The marker travels in the redirect_url we hand you, so pass that URL back unchanged in headless mode.  | [optional][default to false] |
| **redirect_url** | **String** | Your custom redirect URL after the connection completes. It MUST be an absolute http(s) URL or a custom app scheme for mobile deeplinks (e.g. myapp://callback). A relative path is rejected with 400 &#x60;INVALID_REDIRECT_URL&#x60;.  Redirects go straight to your &#x60;redirect_url&#x60; (both &#x60;http(s)&#x60; URLs and custom app schemes like &#x60;myapp://callback&#x60;) with the parameters below appended.  **X (twitter) length limit:** X caps the OAuth &#x60;state&#x60; at 500 characters and &#x60;redirect_url&#x60; travels directly inside it. Its URL-encoded form must be at most 258 characters for API callers, 310 for dashboard sessions.  In headless mode the appended &#x60;headless&#x3D;true&#x60; counts toward that limit. A longer URL is rejected with 400 &#x60;INVALID_REDIRECT_URL&#x60;, naming how much to trim.  **Success params** are appended with the URL API, so an existing query string is preserved:  - Standard mode: connected&#x3D;{platform}&amp;profileId&#x3D;X&amp;accountId&#x3D;Y&amp;username&#x3D;Z. - X on prepaid-balance billing at a $0 balance: &#x60;billingNotice&#x3D;x_balance_required&#x60; is added. The account is connected, but X posts wait or are refused (402 &#x60;insufficient_balance&#x60;) until the balance is funded. - The login landed on an account the profile already had connected, on a connect that named none (no &#x60;reconnectAccountId&#x60;, &#x60;expectedUsername&#x60; or &#x60;expectedPlatformUserId&#x60;): &#x60;accountNotice&#x3D;already_connected&#x60; is added. No new account was added: &#x60;accountId&#x60; is that account, with its connection refreshed. - Platforms sign in whoever is logged in on the device, so to connect a different account the user logs out of the platform first, or uses a private window. On Instagram Login, &#x60;forceReauth&#x3D;true&#x60; asks for the credentials of the account to connect instead. - Headless mode: OAuth data params for platforms requiring selection (e.g. LinkedIn orgs, Facebook pages). If no selection is needed, the account is created directly and the redirect includes accountId.  **Failure params:** the browser goes to the same redirect_url with &#x60;error&#x60; and &#x60;platform&#x60; appended (always present). &#x60;error_message&#x60;, &#x60;is_user_fixable&#x60;, &#x60;reason&#x60;, &#x60;dashboard_url&#x60;, &#x60;missing_scopes&#x60;, &#x60;error_reason&#x60; and the &#x60;platform_error*&#x60; params are conditional: treat them as optional.  An error Instagram shows on its own page never reaches redirect_url, for example when the user cancels the switch to a professional account. If no redirect arrives in time, offer a retry with a new connect URL.  Your own query params are kept on every redirect, but ours overwrite one of yours with the same name. On an error redirect we remove the internal &#x60;headless&#x60;, &#x60;adsConnect&#x60;, &#x60;adsScope&#x60;, &#x60;reconnectAccountId&#x60;, &#x60;expectedPlatformUserId&#x60; and &#x60;expectedUsername&#x60; markers added during the flow.  **Correlation** params appear on every redirect from an OAuth callback (success and failure) and on the &#x60;redirect_url&#x60; returned by the selection endpoints such as POST /v1/connect/facebook/select-page:  - &#x60;request_id&#x60;: the id we log that request under. Quote it when reporting a problem. - &#x60;stage&#x60;: where the flow ended. &#x60;authorize&#x60; &#x3D; the platform&#39;s consent dialog returned an error or denial instead of a code. &#x60;callback&#x60; &#x3D; we processed the returned code (success, a selection step, or a failure). - &#x60;stage&#x60; &#x3D; &#x60;select_page&#x60;: the destination-selection endpoint (page, account, organization, board, location, profile or phone number) completed it.  **Error details:**  - &#x60;oauth_denied&#x60;: carries &#x60;error_message&#x60; and, when the platform sent them, its own &#x60;platform_error&#x60; (e.g. &#x60;access_denied&#x60;), &#x60;platform_error_reason&#x60; (e.g. &#x60;user_denied&#x60;) and &#x60;platform_error_description&#x60; (truncated to 500 characters). &#x60;is_user_fixable&#x3D;true&#x60; when the platform reported that the user cancelled or declined. - &#x60;no_facebook_pages&#x60;: comes with &#x60;is_user_fixable&#x3D;true&#x60;, an &#x60;error_message&#x60; telling the user to click \&quot;Edit previous settings\&quot; in Meta&#39;s dialog and tick the Page (or create one), and &#x60;error_reason&#x60; when Meta&#39;s token debug answered (values below). - &#x60;code_already_redeemed&#x60;: an earlier request already processed this authorization code and its result could not be replayed (a repeat from the same client gets that result instead). Not a failure: check GET /v1/accounts or wait for the &#x60;account.connected&#x60; webhook. - &#x60;missing_google_permissions&#x60; (YouTube, Google Business and Google Ads): the user unchecked permissions on Google&#39;s consent screen. Always with &#x60;is_user_fixable&#x3D;true&#x60;. When Google reported granted scopes, &#x60;missing_scopes&#x60; lists the requested scopes not granted (comma-separated). Ask the user to connect again keeping every permission checked. - &#x60;no_youtube_channel&#x60;: Google authorized the account but it has no YouTube channel we can connect. Always with &#x60;is_user_fixable&#x3D;true&#x60; and an &#x60;error_message&#x60;. - &#x60;account_suspended&#x60;: the account owner is on a hold, so no account can be connected until it is lifted. Connecting again does not help. - &#x60;platform_account_limit&#x60;: a legacy plan limited to N profiles already has N accounts of this platform connected. - &#x60;oauth_app_unavailable&#x60;: the connect named one of your own OAuth apps (&#x60;oauthAppId&#x60;) that can no longer be used. Comes with &#x60;is_user_fixable&#x3D;true&#x60; and an &#x60;error_message&#x60;. - &#x60;oauth_app_scope_not_allowed&#x60;: the platform refused a requested scope for your own OAuth app (&#x60;invalid_scope&#x60;). Ask for fewer scopes or get the app approved for them.  Usual causes of &#x60;no_youtube_channel&#x60;: the user picked their personal Google identity instead of the Brand Account in Google&#39;s account chooser, they only have YouTube Studio access (not Brand Account owner or manager), or the account has no channel yet.  &#x60;error_reason&#x60; values for &#x60;no_facebook_pages&#x60;:  - &#x60;pages_permission_declined&#x60;: the user declined the pages_show_list permission. - &#x60;no_pages_granted&#x60;: the permission was granted with no Page ticked. Meta reports a user who manages no Page the same way, so this covers both. - &#x60;granted_pages_not_listed&#x60;: Pages were ticked but Meta listed none the user can manage, and a direct read of each ticked Page returned no access token.  **Headless &#x60;userProfile&#x60;:** on headless Facebook success (&#x60;step&#x3D;select_page&#x60;) and headless Instagram &#x60;facebook_login&#x60; success (&#x60;step&#x3D;select_account&#x60;), &#x60;userProfile&#x60; is JSON percent-encoded once before being set as a query param, so it is encoded twice on the wire.  After your framework decodes the query string once, run one more decodeURIComponent (or equivalent), then JSON.parse it. &#x60;tempToken&#x60; and &#x60;connect_token&#x60; are plain values.  **Error values.** This list is NOT exhaustive and new values may be added at any time: treat an unrecognized value as a generic failure rather than matching exhaustively. Existing values are not renamed or removed without notice.  - OAuth and callback: &#x60;oauth_denied&#x60;, &#x60;invalid_callback&#x60;, &#x60;invalid_state&#x60;, &#x60;unsupported_platform&#x60;, &#x60;connection_failed&#x60;, &#x60;internal_error&#x60;, &#x60;token_exchange_failed&#x60;, &#x60;byok_config_error&#x60;, &#x60;personal_account_not_supported&#x60;, &#x60;missing_google_permissions&#x60;, &#x60;missing_tiktok_permissions&#x60;, &#x60;platform_requires_destination&#x60;, &#x60;reconnect_account_mismatch&#x60;, &#x60;account_mismatch&#x60;, &#x60;instagram_login_method_mismatch&#x60;, &#x60;invalid_request&#x60;, &#x60;code_already_redeemed&#x60;, &#x60;oauth_app_unavailable&#x60;, &#x60;oauth_app_scope_not_allowed&#x60;. - Access and limits: &#x60;profile_not_found&#x60;, &#x60;invalid_profile_id&#x60;, &#x60;access_denied&#x60;, &#x60;account_suspended&#x60;, &#x60;account_limit_exceeded&#x60;, &#x60;platform_account_limit&#x60;, &#x60;profile_limit_exceeded&#x60;, &#x60;payment_required&#x60;. - Destination selection: &#x60;no_facebook_pages&#x60;, &#x60;facebook_pages_error&#x60;, &#x60;no_google_locations&#x60;, &#x60;google_locations_error&#x60;, &#x60;google_permission_denied&#x60;, &#x60;no_snapchat_public_profiles&#x60;, &#x60;snapchat_profiles_error&#x60;, &#x60;no_youtube_channel&#x60;, &#x60;discord_no_guild&#x60;, &#x60;slack_no_team&#x60;. - WhatsApp: &#x60;whatsapp_error&#x60;, &#x60;one_whatsapp_per_profile&#x60;, &#x60;whatsapp_number_already_connected&#x60;, &#x60;whatsapp_number_pinned_to_profile&#x60;, &#x60;whatsapp_coexistence_not_registered&#x60;, &#x60;connection_cancelled&#x60;. - Google Ads (platform&#x3D;googleads): &#x60;google_ads_auth_failed&#x60;, &#x60;google_ads_invalid_state&#x60;, &#x60;google_ads_access_denied&#x60;, &#x60;google_ads_config_error&#x60;, &#x60;google_ads_token_failed&#x60;, &#x60;google_ads_quota_exhausted&#x60;, &#x60;google_ads_no_ad_accounts&#x60;, &#x60;google_ads_callback_error&#x60;. - TikTok Ads (platform&#x3D;tiktokads): &#x60;tiktok_ads_auth_failed&#x60;, &#x60;tiktok_ads_invalid_state&#x60;, &#x60;tiktok_ads_access_denied&#x60;, &#x60;tiktok_ads_config_error&#x60;, &#x60;tiktok_ads_token_failed&#x60;, &#x60;tiktok_ads_account_not_found&#x60;, &#x60;tiktok_ads_callback_error&#x60;. - X Ads (platform&#x3D;xads): &#x60;x_ads_denied&#x60;, &#x60;x_ads_auth_failed&#x60;, &#x60;x_ads_config_error&#x60;, &#x60;x_ads_account_not_found&#x60;, &#x60;x_ads_state_error&#x60;, &#x60;x_ads_token_failed&#x60;, &#x60;x_ads_token_missing&#x60;, &#x60;x_ads_callback_error&#x60;. - Reddit Ads (platform&#x3D;redditads): &#x60;reddit_ads_auth_failed&#x60;, &#x60;reddit_ads_invalid_state&#x60;, &#x60;reddit_ads_access_denied&#x60;, &#x60;reddit_ads_scope_not_granted&#x60;, &#x60;reddit_ads_no_ad_accounts&#x60;, &#x60;reddit_ads_callback_error&#x60;. - Microsoft Ads (platform&#x3D;microsoftads): &#x60;microsoft_ads_auth_failed&#x60;, &#x60;microsoft_ads_invalid_state&#x60;, &#x60;microsoft_ads_access_denied&#x60;, &#x60;microsoft_ads_scope_not_granted&#x60;, &#x60;microsoft_ads_unknown_user&#x60;, &#x60;microsoft_ads_no_ad_accounts&#x60;, &#x60;microsoft_ads_callback_error&#x60;. - Snapchat Ads (platform&#x3D;snapchatads): &#x60;snapchat_ads_auth_failed&#x60;, &#x60;snapchat_ads_invalid_state&#x60;, &#x60;snapchat_ads_access_denied&#x60;, &#x60;snapchat_ads_no_ad_accounts&#x60;, &#x60;snapchat_ads_callback_error&#x60;. - Shopify (platform&#x3D;shopify): &#x60;shopify_auth_failed&#x60;, &#x60;shopify_config_error&#x60;, &#x60;shopify_invalid_state&#x60;, &#x60;shopify_invalid_hmac&#x60;, &#x60;shopify_invalid_shop&#x60;, &#x60;shopify_missing_scopes&#x60;, &#x60;shopify_callback_error&#x60;.  Notes:  1. On this endpoint every upstream OAuth error collapses into &#x60;oauth_denied&#x60;, with the provider&#39;s values in the &#x60;platform_error*&#x60; params. The dedicated ads flows differ: they use their own denial slugs, and &#x60;google_ads_auth_failed&#x60; and &#x60;tiktok_ads_auth_failed&#x60; may carry the provider&#39;s raw error string in &#x60;error_message&#x60;. 2. On the tiktok and twitter ads flows &#x60;platform&#x60; carries the ads platform id (&#x60;tiktokads&#x60;, &#x60;xads&#x60;), not the value in the request path. The googleads, redditads, microsoftads, snapchatads and shopify flows report &#x60;googleads&#x60;, &#x60;redditads&#x60;, &#x60;microsoftads&#x60;, &#x60;snapchatads&#x60; and &#x60;shopify&#x60;. 3. &#x60;missing_tiktok_permissions&#x60;: the TikTok authorization left out a permission the already-connected account needs, so nothing changed and it keeps working as before. User-fixable: connect again and accept every permission on TikTok&#39;s screen. 4. &#x60;instagram_login_method_mismatch&#x60;: an Instagram Login authorization landed on a profile whose Instagram account is connected through Facebook Login, so nothing changed. To refresh it, connect again with &#x60;loginMethod&#x3D;facebook_login&#x60;. To move it to Instagram Login, disconnect it first.  | [optional] |
| **scopes** | **String** | Comma-separated permission areas to request instead of the platform&#39;s full permission set.  **Values:** &#x60;read&#x60; (the read-only preset, below), or &#x60;posting&#x60;, &#x60;analytics&#x60;, &#x60;comments&#x60;, &#x60;messaging&#x60;, &#x60;comments_read&#x60;, &#x60;messaging_read&#x60;, &#x60;ads&#x60;, &#x60;ads_read&#x60;; on google and microsoft, &#x60;email&#x60;, &#x60;calendar&#x60;, &#x60;files&#x60;, &#x60;contacts&#x60;, &#x60;directory&#x60;; on microsoft only, &#x60;shared_mailboxes&#x60;. &#x60;directory&#x60; adds people search (Google: &#x60;directory.readonly&#x60; and &#x60;contacts.other.readonly&#x60;; Microsoft: &#x60;People.Read&#x60; and &#x60;User.ReadBasic.All&#x60;).  &#x60;shared_mailboxes&#x60; (Microsoft only) adds &#x60;Mail.ReadWrite.Shared&#x60; and &#x60;Mail.Send.Shared&#x60;, so the account can add shared mailboxes it has access to with &#x60;POST /v1/email/shared-mailboxes&#x60;. Pass it next to &#x60;email&#x60;. To add it to a connected account, reconnect with &#x60;scopes&#x3D;email,shared_mailboxes&#x60;.  **Default:** omit it (what the dashboard does) to request everything the platform supports. Google and microsoft REQUIRE it (400 &#x60;INVALID_FIELD_VALUE&#x60; when absent) because their consent screens are reviewed per area.  When present, the consent dialog asks only for the scopes behind those areas, plus the scopes every connection needs (identity, token refresh, listing the pages, organizations or channels the user picks from).  - Scopes never asked for are absent from the account&#39;s &#x60;permissions&#x60;. The account keeps the requested areas in &#x60;scopeAreas&#x60;. - The health endpoints judge the account against those areas: an area never asked for reads &#x60;not_requested&#x60; and does not make it unhealthy, so an &#x60;analytics&#x60;-only account reports &#x60;canPost: false&#x60; with &#x60;status: healthy&#x60;. - A &#x60;posting&#x60;-only account cannot read analytics or the inbox until reconnected with more areas. - First comments need &#x60;comments&#x60;: a &#x60;posting&#x60;-only account publishes the post and skips the first comment. - Scopes in none of the areas (X likes, bookmarks and follows, Pinterest ads-only extras) are requested only when the parameter is omitted.  **Supported on** facebook, instagram (both login methods), linkedin, twitter, tiktok, youtube, threads, reddit, pinterest, googlebusiness and slack (via &#x60;GET /v1/connect/slack&#x60;).  **Rejected** with 400 &#x60;INVALID_FIELD_VALUE&#x60; (&#x60;param: scopes&#x60;) on bluesky, telegram, discord, snapchat and whatsapp (their dialog cannot be reduced), and for an empty list or an unknown area. Bluesky, Discord and Snapchat still take &#x60;read&#x60;, &#x60;comments_read&#x60; and &#x60;messaging_read&#x60; (see Read-only accounts); Telegram and WhatsApp have no read-only option yet.  **Read-only accounts.** &#x60;scopes&#x3D;read&#x60; connects the account read-only. It expands to &#x60;analytics,comments_read,messaging_read&#x60;.  - &#x60;comments_read&#x60; and &#x60;messaging_read&#x60; can also be listed on their own, e.g. &#x60;scopes&#x3D;posting,comments_read&#x60;. - A read area asks the platform for the same scopes as its write area where the platform cannot separate read from write (Meta comments and inbox, X, TikTok, Reddit, YouTube). Zernio refuses the writes itself. - Platforms whose dialog cannot be reduced (e.g. discord) show the full consent and store the account read-only. - Analytics, comments and the inbox read as usual. - Publishing (&#x60;POST /v1/posts&#x60;, &#x60;PUT /v1/posts/{postId}&#x60;, retry), comment writes (reply, edit, delete, hide, like, pin, private reply) and messages (send, start a conversation) answer 403 &#x60;account_read_only&#x60; (&#x60;permission_error&#x60;). - &#x60;details.requiredScope&#x60; names the missing area: &#x60;posting&#x60;, &#x60;comments&#x60; or &#x60;messaging&#x60;. With &#x60;posting,comments_read&#x60;, only comment writes get this 403. - Posts already scheduled on the account fail with \&quot;This account was connected read-only. Reconnect it with Posting to publish, then reschedule the post.\&quot; - To give it write access, reconnect it (&#x60;reconnectAccountId&#x60;) without &#x60;scopes&#x60; for full access, or with the area it needs. - Rejected with 400 &#x60;INVALID_FIELD_VALUE&#x60; on google and microsoft: pass their mailbox areas instead. - Accounts connected without &#x60;scopes&#x60;, or with a list that has no read area (e.g. &#x60;scopes&#x3D;analytics&#x60;), keep every write.  What each area asks for, per platform (Google scopes shortened to their last path segment):  | Platform | &#x60;posting&#x60; | &#x60;analytics&#x60; | &#x60;comments&#x60; | &#x60;messaging&#x60; | &#x60;ads&#x60; | Always requested | |---|---|---|---|---|---|---| | facebook | &#x60;pages_manage_posts&#x60;, &#x60;pages_manage_metadata&#x60; | &#x60;read_insights&#x60;, &#x60;pages_read_user_content&#x60; | &#x60;pages_manage_engagement&#x60;, &#x60;pages_read_user_content&#x60;, &#x60;pages_manage_metadata&#x60; | &#x60;pages_messaging&#x60;, &#x60;pages_manage_metadata&#x60; | &#x60;ads_management&#x60;, &#x60;ads_read&#x60;, &#x60;leads_retrieval&#x60;, &#x60;pages_manage_ads&#x60;, &#x60;instagram_basic&#x60;, &#x60;business_management&#x60;, &#x60;pages_manage_metadata&#x60; | &#x60;pages_show_list&#x60;, &#x60;pages_read_engagement&#x60; | | instagram (Instagram Login) | &#x60;instagram_business_content_publish&#x60; | &#x60;instagram_business_manage_insights&#x60; | &#x60;instagram_business_manage_comments&#x60; | &#x60;instagram_business_manage_messages&#x60; | none | &#x60;instagram_business_basic&#x60; | | instagram (&#x60;loginMethod&#x3D;facebook_login&#x60;) | &#x60;instagram_content_publish&#x60; | &#x60;instagram_manage_insights&#x60; | &#x60;instagram_manage_comments&#x60; | &#x60;instagram_manage_messages&#x60; | &#x60;ads_management&#x60;, &#x60;ads_read&#x60;, &#x60;leads_retrieval&#x60;, &#x60;pages_manage_ads&#x60; | &#x60;instagram_basic&#x60;, &#x60;pages_show_list&#x60;, &#x60;pages_read_engagement&#x60;, &#x60;business_management&#x60;, &#x60;pages_messaging&#x60;, &#x60;pages_manage_metadata&#x60; | | linkedin | &#x60;w_member_social&#x60;, &#x60;w_organization_social&#x60;, &#x60;r_organization_social&#x60;, &#x60;r_organization_followers&#x60; | &#x60;r_member_postAnalytics&#x60;, &#x60;r_member_profileAnalytics&#x60;, &#x60;rw_organization_admin&#x60;, &#x60;r_organization_social&#x60;, &#x60;r_organization_followers&#x60; | &#x60;w_member_social&#x60;, &#x60;w_member_social_feed&#x60;, &#x60;w_organization_social&#x60;, &#x60;w_organization_social_feed&#x60;, &#x60;r_organization_social&#x60;, &#x60;r_organization_social_feed&#x60; | none | &#x60;r_ads&#x60;, &#x60;rw_ads&#x60;, &#x60;r_ads_reporting&#x60;, &#x60;r_marketing_leadgen_automation&#x60;, &#x60;rw_conversions&#x60; | &#x60;openid&#x60;, &#x60;profile&#x60;, &#x60;email&#x60;, &#x60;r_basicprofile&#x60;, &#x60;rw_organization_admin&#x60; | | twitter | &#x60;tweet.write&#x60;, &#x60;media&#x60; | (in the always-requested set) | &#x60;tweet.write&#x60;, &#x60;like.write&#x60;, &#x60;tweet.moderate.write&#x60; | &#x60;dm.read&#x60;, &#x60;dm.write&#x60;, &#x60;media&#x60; | none | &#x60;tweet.read&#x60;, &#x60;users.read&#x60;, &#x60;offline.access&#x60; | | tiktok | &#x60;video.publish&#x60;, &#x60;video.upload&#x60; | &#x60;user.info.stats&#x60;, &#x60;user.insights&#x60;, &#x60;video.list&#x60;, &#x60;video.insights&#x60; | &#x60;comment.list&#x60;, &#x60;comment.list.manage&#x60;, &#x60;video.list&#x60; | &#x60;message.list.read&#x60;, &#x60;message.list.send&#x60;, &#x60;message.list.manage&#x60; | none | &#x60;user.info.basic&#x60;, &#x60;user.info.username&#x60;, &#x60;user.info.profile&#x60;, &#x60;user.account.type&#x60;, &#x60;video.list&#x60; | | youtube | &#x60;youtube.upload&#x60; | &#x60;yt-analytics.readonly&#x60; | &#x60;youtube.force-ssl&#x60; | none | none | &#x60;youtube&#x60; | | threads | &#x60;threads_content_publish&#x60;, &#x60;threads_manage_replies&#x60;, &#x60;threads_delete&#x60; | &#x60;threads_manage_insights&#x60; | &#x60;threads_content_publish&#x60;, &#x60;threads_read_replies&#x60;, &#x60;threads_manage_replies&#x60;, &#x60;threads_delete&#x60; | none | none | &#x60;threads_basic&#x60; | | reddit | &#x60;submit&#x60;, &#x60;read&#x60;, &#x60;mysubreddits&#x60;, &#x60;flair&#x60;, &#x60;history&#x60;, &#x60;edit&#x60; | &#x60;read&#x60;, &#x60;history&#x60; | &#x60;read&#x60;, &#x60;history&#x60;, &#x60;edit&#x60;, &#x60;vote&#x60; | &#x60;privatemessages&#x60; | none | &#x60;identity&#x60; | | pinterest | &#x60;boards:write&#x60;, &#x60;pins:read&#x60;, &#x60;pins:write&#x60; | &#x60;pins:read&#x60;, &#x60;user_accounts:read&#x60; | none | none | &#x60;ads:read&#x60;, &#x60;ads:write&#x60;, &#x60;boards:write&#x60;, &#x60;pins:read&#x60;, &#x60;pins:write&#x60; | &#x60;boards:read&#x60;, &#x60;user_accounts:read&#x60; | | googlebusiness | &#x60;business.manage&#x60; | &#x60;business.manage&#x60; | &#x60;business.manage&#x60; | none | none | &#x60;business.manage&#x60;, &#x60;userinfo.profile&#x60;, &#x60;userinfo.email&#x60; | | slack | &#x60;chat:write&#x60;, &#x60;chat:write.public&#x60;, &#x60;chat:write.customize&#x60;, &#x60;files:write&#x60;, &#x60;files:read&#x60; | none | none | &#x60;chat:write&#x60;, &#x60;chat:write.customize&#x60;, &#x60;files:write&#x60;, &#x60;files:read&#x60;, &#x60;channels:history&#x60;, &#x60;groups:history&#x60;, &#x60;im:history&#x60;, &#x60;mpim:history&#x60;, &#x60;im:read&#x60;, &#x60;im:write&#x60;, &#x60;mpim:read&#x60;, &#x60;users:read&#x60;, &#x60;reactions:read&#x60;, &#x60;reactions:write&#x60; | none | &#x60;channels:join&#x60;, &#x60;channels:read&#x60;, &#x60;groups:read&#x60;, &#x60;team:read&#x60; |  Google and Microsoft accounts use the mailbox areas instead (&#x60;scopes&#x60; is required there):  | Platform | &#x60;email&#x60; | &#x60;calendar&#x60; | &#x60;files&#x60; | &#x60;contacts&#x60; | Always requested | |---|---|---|---|---|---| | google | &#x60;gmail.modify&#x60; | &#x60;calendar&#x60; | &#x60;drive.file&#x60; (only files Zernio created or the user picked, see the Files tag) | &#x60;contacts.readonly&#x60; | &#x60;openid&#x60;, &#x60;userinfo.email&#x60;, &#x60;userinfo.profile&#x60; | | microsoft | &#x60;Mail.ReadWrite&#x60;, &#x60;Mail.Send&#x60; | &#x60;Calendars.ReadWrite&#x60; | &#x60;Files.ReadWrite&#x60; | &#x60;Contacts.Read&#x60; | &#x60;openid&#x60;, &#x60;profile&#x60;, &#x60;email&#x60;, &#x60;offline_access&#x60;, &#x60;User.Read&#x60; |  Areas accumulate: reconnecting with more areas widens the grant, and &#x60;GET /v1/accounts/{accountId}/health&#x60; reports the result.  On amazonads, &#x60;scopes&#x60; takes &#x60;ads&#x60; or &#x60;ads_read&#x60;: the consent is unchanged and &#x60;ads_read&#x60; makes the connection read-only in Zernio. Left out, a reconnect keeps the connection&#39;s access.  &#x60;ads_read&#x60; (facebook, linkedin, pinterest) connects ads read-only:  - It asks for the ads read scopes and the platform&#39;s always-requested scopes (table above): facebook &#x60;ads_read&#x60;, &#x60;pages_show_list&#x60; and &#x60;pages_read_engagement&#x60;; linkedin &#x60;r_ads&#x60; and &#x60;r_ads_reporting&#x60;; pinterest &#x60;ads:read&#x60; and &#x60;pins:read&#x60;. Nothing that can change ads or audiences, or read leads, is requested. LinkedIn also leaves out &#x60;rw_organization_admin&#x60;, so no Company Page picker opens. - Ad reads and insights work. Every ad write through a connection made with &#x60;ads_read&#x60; and without &#x60;ads&#x60; answers 403 &#x60;ads_connection_read_only&#x60;. - Reconnect with &#x60;ads&#x60; to give it write access. - To connect a Meta ad account read-only, use &#x60;GET /v1/connect/facebook/ads?scopes&#x3D;ads_read&#x60;.  On tiktok, a connect without &#x60;posting&#x60; returns 409 &#x60;INVALID_RESOURCE_STATE&#x60; (&#x60;param: scopes&#x60;) when the profile already holds an account from Zernio&#39;s older TikTok app: that account can only be replaced by a grant that includes posting.  | [optional] |
| **login_hint** | **String** | google and microsoft only: pre-fills the account picker with this address so the user lands on the right mailbox. | [optional] |
| **headless** | **Boolean** | When true, the user is redirected to your redirect_url with raw OAuth data (code, state) instead of Zernio&#39;s default account selection UI. Use this to build a custom connect experience. | [optional][default to false] |
| **login_method** | **String** | Instagram only: which of the two Instagram connection methods to use. Ignored for every other platform.  - &#x60;instagram_login&#x60; (default when omitted): the Instagram Login dialog. The user authorizes their Instagram professional account directly, no Facebook Page required. Exception: if omitted and &#x60;reconnectAccountId&#x60; names an account connected with &#x60;facebook_login&#x60;, the reconnect keeps that method. - &#x60;facebook_login&#x60;: the Facebook Login dialog (\&quot;Instagram API with Facebook Login\&quot;). The user authorizes a Facebook Page with a linked Instagram professional account, and every API call for that account runs through the Page. Use it when the customer manages Instagram through a Page and expects the Facebook consent screen.  With &#x60;facebook_login&#x60; the user picks a Page, so the callback continues at the account-selection step, &#x60;/v1/connect/instagram/select-account&#x60;. The default &#x60;instagram_login&#x60; has no selection step and connects directly.  &#x60;facebook_login&#x60; supports &#x60;headless&#x3D;true&#x60; like the other selection platforms. The callback redirects to your &#x60;redirect_url&#x60; with &#x60;profileId&#x60;, &#x60;tempToken&#x60;, &#x60;platform&#x3D;instagram&#x60;, &#x60;step&#x3D;select_account&#x60;, &#x60;userProfile&#x60; and &#x60;connect_token&#x60;.  &#x60;userProfile&#x60; is the Facebook user&#39;s profile, same shape and encoding as the Facebook &#x60;step&#x3D;select_page&#x60; redirect. Pass &#x60;profileId&#x60;, &#x60;tempToken&#x60; and &#x60;connect_token&#x60; into the select-account endpoints to finish.  | [optional][default to &#39;instagram_login&#39;] |
| **onboarding** | **String** | WhatsApp only. Ignored for every other platform. Controls which screen Meta&#39;s Embedded Signup popup shows.  If omitted, the connection defaults to coexistence (same as &#x60;business_app&#x60; below), preserving existing behavior for numbers already on the WhatsApp Business app.  &#x60;api&#x60;: standard Embedded Signup, showing Meta&#39;s WABA/number picker. Use this to connect a phone number already on Cloud API elsewhere.  &#x60;business_app&#x60;: coexistence, i.e. &#39;Connect existing WhatsApp Business app&#39; (a number shared between Cloud API and the consumer WhatsApp Business app).  | [optional] |
| **signup** | **String** | WhatsApp only. Rejected with 400 &#x60;INVALID_FIELD_VALUE&#x60; on any other platform.  &#x60;hosted&#x60;: &#x60;authUrl&#x60; points at a Zernio-hosted page on zernio.com instead of Meta&#39;s OAuth dialog, and the response carries &#x60;authUrl&#x60; only (no &#x60;state&#x60;). That page opens Meta&#39;s Embedded Signup popup itself, so it connects exactly the WhatsApp Business Account and number the user picked in the popup.  **When to use it**: your users&#39; Facebook logins manage several WhatsApp accounts. On the default redirect flow Meta only returns an authorization code, so when that login can see more than one number the user lands on Zernio&#39;s number picker and has to choose again.  **Flow**: nothing to embed and no domain setup. Send the user to &#x60;authUrl&#x60;; they come back to &#x60;redirect_url&#x60; with the same params as the redirect flow.  - Success: &#x60;connected&#x3D;whatsapp&#x60;, &#x60;profileId&#x60;, &#x60;accountId&#x60;, &#x60;username&#x60; (plus &#x60;connect_token&#x60; for API-key callers). - Failure: &#x60;error&#x60; and &#x60;platform&#x3D;whatsapp&#x60;, with the same values and extras as the redirect flow (see below), plus two of its own.  Redirect-flow failures: &#x60;one_whatsapp_per_profile&#x60;, &#x60;whatsapp_number_already_connected&#x60;, &#x60;whatsapp_number_pinned_to_profile&#x60; and &#x60;whatsapp_coexistence_not_registered&#x60; with &#x60;is_user_fixable&#x3D;true&#x60;; &#x60;payment_required&#x60; with &#x60;reason&#x60; and &#x60;dashboard_url&#x60;; &#x60;whatsapp_error&#x60; with &#x60;error_message&#x60; when Meta reported one.  Hosted-only failures:  - &#x60;connection_cancelled&#x60;: the popup was closed before finishing (&#x60;error_message&#x60; carries Meta&#39;s last reported step or error when there is one). - &#x60;session_expired&#x60;: the user took longer than the 60 minute window the hosted page is valid for. Restart the flow with a new call.  **Same as the redirect flow**: &#x60;onboarding&#x60; is carried through, and a pre-verified Zernio-provisioned number is attached.  When a previously disconnected account for this profile can simply be re-enabled, this endpoint re-enables it and returns the account directly instead of a URL. &#x60;headless&#x60; has no effect, because there is no selection step left to hand you.  **The page** shows the same guidance as the Zernio dashboard: a pre-verified Zernio-provisioned number is called out by name (\&quot;choose it in Meta&#39;s list, no code will be asked\&quot;).  Coexistence and standard signups get their explainer video, and a step-by-step checklist stays visible while Meta&#39;s popup is open. Skin it with &#x60;brandName&#x60;, &#x60;primaryColor&#x60; and &#x60;language&#x60; below.  | [optional] |
| **brand_name** | **String** | Your product name, for the two branded pages. Trimmed; 1 to 60 characters.  - With &#x60;signup&#x3D;hosted&#x60; (WhatsApp): replaces Zernio in the page title (\&quot;Connect your WhatsApp number to &lt;brandName&gt;\&quot;). - With &#x60;welcome&#x3D;true&#x60;: fills the heading (\&quot;&lt;brandName&gt; wants to connect to your &lt;platform&gt;\&quot;). Without it the screen shows Zernio and the Zernio mark.  Both pages keep a Zernio mark: they are co-branded, not white-label. Rejected with 400 &#x60;INVALID_FIELD_VALUE&#x60; without &#x60;signup&#x3D;hosted&#x60; or &#x60;welcome&#x3D;true&#x60;. Sealed into the page link at issue time, so editing the URL cannot change it.  | [optional] |
| **primary_color** | **String** | Hex colour (&#x60;#RRGGBB&#x60;) for the primary button on the hosted WhatsApp signup page (&#x60;signup&#x3D;hosted&#x60;) or the welcome screen (&#x60;welcome&#x3D;true&#x60;). Validated server-side; anything else is a 400 &#x60;INVALID_FIELD_VALUE&#x60;. Rejected without one of the two. | [optional] |
| **welcome** | **Boolean** | Any platform. When &#x60;true&#x60;, &#x60;authUrl&#x60; points to a Zernio-hosted welcome screen showing your brand next to the platform (\&quot;&lt;brandName&gt; wants to connect to your &lt;platform&gt;\&quot;). Its button reads Connecting for about a second, then sends the user to the platform&#39;s authorization screen with no click.  The rest of the flow is unchanged.  - &#x60;brandName&#x60;, &#x60;logoUrl&#x60;, &#x60;primaryColor&#x60; and &#x60;welcomeTheme&#x60; are optional and default to Zernio&#39;s own name, mark and look. - The link is valid for 30 minutes; after that the page asks the user to start again. - The brand also carries to the account and channel pickers Zernio shows after authorization. - With no &#x60;redirect_url&#x60;, the flow ends on a branded Zernio-hosted page saying whether the account connected, instead of the Zernio dashboard. - Cannot be combined with &#x60;headless&#x3D;true&#x60; or &#x60;signup&#x3D;hosted&#x60; (400 &#x60;INVALID_FIELD_VALUE&#x60;). - The platform&#39;s authorization screen still names the Zernio app.  Recommended. When left out, the screen is shown if the workspace saved it as on by default (&#x60;PUT /v1/connect/welcome-screen&#x60;), except with &#x60;headless&#x3D;true&#x60; or &#x60;signup&#x3D;hosted&#x60;. Pass &#x60;false&#x60; to skip it.  Branding you leave out of the call comes from those saved settings, and a &#x60;welcomeTheme&#x60; you send is merged key by key over the saved theme.  | [optional] |
| **welcome_theme** | **String** | Welcome screen only (&#x60;welcome&#x3D;true&#x60;). A URL-encoded JSON object that restyles and rewords the screen. All keys are optional.  - **Copy**: &#x60;heading&#x60; (up to 120 characters); &#x60;trustLine&#x60;, &#x60;consentLine&#x60; and &#x60;statusLine&#x60; (up to 200 each, &#x60;statusLine&#x60; being the line above the button); &#x60;buttonLabel&#x60; (up to 30, the label of the link the button becomes if the redirect stalls). - **Closing page** (shown when there is no &#x60;redirect_url&#x60;): &#x60;successHeading&#x60; and &#x60;errorHeading&#x60; (up to 120), &#x60;successBody&#x60; and &#x60;errorBody&#x60; (up to 200). All copy may contain the placeholders &#x60;{brand}&#x60; and &#x60;{platform}&#x60;. - **Colors**: &#x60;primaryColor&#x60; (the button), &#x60;accentColor&#x60; (the header gradient, built as a scale of that colour, and the icons), &#x60;pageColor&#x60;, &#x60;cardColor&#x60; and &#x60;textColor&#x60;, all as &#x60;#RRGGBB&#x60;. - **Style**: &#x60;cornerRadius&#x60; as an integer from 0 to 24 (pixels); &#x60;font&#x60; as &#x60;sans&#x60;, &#x60;serif&#x60; or &#x60;mono&#x60;; &#x60;bannerStyle&#x60; as &#x60;waves&#x60; (default, halftone waves in &#x60;accentColor&#x60;), &#x60;solid&#x60; (a flat tint of &#x60;accentColor&#x60;) or &#x60;plain&#x60; (no banner fill); &#x60;halftone&#x60;, the former default, is still accepted and shows as &#x60;waves&#x60;. - **Icons**: &#x60;trustLineIcon&#x60; (default &#x60;shield&#x60;) and &#x60;consentLineIcon&#x60; (default &#x60;user&#x60;), each one of &#x60;shield&#x60;, &#x60;lock&#x60;, &#x60;link&#x60;, &#x60;check&#x60;, &#x60;user&#x60;, &#x60;sparkles&#x60; or &#x60;none&#x60;. - **Visibility**: &#x60;hide&#x60;, an array of any of &#x60;heading&#x60;, &#x60;trustLine&#x60;, &#x60;consentLine&#x60;, &#x60;statusLine&#x60;, &#x60;successBody&#x60; and &#x60;errorBody&#x60;, removes those lines from the screens. - **Links**: &#x60;termsUrl&#x60; and &#x60;privacyUrl&#x60; (https, up to 2048 characters) add small Terms and Privacy links at the bottom of every hosted screen.  A &#x60;primaryColor&#x60; here wins over the &#x60;primaryColor&#x60; parameter. Unknown keys, invalid JSON or an invalid value are a 400 &#x60;INVALID_FIELD_VALUE&#x60;. Rejected when the welcome screen is not shown.  Example: &#x60;{\&quot;heading\&quot;:\&quot;Link your {platform} to {brand}\&quot;,\&quot;cardColor\&quot;:\&quot;#FFF7ED\&quot;,\&quot;cornerRadius\&quot;:12}&#x60;.  | [optional] |
| **logo_url** | **String** | Welcome screen only (&#x60;welcome&#x3D;true&#x60;): https URL of your logo, shown in a square tile, so use a square image. Without it the tile shows the first letter of &#x60;brandName&#x60;, or the Zernio mark when there is no &#x60;brandName&#x60; either. Rejected with 400 &#x60;INVALID_FIELD_VALUE&#x60; when the welcome screen is not shown. | [optional] |
| **language** | **String** | Hosted signup page only (&#x60;signup&#x3D;hosted&#x60;, WhatsApp): language of the page and its follow-along guide. Explainer videos stay in English. Default &#x60;en&#x60;. Rejected without &#x60;signup&#x3D;hosted&#x60;. | [optional] |
| **handoff** | **Boolean** | Let the user finish on their phone. When &#x60;true&#x60;, the response also carries &#x60;handoff&#x60;. Show &#x60;handoff.url&#x60; as a QR code in your app (any QR library); the user scans it and the welcome screen opens on the phone, already carrying this connect.  They log in to the platform there without signing in to anything else. The phone ends on a Zernio result screen telling them to go back to their computer.  - Learn the outcome by polling &#x60;GET /v1/connect/handoffs/{handoffId}&#x60; (every 2 to 5 seconds is fine) or from the &#x60;account.connected&#x60; webhook. - Shows the welcome screen with your branding parameters or saved settings. - Cannot be combined with &#x60;welcome&#x3D;false&#x60;, &#x60;headless&#x3D;true&#x60;, &#x60;signup&#x60;, &#x60;redirect&#x3D;true&#x60; or &#x60;redirect_url&#x60; (400 &#x60;INVALID_FIELD_VALUE&#x60;). - &#x60;handoff.url&#x60; works for 30 minutes. - When the account is re-enabled straight away, the response carries &#x60;account&#x60; instead, as without &#x60;handoff&#x60;.  | [optional][default to false] |

### Return type

[**GetConnectUrl200Response**](GetConnectUrl200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_connect_welcome_screen

> <ConnectWelcomeScreen> get_connect_welcome_screen

Get the saved welcome screen

The workspace's saved welcome screen settings, shared by the whole team. With `showByDefault` on, every `GET /v1/connect/{platform}` made with your API key shows the welcome screen before the platform's authorization screen, without `welcome=true` or any branding parameter. Connects started from the Zernio dashboard always show it, with this branding when saved.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new

begin
  # Get the saved welcome screen
  result = api_instance.get_connect_welcome_screen
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_connect_welcome_screen: #{e}"
end
```

#### Using the get_connect_welcome_screen_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectWelcomeScreen>, Integer, Hash)> get_connect_welcome_screen_with_http_info

```ruby
begin
  # Get the saved welcome screen
  data, status_code, headers = api_instance.get_connect_welcome_screen_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectWelcomeScreen>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_connect_welcome_screen_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**ConnectWelcomeScreen**](ConnectWelcomeScreen.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_email_connect_url

> <GetEmailConnectUrl200Response> get_email_connect_url(profile_id, opts)

Get a hosted link to connect any mailbox

One link for any address. The page asks for the email first, sends Gmail, Google Workspace, Outlook.com and Microsoft 365 (found by domain or MX) to their OAuth connect, and every other mailbox to IMAP with the provider's app-password steps. Valid for one hour.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
profile_id = 'profile_id_example' # String | 
opts = {
  redirect_url: 'redirect_url_example', # String | Where the page sends the user afterwards, with status, accountId, platform and email (or status=error and error).
  email: 'email_example', # String | Prefills the address and skips the first screen.
  name: 'name_example', # String | Display name for sent mail; the page asks for it when absent.
  reconnect_account_id: 'reconnect_account_id_example' # String | An IMAP, Google or Microsoft account on this profile to reconnect; its accountId stays the same. IMAP asks only for the new password. Google and Microsoft open that provider's sign-in with the address as the hint and the held areas asked again. Other platforms answer 400, unknown ids 404.
}

begin
  # Get a hosted link to connect any mailbox
  result = api_instance.get_email_connect_url(profile_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_email_connect_url: #{e}"
end
```

#### Using the get_email_connect_url_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetEmailConnectUrl200Response>, Integer, Hash)> get_email_connect_url_with_http_info(profile_id, opts)

```ruby
begin
  # Get a hosted link to connect any mailbox
  data, status_code, headers = api_instance.get_email_connect_url_with_http_info(profile_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetEmailConnectUrl200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_email_connect_url_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** |  |  |
| **redirect_url** | **String** | Where the page sends the user afterwards, with status, accountId, platform and email (or status&#x3D;error and error). | [optional] |
| **email** | **String** | Prefills the address and skips the first screen. | [optional] |
| **name** | **String** | Display name for sent mail; the page asks for it when absent. | [optional] |
| **reconnect_account_id** | **String** | An IMAP, Google or Microsoft account on this profile to reconnect; its accountId stays the same. IMAP asks only for the new password. Google and Microsoft open that provider&#39;s sign-in with the address as the hint and the held areas asked again. Other platforms answer 400, unknown ids 404. | [optional] |

### Return type

[**GetEmailConnectUrl200Response**](GetEmailConnectUrl200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_facebook_pages

> <GetFacebookPages200Response> get_facebook_pages(account_id, opts)

List Facebook pages

Returns all Facebook Pages the connected account has access to, including the currently selected Page and the Instagram professional account linked to each Page.  Works on `facebook` accounts and on `metaads` accounts (classic and Facebook Login for Business connections).  - Business-login `metaads` connection: `selectedPageId` is the default Page ads run as, and every listed Page can be passed as `pageId` on POST /v1/ads/create. - Classic `metaads` connection: there is no default Page, so `selectedPageId` is null. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | 
opts = {
  refresh: true # Boolean | When true, bypasses the page cache and fetches fresh pages from Meta. Rate-limited server-side to 1 refresh per 60s. Pages no longer accessible to the connected account will be removed from the list on refresh. 
}

begin
  # List Facebook pages
  result = api_instance.get_facebook_pages(account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_facebook_pages: #{e}"
end
```

#### Using the get_facebook_pages_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetFacebookPages200Response>, Integer, Hash)> get_facebook_pages_with_http_info(account_id, opts)

```ruby
begin
  # List Facebook pages
  data, status_code, headers = api_instance.get_facebook_pages_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetFacebookPages200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_facebook_pages_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |
| **refresh** | **Boolean** | When true, bypasses the page cache and fetches fresh pages from Meta. Rate-limited server-side to 1 refresh per 60s. Pages no longer accessible to the connected account will be removed from the list on refresh.  | [optional] |

### Return type

[**GetFacebookPages200Response**](GetFacebookPages200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_gmb_locations

> <GetGmbLocations200Response> get_gmb_locations(account_id, opts)

List Google Business Profile locations

Returns Google Business Profile locations the connected account can access, plus the currently selected location.  The list is bounded (see hasMore). For accounts that own many locations:  - use the search or filter query params to find a specific one instead of loading them all; - or raise limit to enumerate an account with more than 100 locations. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | 
opts = {
  search: 'search_example', # String | Free-text search on the business name, applied server-side by Google. Use for accounts with many locations.
  filter: 'filter_example', # String | Raw Google Business Information API filter expression (advanced; takes precedence over search), e.g. storeCode=\"LH279411\".
  limit: 56 # Integer | Max locations to return (default 100, max 500). Raise it to enumerate an account with more than 100 locations; for accounts with thousands, use search/filter instead.
}

begin
  # List Google Business Profile locations
  result = api_instance.get_gmb_locations(account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_gmb_locations: #{e}"
end
```

#### Using the get_gmb_locations_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetGmbLocations200Response>, Integer, Hash)> get_gmb_locations_with_http_info(account_id, opts)

```ruby
begin
  # List Google Business Profile locations
  data, status_code, headers = api_instance.get_gmb_locations_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetGmbLocations200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_gmb_locations_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |
| **search** | **String** | Free-text search on the business name, applied server-side by Google. Use for accounts with many locations. | [optional] |
| **filter** | **String** | Raw Google Business Information API filter expression (advanced; takes precedence over search), e.g. storeCode&#x3D;\&quot;LH279411\&quot;. | [optional] |
| **limit** | **Integer** | Max locations to return (default 100, max 500). Raise it to enumerate an account with more than 100 locations; for accounts with thousands, use search/filter instead. | [optional][default to 100] |

### Return type

[**GetGmbLocations200Response**](GetGmbLocations200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_gohighlevel_connect_url

> <GetGohighlevelConnectUrl200Response> get_gohighlevel_connect_url(profile_id, opts)

Get LeadConnector OAuth connect URL

Initiates OAuth (authorization code, no PKCE) for the Zernio LeadConnector Marketplace app. Each LeadConnector sub-account (location) becomes one connected account with `platform: gohighlevel`. An agency that installs the app across its sub-accounts gets one connected account per installed sub-account.  ### Flow  1. Redirect the user to `authUrl` (LeadConnector's install screen). 2. After the install, LeadConnector returns the browser to Zernio's callback. 3. Zernio redirects to `redirect_url` (or the dashboard when omitted).  On success the redirect carries `connected=gohighlevel`, `profileId` and `accountId`. On failure it carries `error` (`gohighlevel_access_denied`, `gohighlevel_invalid_state` or `gohighlevel_connection_failed`), `platform=gohighlevel` and `error_message`.  Reconnecting the same sub-account on the same profile updates the stored connection in place and keeps its settings. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
profile_id = 'profile_id_example' # String | Your Zernio profile ID (get from /v1/profiles).
opts = {
  redirect_url: 'redirect_url_example', # String | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as `myapp://callback`; relative and unsafe URLs return 400.
  reconnect_account_id: 'reconnect_account_id_example' # String | The LeadConnector location connection being reconnected. In a workspace with no billing set up, the connect is allowed only when it returns to that same location.
}

begin
  # Get LeadConnector OAuth connect URL
  result = api_instance.get_gohighlevel_connect_url(profile_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_gohighlevel_connect_url: #{e}"
end
```

#### Using the get_gohighlevel_connect_url_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetGohighlevelConnectUrl200Response>, Integer, Hash)> get_gohighlevel_connect_url_with_http_info(profile_id, opts)

```ruby
begin
  # Get LeadConnector OAuth connect URL
  data, status_code, headers = api_instance.get_gohighlevel_connect_url_with_http_info(profile_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetGohighlevelConnectUrl200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_gohighlevel_connect_url_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Your Zernio profile ID (get from /v1/profiles). |  |
| **redirect_url** | **String** | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as &#x60;myapp://callback&#x60;; relative and unsafe URLs return 400. | [optional] |
| **reconnect_account_id** | **String** | The LeadConnector location connection being reconnected. In a workspace with no billing set up, the connect is allowed only when it returns to that same location. | [optional] |

### Return type

[**GetGohighlevelConnectUrl200Response**](GetGohighlevelConnectUrl200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_google_analytics_connect_url

> <GetGoogleAnalyticsConnectUrl200Response> get_google_analytics_connect_url(profile_id, opts)

Get Google Analytics OAuth connect URL

Starts OAuth for Google Analytics (GA4). Each connected GA4 property becomes its own account with platform `googleanalytics`; it reads reports and does not post.  Requested scope: `https://www.googleapis.com/auth/analytics.readonly`.  ### Flow  Redirect the user to `authUrl`.  - **One readable property:** Zernio connects it and redirects to `redirect_url` (or the dashboard) with `connected=googleanalytics`, `profileId`, `accountId` and `username` (the property name). - **Several properties:** the user first picks one on a Zernio-hosted page, which then redirects the same way.  ### Your own property picker  Add `headless=true` to `redirect_url`. Zernio then redirects there with `step=select_property`, `profileId`, `platform=googleanalytics` and a `pendingDataToken` for `GET /v1/connect/googleanalytics/properties` and `POST /v1/connect/googleanalytics/select-property`.  ### Errors  On failure the redirect carries `error`, `platform=googleanalytics` and `error_message`. Errors include:  - `googleanalytics_scope_missing`: the user unticked Analytics access. - `googleanalytics_no_properties` 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
profile_id = 'profile_id_example' # String | Your Zernio profile ID (get from /v1/profiles).
opts = {
  redirect_url: 'redirect_url_example', # String | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as `myapp://callback`; relative and unsafe URLs return 400.
  reconnect_account_id: 'reconnect_account_id_example', # String | Zernio account ID of the Google Analytics account being reconnected. Picking a different property then fails instead of adding a second account.
  welcome: true, # Boolean | When `true`, `authUrl` opens on the Zernio-hosted welcome screen with your brand, as on GET /v1/connect/{platform}, naming Google Analytics.  - With no `redirect_url`, the flow ends on the branded result page instead of the Zernio dashboard. - When left out, the screen shows if the workspace saved it as on by default (`PUT /v1/connect/welcome-screen`). Pass `false` to skip it. - Cannot be combined with `headless=true` in `redirect_url` (400 `INVALID_FIELD_VALUE`). 
  brand_name: 'brand_name_example', # String | Welcome screen only: your product name in its heading. Same rules as on GET /v1/connect/{platform}.
  logo_url: 'logo_url_example', # String | Welcome screen only: https URL of your square logo. Rejected with 400 `INVALID_FIELD_VALUE` when the welcome screen is not shown.
  primary_color: 'primary_color_example', # String | Welcome screen only: hex colour (`#RRGGBB`) of its button.
  welcome_theme: 'welcome_theme_example' # String | Welcome screen only: a URL-encoded JSON object restyling and rewording the welcome screen and the result page, with the keys documented on GET /v1/connect/{platform}. Rejected when the welcome screen is not shown.
}

begin
  # Get Google Analytics OAuth connect URL
  result = api_instance.get_google_analytics_connect_url(profile_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_google_analytics_connect_url: #{e}"
end
```

#### Using the get_google_analytics_connect_url_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetGoogleAnalyticsConnectUrl200Response>, Integer, Hash)> get_google_analytics_connect_url_with_http_info(profile_id, opts)

```ruby
begin
  # Get Google Analytics OAuth connect URL
  data, status_code, headers = api_instance.get_google_analytics_connect_url_with_http_info(profile_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetGoogleAnalyticsConnectUrl200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_google_analytics_connect_url_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Your Zernio profile ID (get from /v1/profiles). |  |
| **redirect_url** | **String** | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as &#x60;myapp://callback&#x60;; relative and unsafe URLs return 400. | [optional] |
| **reconnect_account_id** | **String** | Zernio account ID of the Google Analytics account being reconnected. Picking a different property then fails instead of adding a second account. | [optional] |
| **welcome** | **Boolean** | When &#x60;true&#x60;, &#x60;authUrl&#x60; opens on the Zernio-hosted welcome screen with your brand, as on GET /v1/connect/{platform}, naming Google Analytics.  - With no &#x60;redirect_url&#x60;, the flow ends on the branded result page instead of the Zernio dashboard. - When left out, the screen shows if the workspace saved it as on by default (&#x60;PUT /v1/connect/welcome-screen&#x60;). Pass &#x60;false&#x60; to skip it. - Cannot be combined with &#x60;headless&#x3D;true&#x60; in &#x60;redirect_url&#x60; (400 &#x60;INVALID_FIELD_VALUE&#x60;).  | [optional] |
| **brand_name** | **String** | Welcome screen only: your product name in its heading. Same rules as on GET /v1/connect/{platform}. | [optional] |
| **logo_url** | **String** | Welcome screen only: https URL of your square logo. Rejected with 400 &#x60;INVALID_FIELD_VALUE&#x60; when the welcome screen is not shown. | [optional] |
| **primary_color** | **String** | Welcome screen only: hex colour (&#x60;#RRGGBB&#x60;) of its button. | [optional] |
| **welcome_theme** | **String** | Welcome screen only: a URL-encoded JSON object restyling and rewording the welcome screen and the result page, with the keys documented on GET /v1/connect/{platform}. Rejected when the welcome screen is not shown. | [optional] |

### Return type

[**GetGoogleAnalyticsConnectUrl200Response**](GetGoogleAnalyticsConnectUrl200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_google_search_console_connect_url

> <GetGoogleAnalyticsConnectUrl200Response> get_google_search_console_connect_url(profile_id, opts)

Get Google Search Console OAuth connect URL

Starts OAuth for Google Search Console. Each connected site becomes its own account with platform `googlesearchconsole`; it reads Google Search data and does not post.  Requested scope: `https://www.googleapis.com/auth/webmasters.readonly`.  ### Flow  Redirect the user to `authUrl`.  - **One verified site:** Zernio connects it and redirects to `redirect_url` (or the dashboard) with `connected=googlesearchconsole`, `profileId`, `accountId` and `username` (the site, such as `acme.com`). - **Several sites:** the user first picks one on a Zernio-hosted page, which then redirects the same way.  ### Your own site picker  Add `headless=true` to `redirect_url`. Zernio then redirects there with `step=select_site`, `profileId`, `platform=googlesearchconsole` and a `pendingDataToken` for `GET /v1/connect/googlesearchconsole/sites` and `POST /v1/connect/googlesearchconsole/select-site`.  ### Errors  On failure the redirect carries `error`, `platform=googlesearchconsole` and `error_message`. Errors include:  - `googlesearchconsole_scope_missing`: the user unticked Search Console access. - `googlesearchconsole_no_sites`: the Google account has no verified Search Console site. - `googlesearchconsole_no_refresh_token`: Google returned no refresh token; connect again. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
profile_id = 'profile_id_example' # String | Your Zernio profile ID (get from /v1/profiles).
opts = {
  redirect_url: 'redirect_url_example', # String | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as `myapp://callback`; relative and unsafe URLs return 400.
  reconnect_account_id: 'reconnect_account_id_example', # String | Zernio account ID of the Google Search Console account being reconnected. Picking a different site then fails instead of adding a second account.
  welcome: true, # Boolean | When `true`, `authUrl` opens on the Zernio-hosted welcome screen with your brand, as on GET /v1/connect/{platform}, naming Google Search Console.  - With no `redirect_url`, the flow ends on the branded result page instead of the Zernio dashboard. - When left out, the screen shows if the workspace saved it as on by default (`PUT /v1/connect/welcome-screen`). Pass `false` to skip it. - Cannot be combined with `headless=true` in `redirect_url` (400 `INVALID_FIELD_VALUE`). 
  brand_name: 'brand_name_example', # String | Welcome screen only: your product name in its heading. Same rules as on GET /v1/connect/{platform}.
  logo_url: 'logo_url_example', # String | Welcome screen only: https URL of your square logo. Rejected with 400 `INVALID_FIELD_VALUE` when the welcome screen is not shown.
  primary_color: 'primary_color_example', # String | Welcome screen only: hex colour (`#RRGGBB`) of its button.
  welcome_theme: 'welcome_theme_example' # String | Welcome screen only: a URL-encoded JSON object restyling and rewording the welcome screen and the result page, with the keys documented on GET /v1/connect/{platform}. Rejected when the welcome screen is not shown.
}

begin
  # Get Google Search Console OAuth connect URL
  result = api_instance.get_google_search_console_connect_url(profile_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_google_search_console_connect_url: #{e}"
end
```

#### Using the get_google_search_console_connect_url_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetGoogleAnalyticsConnectUrl200Response>, Integer, Hash)> get_google_search_console_connect_url_with_http_info(profile_id, opts)

```ruby
begin
  # Get Google Search Console OAuth connect URL
  data, status_code, headers = api_instance.get_google_search_console_connect_url_with_http_info(profile_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetGoogleAnalyticsConnectUrl200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_google_search_console_connect_url_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Your Zernio profile ID (get from /v1/profiles). |  |
| **redirect_url** | **String** | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as &#x60;myapp://callback&#x60;; relative and unsafe URLs return 400. | [optional] |
| **reconnect_account_id** | **String** | Zernio account ID of the Google Search Console account being reconnected. Picking a different site then fails instead of adding a second account. | [optional] |
| **welcome** | **Boolean** | When &#x60;true&#x60;, &#x60;authUrl&#x60; opens on the Zernio-hosted welcome screen with your brand, as on GET /v1/connect/{platform}, naming Google Search Console.  - With no &#x60;redirect_url&#x60;, the flow ends on the branded result page instead of the Zernio dashboard. - When left out, the screen shows if the workspace saved it as on by default (&#x60;PUT /v1/connect/welcome-screen&#x60;). Pass &#x60;false&#x60; to skip it. - Cannot be combined with &#x60;headless&#x3D;true&#x60; in &#x60;redirect_url&#x60; (400 &#x60;INVALID_FIELD_VALUE&#x60;).  | [optional] |
| **brand_name** | **String** | Welcome screen only: your product name in its heading. Same rules as on GET /v1/connect/{platform}. | [optional] |
| **logo_url** | **String** | Welcome screen only: https URL of your square logo. Rejected with 400 &#x60;INVALID_FIELD_VALUE&#x60; when the welcome screen is not shown. | [optional] |
| **primary_color** | **String** | Welcome screen only: hex colour (&#x60;#RRGGBB&#x60;) of its button. | [optional] |
| **welcome_theme** | **String** | Welcome screen only: a URL-encoded JSON object restyling and rewording the welcome screen and the result page, with the keys documented on GET /v1/connect/{platform}. Rejected when the welcome screen is not shown. | [optional] |

### Return type

[**GetGoogleAnalyticsConnectUrl200Response**](GetGoogleAnalyticsConnectUrl200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_hub_spot_connect_url

> <GetHubSpotConnectUrl200Response> get_hub_spot_connect_url(profile_id, opts)

Get HubSpot OAuth connect URL

Initiates OAuth for a HubSpot portal. HubSpot is a connect-only CRM platform: the connected account does not post, read analytics or run ads.  One HubSpot portal can be connected per profile. Connecting a different portal to a profile that already has one redirects with `error=hubspot_profile_has_portal`.  ### Flow  1. Redirect the user to `authUrl`. 2. After authorization, HubSpot returns the browser to Zernio's internal callback. 3. Zernio redirects to `redirect_url` (or the dashboard when omitted).  On success the redirect carries `connected=hubspot`, `profileId`, `accountId` and `username` (the portal domain). On failure it carries `error`, `platform=hubspot` and `error_message`.  Reconnecting the same portal and profile updates the stored connection in place and keeps its settings.  Requested scopes: `oauth`, `crm.objects.contacts.read`, `crm.objects.contacts.write`. Optional: `crm.objects.deals.read` (deals in ad results), `automation` (the Send WhatsApp template workflow action), `crm.objects.deals.write` and `crm.objects.owners.read` (the CRM API). A portal connected before an optional scope existed reconnects to grant it. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
profile_id = 'profile_id_example' # String | Your Zernio profile ID (get from /v1/profiles).
opts = {
  redirect_url: 'redirect_url_example', # String | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as `myapp://callback`; relative and unsafe URLs return 400.
  reconnect_account_id: 'reconnect_account_id_example' # String | The HubSpot portal connection being reconnected. In a workspace with no billing set up, the connect is allowed only when it returns to that same portal.
}

begin
  # Get HubSpot OAuth connect URL
  result = api_instance.get_hub_spot_connect_url(profile_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_hub_spot_connect_url: #{e}"
end
```

#### Using the get_hub_spot_connect_url_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetHubSpotConnectUrl200Response>, Integer, Hash)> get_hub_spot_connect_url_with_http_info(profile_id, opts)

```ruby
begin
  # Get HubSpot OAuth connect URL
  data, status_code, headers = api_instance.get_hub_spot_connect_url_with_http_info(profile_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetHubSpotConnectUrl200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_hub_spot_connect_url_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Your Zernio profile ID (get from /v1/profiles). |  |
| **redirect_url** | **String** | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as &#x60;myapp://callback&#x60;; relative and unsafe URLs return 400. | [optional] |
| **reconnect_account_id** | **String** | The HubSpot portal connection being reconnected. In a workspace with no billing set up, the connect is allowed only when it returns to that same portal. | [optional] |

### Return type

[**GetHubSpotConnectUrl200Response**](GetHubSpotConnectUrl200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_linked_in_organizations

> <GetLinkedInOrganizations200Response> get_linked_in_organizations(account_id)

List LinkedIn orgs

Returns LinkedIn organizations (company pages) the connected account has admin access to.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | 

begin
  # List LinkedIn orgs
  result = api_instance.get_linked_in_organizations(account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_linked_in_organizations: #{e}"
end
```

#### Using the get_linked_in_organizations_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetLinkedInOrganizations200Response>, Integer, Hash)> get_linked_in_organizations_with_http_info(account_id)

```ruby
begin
  # List LinkedIn orgs
  data, status_code, headers = api_instance.get_linked_in_organizations_with_http_info(account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetLinkedInOrganizations200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_linked_in_organizations_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |

### Return type

[**GetLinkedInOrganizations200Response**](GetLinkedInOrganizations200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_o_auth_app

> <CreateOAuthApp201Response> get_o_auth_app(app_id)

Get an OAuth app

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
app_id = 'app_id_example' # String | 

begin
  # Get an OAuth app
  result = api_instance.get_o_auth_app(app_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_o_auth_app: #{e}"
end
```

#### Using the get_o_auth_app_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateOAuthApp201Response>, Integer, Hash)> get_o_auth_app_with_http_info(app_id)

```ruby
begin
  # Get an OAuth app
  data, status_code, headers = api_instance.get_o_auth_app_with_http_info(app_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateOAuthApp201Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_o_auth_app_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **app_id** | **String** |  |  |

### Return type

[**CreateOAuthApp201Response**](CreateOAuthApp201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_org_connection

> <CreateGoogleOrgConnection201Response> get_org_connection(org_connection_id)

Get an organization connection

One organization connection with its status and setup instructions.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
org_connection_id = 'org_connection_id_example' # String | 

begin
  # Get an organization connection
  result = api_instance.get_org_connection(org_connection_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_org_connection: #{e}"
end
```

#### Using the get_org_connection_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateGoogleOrgConnection201Response>, Integer, Hash)> get_org_connection_with_http_info(org_connection_id)

```ruby
begin
  # Get an organization connection
  data, status_code, headers = api_instance.get_org_connection_with_http_info(org_connection_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateGoogleOrgConnection201Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_org_connection_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **org_connection_id** | **String** |  |  |

### Return type

[**CreateGoogleOrgConnection201Response**](CreateGoogleOrgConnection201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_page_webhook_subscription

> <GetPageWebhookSubscription200Response> get_page_webhook_subscription(account_id)

Read an account's webhook subscription

Returns the webhook fields Zernio's app is subscribed to on the connected Page, read live from Meta. Use it to confirm `leadgen` is present: a Page missing it keeps delivering every other event while lead ads stop arriving, with nothing to indicate it.  For an Instagram account connected through Instagram Login it returns the subscription record (`subscriptionId`) and the webhook fields Meta did not subscribe (`missingFields`). An Instagram account connected through Facebook Login returns 409: its webhooks ride the Facebook Page subscription. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | 

begin
  # Read an account's webhook subscription
  result = api_instance.get_page_webhook_subscription(account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_page_webhook_subscription: #{e}"
end
```

#### Using the get_page_webhook_subscription_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetPageWebhookSubscription200Response>, Integer, Hash)> get_page_webhook_subscription_with_http_info(account_id)

```ruby
begin
  # Read an account's webhook subscription
  data, status_code, headers = api_instance.get_page_webhook_subscription_with_http_info(account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetPageWebhookSubscription200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_page_webhook_subscription_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |

### Return type

[**GetPageWebhookSubscription200Response**](GetPageWebhookSubscription200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_pending_o_auth_data

> <GetPendingOAuthData200Response> get_pending_o_auth_data(token)

Get pending OAuth data

Fetch pending OAuth data for headless mode using the pendingDataToken from the redirect URL. No authentication required.  ### Scope  This endpoint is used where the selection list is too large to fit in URL params:  - LinkedIn organizations - Google Business Profile locations - Slack channels - Snapchat profiles - Pinterest boards  The redirect carries a `pendingDataToken` instead of the full payload. The response includes the corresponding selection array (e.g. `boards` for Pinterest).  For LinkedIn, add `pendingDataOnly=true` to your `redirect_url` to keep `tempToken`, `userProfile` and `organizations` out of the redirect: it then carries only `pendingDataToken`, and this endpoint returns `tempToken`, `refreshToken`, `userProfile` and `organizations` for POST /v1/connect/linkedin/select-organization. Other platforms ignore it.  WhatsApp, Facebook and other platforms pass selection state directly via URL query params on the redirect (`profileId`, `tempToken`, `step`), and no pending record is created. So this endpoint will return 404 for those flows. Use the platform-specific selection endpoint instead (e.g. `/v1/connect/whatsapp/select-phone-number`).  ### Token lifetime  Reading the token does not consume it, so this fetch is repeatable until the token expires 1 hour after issuance.  Completing the platform selection deletes the pending record, so the token stops working from then on. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
token = 'token_example' # String | The pending data token from the OAuth redirect URL (pendingDataToken parameter)

begin
  # Get pending OAuth data
  result = api_instance.get_pending_o_auth_data(token)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_pending_o_auth_data: #{e}"
end
```

#### Using the get_pending_o_auth_data_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetPendingOAuthData200Response>, Integer, Hash)> get_pending_o_auth_data_with_http_info(token)

```ruby
begin
  # Get pending OAuth data
  data, status_code, headers = api_instance.get_pending_o_auth_data_with_http_info(token)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetPendingOAuthData200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_pending_o_auth_data_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **token** | **String** | The pending data token from the OAuth redirect URL (pendingDataToken parameter) |  |

### Return type

[**GetPendingOAuthData200Response**](GetPendingOAuthData200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_pinterest_boards

> <GetPinterestBoards200Response> get_pinterest_boards(account_id)

List Pinterest boards

Returns the boards available for a connected Pinterest account. Use this to get a board ID when creating a Pinterest post.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | 

begin
  # List Pinterest boards
  result = api_instance.get_pinterest_boards(account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_pinterest_boards: #{e}"
end
```

#### Using the get_pinterest_boards_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetPinterestBoards200Response>, Integer, Hash)> get_pinterest_boards_with_http_info(account_id)

```ruby
begin
  # List Pinterest boards
  data, status_code, headers = api_instance.get_pinterest_boards_with_http_info(account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetPinterestBoards200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_pinterest_boards_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |

### Return type

[**GetPinterestBoards200Response**](GetPinterestBoards200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_reddit_flairs

> <GetRedditFlairs200Response> get_reddit_flairs(account_id, subreddit)

List subreddit flairs

Temporarily unavailable: Reddit has blocked third-party apps from its API, so this endpoint returns 503 `PLATFORM_DISABLED` until Reddit restores access. Reddit Ads is not affected.  Returns available post flairs for a subreddit. Some subreddits require a flair when posting. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | 
subreddit = 'subreddit_example' # String | Subreddit name (without \"r/\" prefix) to fetch flairs for

begin
  # List subreddit flairs
  result = api_instance.get_reddit_flairs(account_id, subreddit)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_reddit_flairs: #{e}"
end
```

#### Using the get_reddit_flairs_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetRedditFlairs200Response>, Integer, Hash)> get_reddit_flairs_with_http_info(account_id, subreddit)

```ruby
begin
  # List subreddit flairs
  data, status_code, headers = api_instance.get_reddit_flairs_with_http_info(account_id, subreddit)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetRedditFlairs200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_reddit_flairs_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |
| **subreddit** | **String** | Subreddit name (without \&quot;r/\&quot; prefix) to fetch flairs for |  |

### Return type

[**GetRedditFlairs200Response**](GetRedditFlairs200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_reddit_subreddits

> <GetRedditSubreddits200Response> get_reddit_subreddits(account_id)

List Reddit subreddits

Temporarily unavailable: Reddit has blocked third-party apps from its API, so this endpoint returns 503 `PLATFORM_DISABLED` until Reddit restores access. Reddit Ads is not affected.  Returns the subreddits the connected Reddit account can post to. Use this to get a subreddit name when creating a Reddit post. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | 

begin
  # List Reddit subreddits
  result = api_instance.get_reddit_subreddits(account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_reddit_subreddits: #{e}"
end
```

#### Using the get_reddit_subreddits_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetRedditSubreddits200Response>, Integer, Hash)> get_reddit_subreddits_with_http_info(account_id)

```ruby
begin
  # List Reddit subreddits
  data, status_code, headers = api_instance.get_reddit_subreddits_with_http_info(account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetRedditSubreddits200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_reddit_subreddits_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |

### Return type

[**GetRedditSubreddits200Response**](GetRedditSubreddits200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_salesforce_connect_url

> <GetSalesforceConnectUrl200Response> get_salesforce_connect_url(profile_id, opts)

Get Salesforce OAuth connect URL

Initiates OAuth (authorization code with PKCE) for a Salesforce org. Salesforce is a connect-only CRM platform: inbox contacts are matched to Contacts and Leads, and each day of conversation is logged as a Task.  The org must have the Zernio Salesforce package installed first: it carries the app Salesforce authorizes. Production orgs install it from `https://login.salesforce.com/packaging/installPackage.apexp?p0=04tfj000000llzZAAQ`, sandboxes from the same path on `test.salesforce.com`. Without it the redirect carries `error=salesforce_package_not_installed`.  One Salesforce org can be connected per profile. Connecting a different org to a profile that already has one redirects with `error=salesforce_profile_has_org`.  ### Flow  1. Redirect the user to `authUrl`. 2. After authorization, Salesforce returns the browser to Zernio's internal callback. 3. Zernio redirects to `redirect_url` (or the dashboard when omitted).  On success the redirect carries `connected=salesforce`, `profileId`, `accountId` and `username`. On failure it carries `error`, `platform=salesforce` and `error_message`.  Reconnecting the same org and profile updates the stored connection in place and keeps its settings.  Requested scopes: `api`, `refresh_token`, `id`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
profile_id = 'profile_id_example' # String | Your Zernio profile ID (get from /v1/profiles).
opts = {
  environment: 'production', # String | Sign in at login.salesforce.com (`production`, also Developer Edition orgs) or test.salesforce.com (`sandbox`).
  redirect_url: 'redirect_url_example', # String | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as `myapp://callback`; relative and unsafe URLs return 400.
  reconnect_account_id: 'reconnect_account_id_example' # String | The Salesforce org connection being reconnected. In a workspace with no billing set up, the connect is allowed only when it returns to that same org.
}

begin
  # Get Salesforce OAuth connect URL
  result = api_instance.get_salesforce_connect_url(profile_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_salesforce_connect_url: #{e}"
end
```

#### Using the get_salesforce_connect_url_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetSalesforceConnectUrl200Response>, Integer, Hash)> get_salesforce_connect_url_with_http_info(profile_id, opts)

```ruby
begin
  # Get Salesforce OAuth connect URL
  data, status_code, headers = api_instance.get_salesforce_connect_url_with_http_info(profile_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetSalesforceConnectUrl200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_salesforce_connect_url_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Your Zernio profile ID (get from /v1/profiles). |  |
| **environment** | **String** | Sign in at login.salesforce.com (&#x60;production&#x60;, also Developer Edition orgs) or test.salesforce.com (&#x60;sandbox&#x60;). | [optional][default to &#39;production&#39;] |
| **redirect_url** | **String** | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as &#x60;myapp://callback&#x60;; relative and unsafe URLs return 400. | [optional] |
| **reconnect_account_id** | **String** | The Salesforce org connection being reconnected. In a workspace with no billing set up, the connect is allowed only when it returns to that same org. | [optional] |

### Return type

[**GetSalesforceConnectUrl200Response**](GetSalesforceConnectUrl200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_shopify_connect_url

> <GetShopifyConnectUrl200Response> get_shopify_connect_url(profile_id, shop, opts)

Get Shopify OAuth connect URL

Initiate the Shopify OAuth flow for a store. Returns an `authUrl` to redirect the merchant to.  Shopify is a connect-only platform: the connected account does not publish social posts. It powers the Blogs API (`/v1/accounts/{accountId}/blogs`) and the Products API (`/v1/accounts/{accountId}/products`).  ### Flow  1. Redirect the merchant to `authUrl`. 2. After they approve the install, Shopify redirects their browser to Zernio's callback, and the account is created on the profile (platform `shopify`). 3. The browser is redirected to `redirect_url` with `connected`, `profileId`, `accountId` and `username` (the store's myshopify.com domain) added, or to the Zernio dashboard when omitted.  The account is the store the merchant approved, which can differ from `shop`, so bind on `accountId`.  ### Scopes  Every install requests `read_content`, `write_content`, `read_products`, `write_products`, `write_pixels` and `read_customer_events`. The last two are only used by tracking pixels: connecting a store installs none, and an installed pixel receives storefront and checkout events. Reading customers and orders through the API needs separate optional scopes that the merchant approves later.  Connecting the same profile to a store again refreshes the stored token in place. This is how a store connected under an older grant picks up the product scopes (added 16 September 2026) or the pixel scopes (added 28 September 2026). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
profile_id = 'profile_id_example' # String | Your Zernio profile ID (get from /v1/profiles).
shop = 'shop_example' # String | The myshopify.com store domain to connect, e.g. `your-store.myshopify.com` (the bare `your-store` prefix is accepted too).
opts = {
  redirect_url: 'redirect_url_example' # String | Your custom redirect URL after connection completes. MUST be an absolute http(s) URL or a custom app scheme for mobile deeplinks (e.g. myapp://callback); a relative path is rejected with 400 INVALID_REDIRECT_URL. On failure an `error` query param is appended.
}

begin
  # Get Shopify OAuth connect URL
  result = api_instance.get_shopify_connect_url(profile_id, shop, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_shopify_connect_url: #{e}"
end
```

#### Using the get_shopify_connect_url_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetShopifyConnectUrl200Response>, Integer, Hash)> get_shopify_connect_url_with_http_info(profile_id, shop, opts)

```ruby
begin
  # Get Shopify OAuth connect URL
  data, status_code, headers = api_instance.get_shopify_connect_url_with_http_info(profile_id, shop, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetShopifyConnectUrl200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_shopify_connect_url_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Your Zernio profile ID (get from /v1/profiles). |  |
| **shop** | **String** | The myshopify.com store domain to connect, e.g. &#x60;your-store.myshopify.com&#x60; (the bare &#x60;your-store&#x60; prefix is accepted too). |  |
| **redirect_url** | **String** | Your custom redirect URL after connection completes. MUST be an absolute http(s) URL or a custom app scheme for mobile deeplinks (e.g. myapp://callback); a relative path is rejected with 400 INVALID_REDIRECT_URL. On failure an &#x60;error&#x60; query param is appended. | [optional] |

### Return type

[**GetShopifyConnectUrl200Response**](GetShopifyConnectUrl200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_stripe_connect_url

> <GetStripeConnectUrl200Response> get_stripe_connect_url(profile_id, opts)

Get Stripe connect URL

Initiates Stripe Connect OAuth for the customer's own Stripe account. Zernio only reads its payments. Stripe is a connect-only sales source: each paid charge becomes a `Purchase` event in `GET /v1/events` (source `stripe`), and refunds lower or retract it.  One Stripe account can be connected per profile. Connecting a different account to a profile that already has one redirects with `error=stripe_profile_has_account`.  ### Flow  1. Redirect the user to `authUrl`. 2. After authorization, Stripe returns the browser to Zernio's internal callback. 3. Zernio redirects to `redirect_url` (or the dashboard when omitted).  On success the redirect carries `connected=stripe`, `profileId`, `accountId` and `username` (the Stripe account name). On failure it carries `error`, `platform=stripe` and `error_message`.  To match a payment to the ad campaign behind it, set `zrn`, `gclid`, `fbclid` or `utm_*` keys (and optionally `landing_url`) in the metadata of the Checkout Session, PaymentIntent or subscription. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
profile_id = 'profile_id_example' # String | Your Zernio profile ID (get from /v1/profiles).
opts = {
  redirect_url: 'redirect_url_example', # String | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as `myapp://callback`; relative and unsafe URLs return 400.
  reconnect_account_id: 'reconnect_account_id_example' # String | The Stripe connection being reconnected. The callback refuses to write to any other account.
}

begin
  # Get Stripe connect URL
  result = api_instance.get_stripe_connect_url(profile_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_stripe_connect_url: #{e}"
end
```

#### Using the get_stripe_connect_url_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetStripeConnectUrl200Response>, Integer, Hash)> get_stripe_connect_url_with_http_info(profile_id, opts)

```ruby
begin
  # Get Stripe connect URL
  data, status_code, headers = api_instance.get_stripe_connect_url_with_http_info(profile_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetStripeConnectUrl200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_stripe_connect_url_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Your Zernio profile ID (get from /v1/profiles). |  |
| **redirect_url** | **String** | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as &#x60;myapp://callback&#x60;; relative and unsafe URLs return 400. | [optional] |
| **reconnect_account_id** | **String** | The Stripe connection being reconnected. The callback refuses to write to any other account. | [optional] |

### Return type

[**GetStripeConnectUrl200Response**](GetStripeConnectUrl200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_subreddit_rules

> <GetSubredditRules200Response> get_subreddit_rules(account_id, subreddit)

Get subreddit rules

Temporarily unavailable: Reddit has blocked third-party apps from its API, so this endpoint returns 503 `PLATFORM_DISABLED` until Reddit restores access. Reddit Ads is not affected.  Returns a subreddit's posting rules plus Reddit's site-wide rules, so you can check them before submitting and avoid a removal.  Use this alongside `GET /v1/tools/validate/subreddit`, which only confirms that a subreddit exists and reports its basic posting settings. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | The ID of the Reddit account
subreddit = 'webdev' # String | Subreddit name (without the \"r/\" prefix)

begin
  # Get subreddit rules
  result = api_instance.get_subreddit_rules(account_id, subreddit)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_subreddit_rules: #{e}"
end
```

#### Using the get_subreddit_rules_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetSubredditRules200Response>, Integer, Hash)> get_subreddit_rules_with_http_info(account_id, subreddit)

```ruby
begin
  # Get subreddit rules
  data, status_code, headers = api_instance.get_subreddit_rules_with_http_info(account_id, subreddit)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetSubredditRules200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_subreddit_rules_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | The ID of the Reddit account |  |
| **subreddit** | **String** | Subreddit name (without the \&quot;r/\&quot; prefix) |  |

### Return type

[**GetSubredditRules200Response**](GetSubredditRules200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_telegram_connect_status

> <GetTelegramConnectStatus200Response> get_telegram_connect_status(profile_id, opts)

Generate Telegram code

Generate an access code (valid 15 minutes) for connecting a Telegram channel or group. Add the bot as admin, then send the code + @yourchannel to the bot. Poll PATCH /v1/connect/telegram to check status.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
profile_id = 'profile_id_example' # String | The profile ID to connect the Telegram account to
opts = {
  purpose: 'notifications' # String | Connect the account for notifications only. Slack and Telegram only: `GET /v1/connect/{platform}` returns 400 for any other platform, and other platforms' own connect endpoints ignore it.  The account is free, receives Zernio notifications, and cannot publish. To publish with it, connect it again without `purpose`. If the chat is already connected for publishing, the bot refuses the code in the private chat and the code stays pending. 
}

begin
  # Generate Telegram code
  result = api_instance.get_telegram_connect_status(profile_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_telegram_connect_status: #{e}"
end
```

#### Using the get_telegram_connect_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetTelegramConnectStatus200Response>, Integer, Hash)> get_telegram_connect_status_with_http_info(profile_id, opts)

```ruby
begin
  # Generate Telegram code
  data, status_code, headers = api_instance.get_telegram_connect_status_with_http_info(profile_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetTelegramConnectStatus200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_telegram_connect_status_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | The profile ID to connect the Telegram account to |  |
| **purpose** | **String** | Connect the account for notifications only. Slack and Telegram only: &#x60;GET /v1/connect/{platform}&#x60; returns 400 for any other platform, and other platforms&#39; own connect endpoints ignore it.  The account is free, receives Zernio notifications, and cannot publish. To publish with it, connect it again without &#x60;purpose&#x60;. If the chat is already connected for publishing, the bot refuses the code in the private chat and the code stays pending.  | [optional] |

### Return type

[**GetTelegramConnectStatus200Response**](GetTelegramConnectStatus200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_webflow_connect_url

> <GetWebflowConnectUrl200Response> get_webflow_connect_url(profile_id, opts)

Get Webflow OAuth URL

Returns Webflow's consent URL for the Zernio Webflow app.  ### Flow  1. The user picks exactly one site on Webflow's consent screen. 2. Webflow returns the browser to Zernio's internal callback, which connects that site. 3. Zernio redirects to `redirect_url` (or the dashboard when omitted).  Picking several sites connects none and redirects with `error=webflow_pick_one_site`.  ### Notes  - Connecting a site already connected with a site token upgrades the same account. - Only an OAuth connection can install tracking tags on the site (`installTrackingTagOnStore`); blogs work with either. - The token does not expire. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
profile_id = 'profile_id_example' # String | Your Zernio profile ID (get from /v1/profiles).
opts = {
  redirect_url: 'redirect_url_example', # String | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as `myapp://callback`; relative and unsafe URLs return 400.
  reconnect_account_id: 'reconnect_account_id_example' # String | The Webflow site connection being reconnected. In a workspace with no billing set up, the connect is allowed only when it returns to that same site.
}

begin
  # Get Webflow OAuth URL
  result = api_instance.get_webflow_connect_url(profile_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_webflow_connect_url: #{e}"
end
```

#### Using the get_webflow_connect_url_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWebflowConnectUrl200Response>, Integer, Hash)> get_webflow_connect_url_with_http_info(profile_id, opts)

```ruby
begin
  # Get Webflow OAuth URL
  data, status_code, headers = api_instance.get_webflow_connect_url_with_http_info(profile_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWebflowConnectUrl200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_webflow_connect_url_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Your Zernio profile ID (get from /v1/profiles). |  |
| **redirect_url** | **String** | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as &#x60;myapp://callback&#x60;; relative and unsafe URLs return 400. | [optional] |
| **reconnect_account_id** | **String** | The Webflow site connection being reconnected. In a workspace with no billing set up, the connect is allowed only when it returns to that same site. | [optional] |

### Return type

[**GetWebflowConnectUrl200Response**](GetWebflowConnectUrl200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_wechat_connect_url

> <GetWechatConnectUrl200Response> get_wechat_connect_url(profile_id, opts)

Get WeChat QR authorization URL

Connects a WeChat Official Account by QR code authorization through Zernio's WeChat Open Platform third-party platform. The account admin scans a QR code with WeChat and confirms; no AppSecret, IP whitelist or server configuration is needed, and messages reach Zernio as soon as the account is connected.  ### Flow  1. Redirect the user to `authUrl`. It is a Zernio page that sends the browser on to WeChat's authorization page (a QR code on desktop, a confirmation screen inside WeChat). Open it as a top-level navigation, not in an iframe. It stays valid for 30 minutes. 2. The admin scans the QR code with WeChat, picks the Official Account and confirms the permissions. 3. WeChat returns the browser to Zernio, which redirects to `redirect_url` (or the dashboard when omitted).  On success the redirect carries `connected=wechat`, `profileId`, `accountId` and `username`. On failure it carries `error` (`wechat_access_denied`, `wechat_invalid_state` or `wechat_connection_failed`), `platform=wechat` and `error_message`.  Reconnecting the same Official Account on the same profile updates the stored connection in place. An account connected with POST /v1/connect/wechat/credentials switches to the authorization when reconnected this way.  While this flow is rolling out it answers 403 `platform_not_available_yet` for most callers; use POST /v1/connect/wechat/credentials then. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
profile_id = 'profile_id_example' # String | Your Zernio profile ID (get from /v1/profiles).
opts = {
  redirect_url: 'redirect_url_example', # String | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as `myapp://callback`; relative and unsafe URLs return 400.
  reconnect_account_id: 'reconnect_account_id_example' # String | The WeChat account being reconnected. In a workspace with no billing set up, the connect is allowed only when it returns to that same Official Account.
}

begin
  # Get WeChat QR authorization URL
  result = api_instance.get_wechat_connect_url(profile_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_wechat_connect_url: #{e}"
end
```

#### Using the get_wechat_connect_url_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWechatConnectUrl200Response>, Integer, Hash)> get_wechat_connect_url_with_http_info(profile_id, opts)

```ruby
begin
  # Get WeChat QR authorization URL
  data, status_code, headers = api_instance.get_wechat_connect_url_with_http_info(profile_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWechatConnectUrl200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_wechat_connect_url_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Your Zernio profile ID (get from /v1/profiles). |  |
| **redirect_url** | **String** | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as &#x60;myapp://callback&#x60;; relative and unsafe URLs return 400. | [optional] |
| **reconnect_account_id** | **String** | The WeChat account being reconnected. In a workspace with no billing set up, the connect is allowed only when it returns to that same Official Account. | [optional] |

### Return type

[**GetWechatConnectUrl200Response**](GetWechatConnectUrl200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_wechat_ip_whitelist

> <GetWechatIpWhitelist200Response> get_wechat_ip_whitelist

Get WeChat IP whitelist

The IPs Zernio calls WeChat from. Add all of them to the Official Account's API IP whitelist before calling POST /v1/connect/wechat/credentials.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new

begin
  # Get WeChat IP whitelist
  result = api_instance.get_wechat_ip_whitelist
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_wechat_ip_whitelist: #{e}"
end
```

#### Using the get_wechat_ip_whitelist_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWechatIpWhitelist200Response>, Integer, Hash)> get_wechat_ip_whitelist_with_http_info

```ruby
begin
  # Get WeChat IP whitelist
  data, status_code, headers = api_instance.get_wechat_ip_whitelist_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWechatIpWhitelist200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_wechat_ip_whitelist_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**GetWechatIpWhitelist200Response**](GetWechatIpWhitelist200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_whats_app_sdk_config

> <GetWhatsAppSdkConfig200Response> get_whats_app_sdk_config(opts)

Get Embedded Signup SDK config

Returns the Meta app id and Embedded Signup configuration id the Zernio-hosted signup page uses to open Meta's popup.  Integrators do not need this endpoint: start the hosted flow with `GET /v1/connect/whatsapp?signup=hosted` and send the user to the returned `authUrl`.  Authenticates with an API key or with the connect token the hosted flow issues (`X-Connect-Token` header). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
opts = {
  x_connect_token: 'x_connect_token_example' # String | Connect token issued by the hosted signup flow, accepted instead of an API key.
}

begin
  # Get Embedded Signup SDK config
  result = api_instance.get_whats_app_sdk_config(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_whats_app_sdk_config: #{e}"
end
```

#### Using the get_whats_app_sdk_config_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsAppSdkConfig200Response>, Integer, Hash)> get_whats_app_sdk_config_with_http_info(opts)

```ruby
begin
  # Get Embedded Signup SDK config
  data, status_code, headers = api_instance.get_whats_app_sdk_config_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsAppSdkConfig200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_whats_app_sdk_config_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **x_connect_token** | **String** | Connect token issued by the hosted signup flow, accepted instead of an API key. | [optional] |

### Return type

[**GetWhatsAppSdkConfig200Response**](GetWhatsAppSdkConfig200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_wix_connect_url

> <GetWixConnectUrl200Response> get_wix_connect_url(profile_id, opts)

Get Wix site install URL

Returns the Wix installer link for the Zernio app.  ### Flow  1. The user picks one of their Wix sites there and approves the app. 2. Wix returns the browser to Zernio's internal callback, which connects that site. 3. The callback redirects to `redirect_url` (or the dashboard when omitted).  ### What the account supports  Wix is a connect-only blog platform. The connected account powers the Blogs API (`/v1/accounts/{accountId}/blogs`) and does not support social posts, inbox, analytics or ads. The site needs the Wix Blog app.  Access tokens renew by themselves. Removing the Zernio app from the site in Wix disconnects the account. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
profile_id = 'profile_id_example' # String | Your Zernio profile ID (get from /v1/profiles).
opts = {
  redirect_url: 'redirect_url_example', # String | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as `myapp://callback`; relative and unsafe URLs return 400.
  reconnect_account_id: 'reconnect_account_id_example' # String | The Wix site connection being reconnected. In a workspace with no billing set up, the connect is allowed only when it returns to that same site.
}

begin
  # Get Wix site install URL
  result = api_instance.get_wix_connect_url(profile_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_wix_connect_url: #{e}"
end
```

#### Using the get_wix_connect_url_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWixConnectUrl200Response>, Integer, Hash)> get_wix_connect_url_with_http_info(profile_id, opts)

```ruby
begin
  # Get Wix site install URL
  data, status_code, headers = api_instance.get_wix_connect_url_with_http_info(profile_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWixConnectUrl200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_wix_connect_url_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Your Zernio profile ID (get from /v1/profiles). |  |
| **redirect_url** | **String** | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as &#x60;myapp://callback&#x60;; relative and unsafe URLs return 400. | [optional] |
| **reconnect_account_id** | **String** | The Wix site connection being reconnected. In a workspace with no billing set up, the connect is allowed only when it returns to that same site. | [optional] |

### Return type

[**GetWixConnectUrl200Response**](GetWixConnectUrl200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_word_press_auth_url

> <GetWordPressAuthUrl200Response> get_word_press_auth_url(profile_id, opts)

Get WordPress.com OAuth connect URL

Initiates OAuth for a WordPress.com site or a Jetpack-connected site.  WordPress is a connect-only blog platform: the connected account powers the Blogs API (`/v1/accounts/{accountId}/blogs`). It does not support social posts, inbox, analytics, ads, or Shopify product operations.  ### Flow  1. Redirect the user to `authUrl`. 2. After authorization, WordPress returns the browser to Zernio's internal callback. 3. Zernio redirects to `redirect_url` (or the dashboard when omitted).  Reconnecting the same site and profile updates the stored connection in place.  ### Scopes  The consent request omits `scope` to use WordPress.com's default single-site grant. Granular scopes cannot access the `/wp/v2` article API.  Zernio checks that API before saving the connection and does not request explicit `global` authorization across all sites. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
profile_id = 'profile_id_example' # String | Your Zernio profile ID (get from /v1/profiles).
opts = {
  redirect_url: 'redirect_url_example', # String | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as `myapp://callback`; relative and unsafe URLs return 400.
  reconnect_account_id: 'reconnect_account_id_example' # String | The WordPress site connection being reconnected. In a workspace with no billing set up, the connect is allowed only when it returns to that same site.
}

begin
  # Get WordPress.com OAuth connect URL
  result = api_instance.get_word_press_auth_url(profile_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_word_press_auth_url: #{e}"
end
```

#### Using the get_word_press_auth_url_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWordPressAuthUrl200Response>, Integer, Hash)> get_word_press_auth_url_with_http_info(profile_id, opts)

```ruby
begin
  # Get WordPress.com OAuth connect URL
  data, status_code, headers = api_instance.get_word_press_auth_url_with_http_info(profile_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWordPressAuthUrl200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_word_press_auth_url_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Your Zernio profile ID (get from /v1/profiles). |  |
| **redirect_url** | **String** | Custom redirect after connection. Must be an absolute http(s) URL or custom app scheme such as &#x60;myapp://callback&#x60;; relative and unsafe URLs return 400. | [optional] |
| **reconnect_account_id** | **String** | The WordPress site connection being reconnected. In a workspace with no billing set up, the connect is allowed only when it returns to that same site. | [optional] |

### Return type

[**GetWordPressAuthUrl200Response**](GetWordPressAuthUrl200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_youtube_captions

> <GetYoutubeCaptions200Response> get_youtube_captions(account_id, video_id, opts)

Get a YouTube video transcript

Returns the caption track YouTube already holds for one of the connected channel's own videos, as plain text plus timed cues. Use it instead of downloading and transcribing the video yourself.  Auto-generated (ASR) tracks are included: YouTube serves them to the channel owner, which is what the connected account is. Uploaded tracks win over auto-generated ones when both exist for a language.  ### Caching  We store the transcript on first read and serve it from there for 30 days, so you do not need to cache it yourself. A cached read costs no YouTube quota and does not call YouTube at all.  The first read after 30 days downloads it from YouTube again, and answers an error when YouTube refuses.  - `source` tells you which happened: `youtube` when this read downloaded it, `cache` when it came from the stored copy. - Pass `refresh=true` only when the captions actually changed on YouTube, since that re-downloads.  ### Notes  - Only videos owned by this connected channel. Anything else returns 404. - `contentDetails.caption` in YouTube's own API reads `false` on videos that DO have a serving auto-generated track, so it is not a usable availability signal. Call this endpoint and handle the 404. - YouTube generates auto-captions only for videos with recognisable speech, and can take a few hours after upload to publish them. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | The connected YouTube account.
video_id = 'video_id_example' # String | The YouTube video id (the `platformPostId` on a synced external post).
opts = {
  language: 'language_example', # String | BCP-47 language tag as YouTube labels the track. `en` also matches an `en-GB` track. Omit to take the best available track.
  format: 'json', # String | `json` returns timed `cues`; `srt` returns the raw SubRip body instead. `text` is present either way.
  refresh: true # Boolean | Re-download from YouTube instead of serving the stored copy. Spends 200 quota units.
}

begin
  # Get a YouTube video transcript
  result = api_instance.get_youtube_captions(account_id, video_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_youtube_captions: #{e}"
end
```

#### Using the get_youtube_captions_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetYoutubeCaptions200Response>, Integer, Hash)> get_youtube_captions_with_http_info(account_id, video_id, opts)

```ruby
begin
  # Get a YouTube video transcript
  data, status_code, headers = api_instance.get_youtube_captions_with_http_info(account_id, video_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetYoutubeCaptions200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_youtube_captions_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | The connected YouTube account. |  |
| **video_id** | **String** | The YouTube video id (the &#x60;platformPostId&#x60; on a synced external post). |  |
| **language** | **String** | BCP-47 language tag as YouTube labels the track. &#x60;en&#x60; also matches an &#x60;en-GB&#x60; track. Omit to take the best available track. | [optional] |
| **format** | **String** | &#x60;json&#x60; returns timed &#x60;cues&#x60;; &#x60;srt&#x60; returns the raw SubRip body instead. &#x60;text&#x60; is present either way. | [optional][default to &#39;json&#39;] |
| **refresh** | **Boolean** | Re-download from YouTube instead of serving the stored copy. Spends 200 quota units. | [optional][default to false] |

### Return type

[**GetYoutubeCaptions200Response**](GetYoutubeCaptions200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_youtube_playlists

> <GetYoutubePlaylists200Response> get_youtube_playlists(account_id)

List YouTube playlists

Returns the playlists available for a connected YouTube account. Use this to get a playlist ID when creating a YouTube post with the playlistId field.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | 

begin
  # List YouTube playlists
  result = api_instance.get_youtube_playlists(account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_youtube_playlists: #{e}"
end
```

#### Using the get_youtube_playlists_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetYoutubePlaylists200Response>, Integer, Hash)> get_youtube_playlists_with_http_info(account_id)

```ruby
begin
  # List YouTube playlists
  data, status_code, headers = api_instance.get_youtube_playlists_with_http_info(account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetYoutubePlaylists200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->get_youtube_playlists_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |

### Return type

[**GetYoutubePlaylists200Response**](GetYoutubePlaylists200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## handle_o_auth_callback

> handle_o_auth_callback(platform, handle_o_auth_callback_request)

Complete OAuth callback

Exchange the OAuth authorization code for tokens and connect the account to the specified profile.  Facebook, Google Business Profile, Snapchat and WhatsApp are not accepted here: their account identity is a destination chosen after OAuth, which this single-shot exchange cannot do. Connect them through the redirect flow from `GET /v1/connect/{platform}`, or, for WhatsApp Embedded Signup, through `POST /v1/connect/whatsapp/embedded-signup`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
platform = 'instagram' # String | Social platform to complete the connect for. Discord, Slack and Telegram are absent because they are served by their own dedicated routes, documented separately. 
handle_o_auth_callback_request = Zernio::HandleOAuthCallbackRequest.new({code: 'code_example', state: 'state_example', profile_id: 'profile_id_example'}) # HandleOAuthCallbackRequest | 

begin
  # Complete OAuth callback
  api_instance.handle_o_auth_callback(platform, handle_o_auth_callback_request)
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->handle_o_auth_callback: #{e}"
end
```

#### Using the handle_o_auth_callback_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> handle_o_auth_callback_with_http_info(platform, handle_o_auth_callback_request)

```ruby
begin
  # Complete OAuth callback
  data, status_code, headers = api_instance.handle_o_auth_callback_with_http_info(platform, handle_o_auth_callback_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->handle_o_auth_callback_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **platform** | **String** | Social platform to complete the connect for. Discord, Slack and Telegram are absent because they are served by their own dedicated routes, documented separately.  |  |
| **handle_o_auth_callback_request** | [**HandleOAuthCallbackRequest**](HandleOAuthCallbackRequest.md) |  |  |

### Return type

nil (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## initiate_telegram_connect

> <InitiateTelegramConnect200Response> initiate_telegram_connect(initiate_telegram_connect_request)

Connect Telegram directly

Connect a Telegram channel/group directly using the chat ID. Alternative to the access code flow. The bot must already be an admin in the channel/group.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
initiate_telegram_connect_request = Zernio::InitiateTelegramConnectRequest.new({chat_id: 'chat_id_example', profile_id: 'profile_id_example'}) # InitiateTelegramConnectRequest | 

begin
  # Connect Telegram directly
  result = api_instance.initiate_telegram_connect(initiate_telegram_connect_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->initiate_telegram_connect: #{e}"
end
```

#### Using the initiate_telegram_connect_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InitiateTelegramConnect200Response>, Integer, Hash)> initiate_telegram_connect_with_http_info(initiate_telegram_connect_request)

```ruby
begin
  # Connect Telegram directly
  data, status_code, headers = api_instance.initiate_telegram_connect_with_http_info(initiate_telegram_connect_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InitiateTelegramConnect200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->initiate_telegram_connect_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **initiate_telegram_connect_request** | [**InitiateTelegramConnectRequest**](InitiateTelegramConnectRequest.md) |  |  |

### Return type

[**InitiateTelegramConnect200Response**](InitiateTelegramConnect200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## list_campaign_manager_profiles

> <ListCampaignManagerProfiles200Response> list_campaign_manager_profiles(pending_data_token)

List Campaign Manager 360 profiles for a pending connect

For headless flows: lists the Campaign Manager 360 user profiles (one per CM360 account) of a pending connect, so you can show your own picker.  - Listing does not consume the token. - A headless token is honored only together with your API key (or connect token) for the same profile. - It expires after one hour. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
pending_data_token = 'pending_data_token_example' # String | Token from the headless redirect.

begin
  # List Campaign Manager 360 profiles for a pending connect
  result = api_instance.list_campaign_manager_profiles(pending_data_token)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_campaign_manager_profiles: #{e}"
end
```

#### Using the list_campaign_manager_profiles_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListCampaignManagerProfiles200Response>, Integer, Hash)> list_campaign_manager_profiles_with_http_info(pending_data_token)

```ruby
begin
  # List Campaign Manager 360 profiles for a pending connect
  data, status_code, headers = api_instance.list_campaign_manager_profiles_with_http_info(pending_data_token)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListCampaignManagerProfiles200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_campaign_manager_profiles_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **pending_data_token** | **String** | Token from the headless redirect. |  |

### Return type

[**ListCampaignManagerProfiles200Response**](ListCampaignManagerProfiles200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_connect_custom_domains

> <ListConnectCustomDomains200Response> list_connect_custom_domains

List the workspace's custom domains

The custom domains of the workspace the request acts in. A custom domain puts the hosted connect screens (the welcome screen and the result screen) on your own subdomain, such as `connect.yourbrand.com`, instead of zernio.com.  A workspace has at most one today; the list leaves room for more. Guide: [Use your own domain for connect](https://docs.zernio.com/guides/custom-domains).

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new

begin
  # List the workspace's custom domains
  result = api_instance.list_connect_custom_domains
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_connect_custom_domains: #{e}"
end
```

#### Using the list_connect_custom_domains_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListConnectCustomDomains200Response>, Integer, Hash)> list_connect_custom_domains_with_http_info

```ruby
begin
  # List the workspace's custom domains
  data, status_code, headers = api_instance.list_connect_custom_domains_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListConnectCustomDomains200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_connect_custom_domains_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**ListConnectCustomDomains200Response**](ListConnectCustomDomains200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_facebook_pages

> <ListFacebookPages200Response> list_facebook_pages(opts)

List Facebook pages

Lists the Facebook Pages a user can pick from after signing in, so they can choose which Page to connect.  ### Authorization by flow  - Classic connections require profileId and tempToken from the OAuth redirect. - Headless connections use X-Connect-Token. - The dashboard business-login picker instead sends only selectionToken, an encrypted grant valid for ten minutes. This requires the initiating user and current profile access, and returns only Page IDs and names.  X-Connect-Token cannot authorize business selection. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
opts = {
  profile_id: 'profile_id_example', # String | Profile ID from your classic connection flow. Required with tempToken.
  temp_token: 'temp_token_example', # String | Temporary Facebook access token from the classic OAuth callback. Required with profileId unless sent in the X-Temp-Token header.
  x_temp_token: 'x_temp_token_example', # String | The OAuth user token, in place of the tempToken query parameter. Prefer it: a query string is written to request logs along the way.
  connect_flow: 'connect_flow_example', # String | Set by the Zernio-hosted picker, whose user token stays in an httpOnly cookie. Integrators send tempToken instead.
  selection_token: 'ENCRYPTED_SELECTION_TOKEN' # String | Encrypted dashboard business-login grant. Send alone instead of profileId and tempToken. Expires after ten minutes.
}

begin
  # List Facebook pages
  result = api_instance.list_facebook_pages(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_facebook_pages: #{e}"
end
```

#### Using the list_facebook_pages_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListFacebookPages200Response>, Integer, Hash)> list_facebook_pages_with_http_info(opts)

```ruby
begin
  # List Facebook pages
  data, status_code, headers = api_instance.list_facebook_pages_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListFacebookPages200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_facebook_pages_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Profile ID from your classic connection flow. Required with tempToken. | [optional] |
| **temp_token** | **String** | Temporary Facebook access token from the classic OAuth callback. Required with profileId unless sent in the X-Temp-Token header. | [optional] |
| **x_temp_token** | **String** | The OAuth user token, in place of the tempToken query parameter. Prefer it: a query string is written to request logs along the way. | [optional] |
| **connect_flow** | **String** | Set by the Zernio-hosted picker, whose user token stays in an httpOnly cookie. Integrators send tempToken instead. | [optional] |
| **selection_token** | **String** | Encrypted dashboard business-login grant. Send alone instead of profileId and tempToken. Expires after ten minutes. | [optional] |

### Return type

[**ListFacebookPages200Response**](ListFacebookPages200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_google_analytics_properties

> <ListGoogleAnalyticsProperties200Response> list_google_analytics_properties(pending_data_token)

List Google Analytics properties for a pending connect

For headless flows: lists the GA4 properties of a pending Google Analytics connect, so you can show your own picker.  ### Flow  1. The connect started with `redirect_url=...?headless=true`, and the Google account can read several GA4 properties. 2. Zernio redirects to your `redirect_url` with `step=select_property`, `profileId`, `platform=googleanalytics` and a `pendingDataToken`. 3. Call this to list the properties and show your own picker. 4. Call `POST /v1/connect/googleanalytics/select-property`.  ### Token  - Listing does not consume the token. - A headless token passes through your own URLs, so it is honored only together with your API key (or connect token) for the same profile. - It expires after one hour. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
pending_data_token = 'pending_data_token_example' # String | Token from the headless redirect.

begin
  # List Google Analytics properties for a pending connect
  result = api_instance.list_google_analytics_properties(pending_data_token)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_google_analytics_properties: #{e}"
end
```

#### Using the list_google_analytics_properties_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListGoogleAnalyticsProperties200Response>, Integer, Hash)> list_google_analytics_properties_with_http_info(pending_data_token)

```ruby
begin
  # List Google Analytics properties for a pending connect
  data, status_code, headers = api_instance.list_google_analytics_properties_with_http_info(pending_data_token)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListGoogleAnalyticsProperties200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_google_analytics_properties_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **pending_data_token** | **String** | Token from the headless redirect. |  |

### Return type

[**ListGoogleAnalyticsProperties200Response**](ListGoogleAnalyticsProperties200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_google_business_categories

> <ListGoogleBusinessCategories200Response> list_google_business_categories(account_id, region_code, language_code, opts)

List Google Business Profile categories

Lists the business categories Google accepts for a region, localized to `languageCode`. Use the returned `name` (e.g. `categories/gcid:afghani_restaurant`) as the primary category when creating or updating a location.  Not location-scoped: works for a Google Business Profile account that has no location yet.  `query` matches only the START of the display name in `languageCode` (`Restaurante` returns `Restaurante afgano`, but `afgano` returns nothing). Results are paginated with `nextPageToken`, 100 per page. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | The Zernio account ID (from /v1/accounts)
region_code = 'ES' # String | CLDR region code the categories are relevant for (e.g. \"US\", \"ES\").
language_code = 'es' # String | BCP-47 language code the category names are returned in (e.g. \"en\", \"es\").
opts = {
  query: 'query_example', # String | Prefix of the localized category display name.
  page_token: 'page_token_example' # String | Pagination token from a previous response's nextPageToken field.
}

begin
  # List Google Business Profile categories
  result = api_instance.list_google_business_categories(account_id, region_code, language_code, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_google_business_categories: #{e}"
end
```

#### Using the list_google_business_categories_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListGoogleBusinessCategories200Response>, Integer, Hash)> list_google_business_categories_with_http_info(account_id, region_code, language_code, opts)

```ruby
begin
  # List Google Business Profile categories
  data, status_code, headers = api_instance.list_google_business_categories_with_http_info(account_id, region_code, language_code, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListGoogleBusinessCategories200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_google_business_categories_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | The Zernio account ID (from /v1/accounts) |  |
| **region_code** | **String** | CLDR region code the categories are relevant for (e.g. \&quot;US\&quot;, \&quot;ES\&quot;). |  |
| **language_code** | **String** | BCP-47 language code the category names are returned in (e.g. \&quot;en\&quot;, \&quot;es\&quot;). |  |
| **query** | **String** | Prefix of the localized category display name. | [optional] |
| **page_token** | **String** | Pagination token from a previous response&#39;s nextPageToken field. | [optional] |

### Return type

[**ListGoogleBusinessCategories200Response**](ListGoogleBusinessCategories200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_google_business_locations

> <ListGoogleBusinessLocations200Response> list_google_business_locations(opts)

List Google Business Profile locations

For headless flows. Returns the list of Google Business Profile locations the user can manage. Use pendingDataToken (from the OAuth callback redirect) to list locations without consuming the token, so it remains available for select-location. Use X-Connect-Token header if connecting via API key. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
opts = {
  profile_id: 'profile_id_example', # String | Profile ID from your connection flow. Required for auth validation when provided.
  pending_data_token: 'pending_data_token_example', # String | Token from the OAuth callback redirect. Preferred over tempToken because it preserves server-side token storage. One of pendingDataToken or tempToken is required.
  temp_token: 'temp_token_example', # String | Legacy. Direct Google access token. Use pendingDataToken instead when available.
  search: 'search_example', # String | Free-text search on the business name, applied server-side by Google. Use this for accounts that own many locations (the response is bounded, see hasMore) so the user can find a specific location without loading the full list. 
  filter: 'filter_example' # String | Raw Google Business Information API filter expression (advanced; takes precedence over search). Supports fields such as title, storeCode, storefront_address.postal_code, labels and categories, e.g. storeCode=\"LH279411\". See Google's \"Work with location data\" guide. 
}

begin
  # List Google Business Profile locations
  result = api_instance.list_google_business_locations(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_google_business_locations: #{e}"
end
```

#### Using the list_google_business_locations_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListGoogleBusinessLocations200Response>, Integer, Hash)> list_google_business_locations_with_http_info(opts)

```ruby
begin
  # List Google Business Profile locations
  data, status_code, headers = api_instance.list_google_business_locations_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListGoogleBusinessLocations200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_google_business_locations_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Profile ID from your connection flow. Required for auth validation when provided. | [optional] |
| **pending_data_token** | **String** | Token from the OAuth callback redirect. Preferred over tempToken because it preserves server-side token storage. One of pendingDataToken or tempToken is required. | [optional] |
| **temp_token** | **String** | Legacy. Direct Google access token. Use pendingDataToken instead when available. | [optional] |
| **search** | **String** | Free-text search on the business name, applied server-side by Google. Use this for accounts that own many locations (the response is bounded, see hasMore) so the user can find a specific location without loading the full list.  | [optional] |
| **filter** | **String** | Raw Google Business Information API filter expression (advanced; takes precedence over search). Supports fields such as title, storeCode, storefront_address.postal_code, labels and categories, e.g. storeCode&#x3D;\&quot;LH279411\&quot;. See Google&#39;s \&quot;Work with location data\&quot; guide.  | [optional] |

### Return type

[**ListGoogleBusinessLocations200Response**](ListGoogleBusinessLocations200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_google_search_console_sites

> <ListGoogleSearchConsoleSites200Response> list_google_search_console_sites(pending_data_token)

List Search Console sites for a pending connect

For headless flows: lists the verified Search Console sites of a pending connect, so you can show your own picker.  ### Flow  1. The connect started with `redirect_url=...?headless=true`, and the Google account has several verified sites. 2. Zernio redirects to your `redirect_url` with `step=select_site`, `profileId`, `platform=googlesearchconsole` and a `pendingDataToken`. 3. Call this to list the sites and show your own picker. 4. Call `POST /v1/connect/googlesearchconsole/select-site`.  ### Token  - Listing does not consume the token. - A headless token passes through your own URLs, so it is honored only together with your API key (or connect token) for the same profile. - It expires after one hour. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
pending_data_token = 'pending_data_token_example' # String | Token from the headless redirect.

begin
  # List Search Console sites for a pending connect
  result = api_instance.list_google_search_console_sites(pending_data_token)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_google_search_console_sites: #{e}"
end
```

#### Using the list_google_search_console_sites_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListGoogleSearchConsoleSites200Response>, Integer, Hash)> list_google_search_console_sites_with_http_info(pending_data_token)

```ruby
begin
  # List Search Console sites for a pending connect
  data, status_code, headers = api_instance.list_google_search_console_sites_with_http_info(pending_data_token)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListGoogleSearchConsoleSites200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_google_search_console_sites_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **pending_data_token** | **String** | Token from the headless redirect. |  |

### Return type

[**ListGoogleSearchConsoleSites200Response**](ListGoogleSearchConsoleSites200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_instagram_pages

> <ListInstagramPages200Response> list_instagram_pages(profile_id, opts)

List Pages with a linked Instagram account

Completes the `loginMethod=facebook_login` Instagram flow, i.e. \"Instagram API with Facebook Login\".  ### Flow  1. The user authorizes on Facebook. 2. Extract `tempToken` from the redirect params (headless mode adds `step=select_account`). 3. Pass it here to list the Facebook Pages they manage.  Only Pages that have a linked Instagram professional account are returned, so an empty array means the user has no eligible Page. Use the X-Connect-Token header if connecting via API key.  Not used by the default `instagram_login` flow, which creates the account without a selection step. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
profile_id = 'profile_id_example' # String | Profile ID from your connection flow
opts = {
  temp_token: 'temp_token_example', # String | Long-lived Facebook user access token from the OAuth callback redirect. Required unless sent in the X-Temp-Token header.
  x_temp_token: 'x_temp_token_example', # String | The OAuth user token, in place of the tempToken query parameter. Prefer it: a query string is written to request logs along the way.
  connect_flow: 'connect_flow_example' # String | Set by the Zernio-hosted picker, whose user token stays in an httpOnly cookie. Integrators send tempToken instead.
}

begin
  # List Pages with a linked Instagram account
  result = api_instance.list_instagram_pages(profile_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_instagram_pages: #{e}"
end
```

#### Using the list_instagram_pages_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListInstagramPages200Response>, Integer, Hash)> list_instagram_pages_with_http_info(profile_id, opts)

```ruby
begin
  # List Pages with a linked Instagram account
  data, status_code, headers = api_instance.list_instagram_pages_with_http_info(profile_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListInstagramPages200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_instagram_pages_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Profile ID from your connection flow |  |
| **temp_token** | **String** | Long-lived Facebook user access token from the OAuth callback redirect. Required unless sent in the X-Temp-Token header. | [optional] |
| **x_temp_token** | **String** | The OAuth user token, in place of the tempToken query parameter. Prefer it: a query string is written to request logs along the way. | [optional] |
| **connect_flow** | **String** | Set by the Zernio-hosted picker, whose user token stays in an httpOnly cookie. Integrators send tempToken instead. | [optional] |

### Return type

[**ListInstagramPages200Response**](ListInstagramPages200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_linked_in_organizations

> <ListLinkedInOrganizations200Response> list_linked_in_organizations(org_ids, opts)

List LinkedIn orgs

Fetch full LinkedIn organization details (logos, vanity names, websites) for custom UI. No authentication required, only the tempToken from OAuth.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
org_ids = '12345678,87654321,11111111' # String | Comma-separated list of organization IDs to fetch details for (max 100)
opts = {
  temp_token: 'temp_token_example', # String | The temporary LinkedIn access token from the OAuth redirect. Required unless sent in the X-Temp-Token header.
  x_temp_token: 'x_temp_token_example' # String | The OAuth user token, in place of the tempToken query parameter. Prefer it: a query string is written to request logs along the way.
}

begin
  # List LinkedIn orgs
  result = api_instance.list_linked_in_organizations(org_ids, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_linked_in_organizations: #{e}"
end
```

#### Using the list_linked_in_organizations_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListLinkedInOrganizations200Response>, Integer, Hash)> list_linked_in_organizations_with_http_info(org_ids, opts)

```ruby
begin
  # List LinkedIn orgs
  data, status_code, headers = api_instance.list_linked_in_organizations_with_http_info(org_ids, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListLinkedInOrganizations200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_linked_in_organizations_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **org_ids** | **String** | Comma-separated list of organization IDs to fetch details for (max 100) |  |
| **temp_token** | **String** | The temporary LinkedIn access token from the OAuth redirect. Required unless sent in the X-Temp-Token header. | [optional] |
| **x_temp_token** | **String** | The OAuth user token, in place of the tempToken query parameter. Prefer it: a query string is written to request logs along the way. | [optional] |

### Return type

[**ListLinkedInOrganizations200Response**](ListLinkedInOrganizations200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_o_auth_apps

> <ListOAuthApps200Response> list_o_auth_apps(opts)

List your OAuth apps

Lists your own OAuth apps on social platforms. Add as many as you need, any number per platform.  A connect runs on one when it passes its id as `oauthAppId`. The consent screen then shows your app's name and logo, and the platform's rate limits and quotas are your app's.  Also lists, in `platforms`, which platforms accept your own app and what to set up on each.  Pages are ordered by id: pass `pagination.nextCursor` back as `cursor` until it is null.  Like every OAuth-app call, it needs the account owner or a full-access team member, on a session or a full-scope API key. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
opts = {
  limit: 56, # Integer | 
  cursor: 'cursor_example' # String | `pagination.nextCursor` from the previous page.
}

begin
  # List your OAuth apps
  result = api_instance.list_o_auth_apps(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_o_auth_apps: #{e}"
end
```

#### Using the list_o_auth_apps_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListOAuthApps200Response>, Integer, Hash)> list_o_auth_apps_with_http_info(opts)

```ruby
begin
  # List your OAuth apps
  data, status_code, headers = api_instance.list_o_auth_apps_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListOAuthApps200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_o_auth_apps_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** |  | [optional][default to 50] |
| **cursor** | **String** | &#x60;pagination.nextCursor&#x60; from the previous page. | [optional] |

### Return type

[**ListOAuthApps200Response**](ListOAuthApps200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_org_connection_users

> <ListOrgConnectionUsers200Response> list_org_connection_users(org_connection_id, opts)

List an organization's users

The organization's users, 100 per page, with whether each is allowed and the `accountId` of those already added.  Google needs `adminEmail` on the connection and the directory scope delegated. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
org_connection_id = 'org_connection_id_example' # String | 
opts = {
  cursor: 'cursor_example' # String | 
}

begin
  # List an organization's users
  result = api_instance.list_org_connection_users(org_connection_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_org_connection_users: #{e}"
end
```

#### Using the list_org_connection_users_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListOrgConnectionUsers200Response>, Integer, Hash)> list_org_connection_users_with_http_info(org_connection_id, opts)

```ruby
begin
  # List an organization's users
  data, status_code, headers = api_instance.list_org_connection_users_with_http_info(org_connection_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListOrgConnectionUsers200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_org_connection_users_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **org_connection_id** | **String** |  |  |
| **cursor** | **String** |  | [optional] |

### Return type

[**ListOrgConnectionUsers200Response**](ListOrgConnectionUsers200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_org_connections

> <ListOrgConnections200Response> list_org_connections(opts)

List organization connections

The Google Workspace and Microsoft 365 organization connections, newest first. Pass `profileId` to list one profile; omit it to list every profile the API key can access (a profile-restricted key or team member only sees its own profiles).

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
opts = {
  profile_id: 'profile_id_example' # String | Limit the list to one profile. Omit to list across every accessible profile.
}

begin
  # List organization connections
  result = api_instance.list_org_connections(opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_org_connections: #{e}"
end
```

#### Using the list_org_connections_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListOrgConnections200Response>, Integer, Hash)> list_org_connections_with_http_info(opts)

```ruby
begin
  # List organization connections
  data, status_code, headers = api_instance.list_org_connections_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListOrgConnections200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_org_connections_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Limit the list to one profile. Omit to list across every accessible profile. | [optional] |

### Return type

[**ListOrgConnections200Response**](ListOrgConnections200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_pinterest_boards_for_selection

> <ListPinterestBoardsForSelection200Response> list_pinterest_boards_for_selection(x_connect_token, profile_id, temp_token)

List Pinterest boards

For headless flows. Returns Pinterest boards the user can post to. Use X-Connect-Token from the redirect URL.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
x_connect_token = 'x_connect_token_example' # String | Short-lived connect token from the OAuth redirect
profile_id = 'profile_id_example' # String | Your Zernio profile ID
temp_token = 'temp_token_example' # String | Temporary Pinterest access token from the OAuth callback redirect

begin
  # List Pinterest boards
  result = api_instance.list_pinterest_boards_for_selection(x_connect_token, profile_id, temp_token)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_pinterest_boards_for_selection: #{e}"
end
```

#### Using the list_pinterest_boards_for_selection_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListPinterestBoardsForSelection200Response>, Integer, Hash)> list_pinterest_boards_for_selection_with_http_info(x_connect_token, profile_id, temp_token)

```ruby
begin
  # List Pinterest boards
  data, status_code, headers = api_instance.list_pinterest_boards_for_selection_with_http_info(x_connect_token, profile_id, temp_token)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListPinterestBoardsForSelection200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_pinterest_boards_for_selection_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **x_connect_token** | **String** | Short-lived connect token from the OAuth redirect |  |
| **profile_id** | **String** | Your Zernio profile ID |  |
| **temp_token** | **String** | Temporary Pinterest access token from the OAuth callback redirect |  |

### Return type

[**ListPinterestBoardsForSelection200Response**](ListPinterestBoardsForSelection200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_slack_channels

> <ListSlackChannels200Response> list_slack_channels(profile_id, opts)

List Slack channels for the channel picker

Serves the channel picker of the Slack connect flow. Slack's OAuth installs the bot into a workspace, not a channel, so after the redirect the caller lists the workspace's channels here and finalizes one with `POST /v1/connect/slack`.  Served by a dedicated route that shadows `GET /v1/connect/{platform}` for `slack`.  ### Parameters  Send exactly one of:  - `pendingDataToken`: first connect. The nonce from the OAuth redirect, bound to the same `profileId`. - `accountId`: add another channel to a workspace already connected. The existing Slack account's workspace token is reused, no re-OAuth.  With neither, the endpoint behaves like `GET /v1/connect/{platform}` and returns `authUrl` and `state` to start the OAuth flow.  ### Channels  Channels are read live from Slack (`conversations.list`, public and private, archived excluded, up to 2,000).  `isMember` says whether the Zernio bot is already in the channel. A public channel is joined automatically on finalize; a private one must be invited (`/invite @Zernio`) first. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
profile_id = 'profile_id_example' # String | Zernio profile the channel account will belong to. Must match the profile the OAuth flow was started on when `pendingDataToken` is used.
opts = {
  pending_data_token: 'pending_data_token_example', # String | Nonce from the OAuth redirect (first connect).
  account_id: 'account_id_example', # String | Existing active Slack account (yours or a team member's) whose workspace token is reused.
  redirect_url: 'redirect_url_example', # String | Start-OAuth mode only: where to send the user after the connect completes. `redirectUrl` is accepted as an alias.
  scopes: 'posting', # String | Start-OAuth mode only. Comma-separated permission areas to request instead of the full Slack scope set, same semantics as `scopes` on `GET /v1/connect/{platform}`. Omit it to request everything.  - `posting`: installs the bot with the channel scopes it needs to post. - `messaging`: adds the history, DM and reaction scopes the inbox reads. - `analytics`, `comments`, `ads`: add nothing on Slack. 
  purpose: 'notifications' # String | Start-OAuth mode only. Connect the account for notifications only. Slack and Telegram only: `GET /v1/connect/{platform}` returns 400 for any other platform, and other platforms' own connect endpoints ignore it.  The account is free, receives Zernio notifications, and cannot publish. To publish with it, connect it again without `purpose`. Refused with 400 when the channel or chat is already connected for publishing: connect a separate one for notifications.  Adding another channel with `accountId` keeps the notifications-only setting of the account whose workspace token it reuses. 
}

begin
  # List Slack channels for the channel picker
  result = api_instance.list_slack_channels(profile_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_slack_channels: #{e}"
end
```

#### Using the list_slack_channels_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListSlackChannels200Response>, Integer, Hash)> list_slack_channels_with_http_info(profile_id, opts)

```ruby
begin
  # List Slack channels for the channel picker
  data, status_code, headers = api_instance.list_slack_channels_with_http_info(profile_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListSlackChannels200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_slack_channels_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Zernio profile the channel account will belong to. Must match the profile the OAuth flow was started on when &#x60;pendingDataToken&#x60; is used. |  |
| **pending_data_token** | **String** | Nonce from the OAuth redirect (first connect). | [optional] |
| **account_id** | **String** | Existing active Slack account (yours or a team member&#39;s) whose workspace token is reused. | [optional] |
| **redirect_url** | **String** | Start-OAuth mode only: where to send the user after the connect completes. &#x60;redirectUrl&#x60; is accepted as an alias. | [optional] |
| **scopes** | **String** | Start-OAuth mode only. Comma-separated permission areas to request instead of the full Slack scope set, same semantics as &#x60;scopes&#x60; on &#x60;GET /v1/connect/{platform}&#x60;. Omit it to request everything.  - &#x60;posting&#x60;: installs the bot with the channel scopes it needs to post. - &#x60;messaging&#x60;: adds the history, DM and reaction scopes the inbox reads. - &#x60;analytics&#x60;, &#x60;comments&#x60;, &#x60;ads&#x60;: add nothing on Slack.  | [optional] |
| **purpose** | **String** | Start-OAuth mode only. Connect the account for notifications only. Slack and Telegram only: &#x60;GET /v1/connect/{platform}&#x60; returns 400 for any other platform, and other platforms&#39; own connect endpoints ignore it.  The account is free, receives Zernio notifications, and cannot publish. To publish with it, connect it again without &#x60;purpose&#x60;. Refused with 400 when the channel or chat is already connected for publishing: connect a separate one for notifications.  Adding another channel with &#x60;accountId&#x60; keeps the notifications-only setting of the account whose workspace token it reuses.  | [optional] |

### Return type

[**ListSlackChannels200Response**](ListSlackChannels200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_snapchat_profiles

> <ListSnapchatProfiles200Response> list_snapchat_profiles(x_connect_token, profile_id, temp_token)

List Snapchat profiles

For headless flows. Returns Snapchat Public Profiles the user can post to. Use X-Connect-Token from the redirect URL.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
x_connect_token = 'x_connect_token_example' # String | Short-lived connect token from the OAuth redirect
profile_id = 'profile_id_example' # String | Your Zernio profile ID
temp_token = 'temp_token_example' # String | Temporary Snapchat access token from the OAuth callback redirect

begin
  # List Snapchat profiles
  result = api_instance.list_snapchat_profiles(x_connect_token, profile_id, temp_token)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_snapchat_profiles: #{e}"
end
```

#### Using the list_snapchat_profiles_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListSnapchatProfiles200Response>, Integer, Hash)> list_snapchat_profiles_with_http_info(x_connect_token, profile_id, temp_token)

```ruby
begin
  # List Snapchat profiles
  data, status_code, headers = api_instance.list_snapchat_profiles_with_http_info(x_connect_token, profile_id, temp_token)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListSnapchatProfiles200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_snapchat_profiles_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **x_connect_token** | **String** | Short-lived connect token from the OAuth redirect |  |
| **profile_id** | **String** | Your Zernio profile ID |  |
| **temp_token** | **String** | Temporary Snapchat access token from the OAuth callback redirect |  |

### Return type

[**ListSnapchatProfiles200Response**](ListSnapchatProfiles200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_whats_app_phone_numbers

> <ListWhatsAppPhoneNumbers200Response> list_whats_app_phone_numbers(profile_id, opts)

List numbers for selection

Fetch the WhatsApp phone numbers available across the user's WhatsApp Business Accounts (WABAs) after a headless OAuth flow.  WhatsApp OAuth grants access at the WABA level. When a connected WABA has 2 or more phone numbers, you must call this endpoint to list them and then `POST /v1/connect/whatsapp/select-phone-number` to bind one to the Zernio profile. Single-phone WABAs auto-complete during the OAuth callback and never reach this endpoint.  Use the `profileId` and `tempToken` returned in the headless redirect (`step=select_phone_number`).  Alternative: if you already know `wabaId` and `phoneNumberId` (e.g. from Meta Business Suite), use `connectWhatsAppCredentials` instead, which skips this two-step flow. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
profile_id = 'profile_id_example' # String | The Zernio profile ID from the headless redirect
opts = {
  temp_token: 'temp_token_example', # String | The temporary access token from the headless redirect. Required unless sent in the X-Temp-Token header.
  x_temp_token: 'x_temp_token_example', # String | The OAuth user token, in place of the tempToken query parameter. Prefer it: a query string is written to request logs along the way.
  connect_flow: 'connect_flow_example', # String | Set by the Zernio-hosted picker, whose user token stays in an httpOnly cookie. Integrators send tempToken instead.
  x_connect_token: 'x_connect_token_example' # String | Alternative auth for API users' end customers (used when the bearer token is scoped to a different user)
}

begin
  # List numbers for selection
  result = api_instance.list_whats_app_phone_numbers(profile_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_whats_app_phone_numbers: #{e}"
end
```

#### Using the list_whats_app_phone_numbers_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListWhatsAppPhoneNumbers200Response>, Integer, Hash)> list_whats_app_phone_numbers_with_http_info(profile_id, opts)

```ruby
begin
  # List numbers for selection
  data, status_code, headers = api_instance.list_whats_app_phone_numbers_with_http_info(profile_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListWhatsAppPhoneNumbers200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->list_whats_app_phone_numbers_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | The Zernio profile ID from the headless redirect |  |
| **temp_token** | **String** | The temporary access token from the headless redirect. Required unless sent in the X-Temp-Token header. | [optional] |
| **x_temp_token** | **String** | The OAuth user token, in place of the tempToken query parameter. Prefer it: a query string is written to request logs along the way. | [optional] |
| **connect_flow** | **String** | Set by the Zernio-hosted picker, whose user token stays in an httpOnly cookie. Integrators send tempToken instead. | [optional] |
| **x_connect_token** | **String** | Alternative auth for API users&#39; end customers (used when the bearer token is scoped to a different user) | [optional] |

### Return type

[**ListWhatsAppPhoneNumbers200Response**](ListWhatsAppPhoneNumbers200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## resync_page_webhook_subscription

> <ResyncPageWebhookSubscription200Response> resync_page_webhook_subscription(account_id)

Re-subscribe an account to Zernio's webhooks

Re-sends the full field set to Meta and returns the subscription read back afterwards. Meta only honours the field set sent at subscribe time, so a Page connected before a field existed stays without it until this runs. The response reflects what Meta actually granted, not what was requested.  For an Instagram account connected through Instagram Login, Meta can keep listing a subscription while delivering nothing, and re-sending the fields over it changes nothing. So this call deletes the subscription and creates it again, and `recreated` is true when the record id moved.  Events can be missed during the short window in between, so use it when delivery has stopped, not periodically. An Instagram account connected through Facebook Login returns 409. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | 

begin
  # Re-subscribe an account to Zernio's webhooks
  result = api_instance.resync_page_webhook_subscription(account_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->resync_page_webhook_subscription: #{e}"
end
```

#### Using the resync_page_webhook_subscription_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ResyncPageWebhookSubscription200Response>, Integer, Hash)> resync_page_webhook_subscription_with_http_info(account_id)

```ruby
begin
  # Re-subscribe an account to Zernio's webhooks
  data, status_code, headers = api_instance.resync_page_webhook_subscription_with_http_info(account_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ResyncPageWebhookSubscription200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->resync_page_webhook_subscription_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |

### Return type

[**ResyncPageWebhookSubscription200Response**](ResyncPageWebhookSubscription200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## search_google_business_locations

> <SearchGoogleBusinessLocations200Response> search_google_business_locations(account_id, search_google_business_locations_request)

Search existing Google listings

Searches Google Maps for listings that match a business name or a partial location, so you can check whether the business already exists before creating a new listing.  Not location-scoped: works for a Google Business Profile account that has no location yet.  Send exactly one of `query` (free text) or `location` (a partial location with at least `title`). Google returns at most 10 matches and does not paginate.  `requestAdminRightsUri` is present only when the listing is already claimed; send the business owner there to request admin rights instead of creating a duplicate. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | The Zernio account ID (from /v1/accounts)
search_google_business_locations_request = Zernio::SearchGoogleBusinessLocationsRequest.new # SearchGoogleBusinessLocationsRequest | 

begin
  # Search existing Google listings
  result = api_instance.search_google_business_locations(account_id, search_google_business_locations_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->search_google_business_locations: #{e}"
end
```

#### Using the search_google_business_locations_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SearchGoogleBusinessLocations200Response>, Integer, Hash)> search_google_business_locations_with_http_info(account_id, search_google_business_locations_request)

```ruby
begin
  # Search existing Google listings
  data, status_code, headers = api_instance.search_google_business_locations_with_http_info(account_id, search_google_business_locations_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SearchGoogleBusinessLocations200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->search_google_business_locations_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | The Zernio account ID (from /v1/accounts) |  |
| **search_google_business_locations_request** | [**SearchGoogleBusinessLocationsRequest**](SearchGoogleBusinessLocationsRequest.md) |  |  |

### Return type

[**SearchGoogleBusinessLocations200Response**](SearchGoogleBusinessLocations200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## select_campaign_manager_profile

> <SelectCampaignManagerProfile200Response> select_campaign_manager_profile(select_campaign_manager_profile_request)

Connect the chosen Campaign Manager 360 profile

For headless flows. Connects the CM360 user profile the user picked as a `campaignmanager360` account and returns where to send the user next.  Consumes the `pendingDataToken`; a refused or failed attempt leaves it usable for a retry. Send your API key (or connect token) for the same profile with a headless token. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
select_campaign_manager_profile_request = Zernio::SelectCampaignManagerProfileRequest.new({pending_data_token: 'pending_data_token_example', cm_profile_id: '998877'}) # SelectCampaignManagerProfileRequest | 

begin
  # Connect the chosen Campaign Manager 360 profile
  result = api_instance.select_campaign_manager_profile(select_campaign_manager_profile_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->select_campaign_manager_profile: #{e}"
end
```

#### Using the select_campaign_manager_profile_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SelectCampaignManagerProfile200Response>, Integer, Hash)> select_campaign_manager_profile_with_http_info(select_campaign_manager_profile_request)

```ruby
begin
  # Connect the chosen Campaign Manager 360 profile
  data, status_code, headers = api_instance.select_campaign_manager_profile_with_http_info(select_campaign_manager_profile_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SelectCampaignManagerProfile200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->select_campaign_manager_profile_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **select_campaign_manager_profile_request** | [**SelectCampaignManagerProfileRequest**](SelectCampaignManagerProfileRequest.md) |  |  |

### Return type

[**SelectCampaignManagerProfile200Response**](SelectCampaignManagerProfile200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## select_facebook_page

> <SelectFacebookPage200Response> select_facebook_page(select_facebook_page_request)

Select Facebook page

Connects the Facebook Page the user picked after signing in, completing the Facebook or Meta Ads connection.  ### Two ways to call it  - Classic Facebook Page connection: send profileId, pageId, tempToken and userProfile. Use X-Connect-Token for headless connections. - Dashboard business-login picker: send only selectionToken and pageId to complete a Meta Ads connection.  ### Business selection  The server verifies the initiating user, profile access, current grants and connection eligibility. The profile, platform token, ad-account scope and return URL come only from the encrypted grant.  Business selection requires a session or bearer authentication for the initiating user; X-Connect-Token is not accepted.  It returns redirect_url with connected=metaads on success or an eligibility error redirect. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
select_facebook_page_request = Zernio::SelectFacebookPageRequestOneOf.new({profile_id: 'profile_id_example', user_profile: Zernio::SelectFacebookPageRequestOneOfUserProfile.new}) # SelectFacebookPageRequest | 

begin
  # Select Facebook page
  result = api_instance.select_facebook_page(select_facebook_page_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->select_facebook_page: #{e}"
end
```

#### Using the select_facebook_page_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SelectFacebookPage200Response>, Integer, Hash)> select_facebook_page_with_http_info(select_facebook_page_request)

```ruby
begin
  # Select Facebook page
  data, status_code, headers = api_instance.select_facebook_page_with_http_info(select_facebook_page_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SelectFacebookPage200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->select_facebook_page_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **select_facebook_page_request** | [**SelectFacebookPageRequest**](SelectFacebookPageRequest.md) |  |  |

### Return type

[**SelectFacebookPage200Response**](SelectFacebookPage200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## select_google_analytics_property

> <SelectGoogleAnalyticsProperty200Response> select_google_analytics_property(select_google_analytics_property_request)

Connect the chosen Google Analytics property

For headless flows. Connects the property the user picked as a `googleanalytics` account and returns where to send the user next.  - On success: your `redirect_url` with `connected=googleanalytics`, `profileId`, `accountId` and `username`. - When the connect was refused (for example a billing block): an `error`.  Consumes the `pendingDataToken`; a refused or failed attempt leaves it usable for a retry.  Send your API key (or connect token) for the same profile with a headless token. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
select_google_analytics_property_request = Zernio::SelectGoogleAnalyticsPropertyRequest.new({pending_data_token: 'pending_data_token_example', property_id: '312456789'}) # SelectGoogleAnalyticsPropertyRequest | 

begin
  # Connect the chosen Google Analytics property
  result = api_instance.select_google_analytics_property(select_google_analytics_property_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->select_google_analytics_property: #{e}"
end
```

#### Using the select_google_analytics_property_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SelectGoogleAnalyticsProperty200Response>, Integer, Hash)> select_google_analytics_property_with_http_info(select_google_analytics_property_request)

```ruby
begin
  # Connect the chosen Google Analytics property
  data, status_code, headers = api_instance.select_google_analytics_property_with_http_info(select_google_analytics_property_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SelectGoogleAnalyticsProperty200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->select_google_analytics_property_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **select_google_analytics_property_request** | [**SelectGoogleAnalyticsPropertyRequest**](SelectGoogleAnalyticsPropertyRequest.md) |  |  |

### Return type

[**SelectGoogleAnalyticsProperty200Response**](SelectGoogleAnalyticsProperty200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## select_google_business_location

> <SelectGoogleBusinessLocation200Response> select_google_business_location(select_google_business_location_request)

Select Google Business Profile location

Complete the headless Google Business Profile flow by saving the user's selected location. The pendingDataToken is returned in your redirect URL after OAuth completes (step=select_location). Tokens and profile data are stored server-side, so only the pendingDataToken is needed here. Use X-Connect-Token header if connecting via API key. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
select_google_business_location_request = Zernio::SelectGoogleBusinessLocationRequest.new({profile_id: 'profile_id_example', pending_data_token: 'pending_data_token_example'}) # SelectGoogleBusinessLocationRequest | 

begin
  # Select Google Business Profile location
  result = api_instance.select_google_business_location(select_google_business_location_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->select_google_business_location: #{e}"
end
```

#### Using the select_google_business_location_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SelectGoogleBusinessLocation200Response>, Integer, Hash)> select_google_business_location_with_http_info(select_google_business_location_request)

```ruby
begin
  # Select Google Business Profile location
  data, status_code, headers = api_instance.select_google_business_location_with_http_info(select_google_business_location_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SelectGoogleBusinessLocation200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->select_google_business_location_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **select_google_business_location_request** | [**SelectGoogleBusinessLocationRequest**](SelectGoogleBusinessLocationRequest.md) |  |  |

### Return type

[**SelectGoogleBusinessLocation200Response**](SelectGoogleBusinessLocation200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## select_google_search_console_site

> <SelectGoogleSearchConsoleSite200Response> select_google_search_console_site(select_google_search_console_site_request)

Connect the chosen Search Console site

For headless flows. Connects the site the user picked as a `googlesearchconsole` account and returns where to send the user next.  - On success: your `redirect_url` with `connected=googlesearchconsole`, `profileId`, `accountId` and `username`. - When the connect was refused (for example a billing block): an `error`.  Consumes the `pendingDataToken`; a refused or failed attempt leaves it usable for a retry.  Send your API key (or connect token) for the same profile with a headless token. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
select_google_search_console_site_request = Zernio::SelectGoogleSearchConsoleSiteRequest.new({pending_data_token: 'pending_data_token_example', site_url: 'sc-domain:acme.com'}) # SelectGoogleSearchConsoleSiteRequest | 

begin
  # Connect the chosen Search Console site
  result = api_instance.select_google_search_console_site(select_google_search_console_site_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->select_google_search_console_site: #{e}"
end
```

#### Using the select_google_search_console_site_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SelectGoogleSearchConsoleSite200Response>, Integer, Hash)> select_google_search_console_site_with_http_info(select_google_search_console_site_request)

```ruby
begin
  # Connect the chosen Search Console site
  data, status_code, headers = api_instance.select_google_search_console_site_with_http_info(select_google_search_console_site_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SelectGoogleSearchConsoleSite200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->select_google_search_console_site_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **select_google_search_console_site_request** | [**SelectGoogleSearchConsoleSiteRequest**](SelectGoogleSearchConsoleSiteRequest.md) |  |  |

### Return type

[**SelectGoogleSearchConsoleSite200Response**](SelectGoogleSearchConsoleSite200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## select_instagram_account

> <SelectInstagramAccount200Response> select_instagram_account(select_instagram_account_request)

Select the Page whose Instagram account to connect

Saves the selected Page as an Instagram account connected via Facebook Login. The Page access token becomes the account's access token, so every Instagram call for it runs against the Facebook Graph host.  A different Instagram account is added next to any already connected on the profile; picking one already connected refreshes it. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure API key authorization: connectToken
  config.api_key['X-Connect-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Connect-Token'] = 'Bearer'

  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
select_instagram_account_request = Zernio::SelectInstagramAccountRequest.new({profile_id: 'profile_id_example'}) # SelectInstagramAccountRequest | 

begin
  # Select the Page whose Instagram account to connect
  result = api_instance.select_instagram_account(select_instagram_account_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->select_instagram_account: #{e}"
end
```

#### Using the select_instagram_account_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SelectInstagramAccount200Response>, Integer, Hash)> select_instagram_account_with_http_info(select_instagram_account_request)

```ruby
begin
  # Select the Page whose Instagram account to connect
  data, status_code, headers = api_instance.select_instagram_account_with_http_info(select_instagram_account_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SelectInstagramAccount200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->select_instagram_account_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **select_instagram_account_request** | [**SelectInstagramAccountRequest**](SelectInstagramAccountRequest.md) |  |  |

### Return type

[**SelectInstagramAccount200Response**](SelectInstagramAccount200Response.md)

### Authorization

[connectToken](../README.md#connectToken), [bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## select_linked_in_organization

> <SelectLinkedInOrganization200Response> select_linked_in_organization(select_linked_in_organization_request)

Select LinkedIn org

Complete the LinkedIn connection flow. Set accountType to \"personal\" or \"organization\" to connect as a company page. Use X-Connect-Token if connecting via API key.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
select_linked_in_organization_request = Zernio::SelectLinkedInOrganizationRequest.new({profile_id: 'profile_id_example', temp_token: 'temp_token_example', user_profile: 3.56}) # SelectLinkedInOrganizationRequest | 

begin
  # Select LinkedIn org
  result = api_instance.select_linked_in_organization(select_linked_in_organization_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->select_linked_in_organization: #{e}"
end
```

#### Using the select_linked_in_organization_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SelectLinkedInOrganization200Response>, Integer, Hash)> select_linked_in_organization_with_http_info(select_linked_in_organization_request)

```ruby
begin
  # Select LinkedIn org
  data, status_code, headers = api_instance.select_linked_in_organization_with_http_info(select_linked_in_organization_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SelectLinkedInOrganization200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->select_linked_in_organization_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **select_linked_in_organization_request** | [**SelectLinkedInOrganizationRequest**](SelectLinkedInOrganizationRequest.md) |  |  |

### Return type

[**SelectLinkedInOrganization200Response**](SelectLinkedInOrganization200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## select_pinterest_board

> <SelectPinterestBoard200Response> select_pinterest_board(select_pinterest_board_request)

Select Pinterest board

Complete the Pinterest connection flow. After OAuth, use this endpoint to save the selected board and complete the account connection. Use the X-Connect-Token header if you initiated the connection via API key. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
select_pinterest_board_request = Zernio::SelectPinterestBoardRequest.new({profile_id: 'profile_id_example', board_id: 'board_id_example', temp_token: 'temp_token_example'}) # SelectPinterestBoardRequest | 

begin
  # Select Pinterest board
  result = api_instance.select_pinterest_board(select_pinterest_board_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->select_pinterest_board: #{e}"
end
```

#### Using the select_pinterest_board_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SelectPinterestBoard200Response>, Integer, Hash)> select_pinterest_board_with_http_info(select_pinterest_board_request)

```ruby
begin
  # Select Pinterest board
  data, status_code, headers = api_instance.select_pinterest_board_with_http_info(select_pinterest_board_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SelectPinterestBoard200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->select_pinterest_board_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **select_pinterest_board_request** | [**SelectPinterestBoardRequest**](SelectPinterestBoardRequest.md) |  |  |

### Return type

[**SelectPinterestBoard200Response**](SelectPinterestBoard200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## select_snapchat_profile

> <SelectSnapchatProfile200Response> select_snapchat_profile(select_snapchat_profile_request, opts)

Select Snapchat profile

Complete the Snapchat connection flow by saving the selected Public Profile. Snapchat requires a Public Profile to publish content. Use X-Connect-Token if connecting via API key.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
select_snapchat_profile_request = Zernio::SelectSnapchatProfileRequest.new({profile_id: 'profile_id_example', selected_public_profile: Zernio::SelectSnapchatProfileRequestSelectedPublicProfile.new({id: 'id_example', display_name: 'display_name_example'}), temp_token: 'temp_token_example', user_profile: 3.56}) # SelectSnapchatProfileRequest | 
opts = {
  x_connect_token: 'x_connect_token_example' # String | Short-lived connect token from the OAuth redirect (for API users)
}

begin
  # Select Snapchat profile
  result = api_instance.select_snapchat_profile(select_snapchat_profile_request, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->select_snapchat_profile: #{e}"
end
```

#### Using the select_snapchat_profile_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SelectSnapchatProfile200Response>, Integer, Hash)> select_snapchat_profile_with_http_info(select_snapchat_profile_request, opts)

```ruby
begin
  # Select Snapchat profile
  data, status_code, headers = api_instance.select_snapchat_profile_with_http_info(select_snapchat_profile_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SelectSnapchatProfile200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->select_snapchat_profile_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **select_snapchat_profile_request** | [**SelectSnapchatProfileRequest**](SelectSnapchatProfileRequest.md) |  |  |
| **x_connect_token** | **String** | Short-lived connect token from the OAuth redirect (for API users) | [optional] |

### Return type

[**SelectSnapchatProfile200Response**](SelectSnapchatProfile200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## set_reddit_post_flair

> <UpdateYoutubeDefaultPlaylist200Response> set_reddit_post_flair(account_id, set_reddit_post_flair_request)

Set Reddit post flair

Temporarily unavailable: Reddit has blocked third-party apps from its API, so this endpoint returns 503 `PLATFORM_DISABLED` until Reddit restores access. Reddit Ads is not affected.  Applies a flair to a post the connected account already published. Use the GET on this path to list the available `flairTemplateId` values for the subreddit.  Flair can also be set at submit time by passing `flairId` in `platformSpecificData` when creating the post. This endpoint is for changing it afterwards.  The subreddit must allow users to select their own post flair. Setting flair on another user's post requires moderator permissions, which Zernio does not request. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | The ID of the Reddit account that owns the post
set_reddit_post_flair_request = Zernio::SetRedditPostFlairRequest.new({subreddit: 'subreddit_example', post_id: 'post_id_example', flair_template_id: 'flair_template_id_example'}) # SetRedditPostFlairRequest | 

begin
  # Set Reddit post flair
  result = api_instance.set_reddit_post_flair(account_id, set_reddit_post_flair_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->set_reddit_post_flair: #{e}"
end
```

#### Using the set_reddit_post_flair_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateYoutubeDefaultPlaylist200Response>, Integer, Hash)> set_reddit_post_flair_with_http_info(account_id, set_reddit_post_flair_request)

```ruby
begin
  # Set Reddit post flair
  data, status_code, headers = api_instance.set_reddit_post_flair_with_http_info(account_id, set_reddit_post_flair_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateYoutubeDefaultPlaylist200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->set_reddit_post_flair_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | The ID of the Reddit account that owns the post |  |
| **set_reddit_post_flair_request** | [**SetRedditPostFlairRequest**](SetRedditPostFlairRequest.md) |  |  |

### Return type

[**UpdateYoutubeDefaultPlaylist200Response**](UpdateYoutubeDefaultPlaylist200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## start_microsoft_admin_consent

> <StartMicrosoftAdminConsent200Response> start_microsoft_admin_consent(account_id, opts)

Admin-consent link for a Microsoft tenant

Returns the Microsoft Entra admin-consent link for the app, so a tenant administrator can grant mail or calendar access.  Some Microsoft 365 tenants let no user grant mail or calendar access themselves. The API then answers 412 `admin_consent_required` with `details.adminConsentUrl`, a ready admin-consent link.  This endpoint mints a fresh one (each is valid for one hour) and lets you choose `redirectUrl`.  ### Flow  1. A tenant administrator opens the link and approves. 2. They are sent to `redirectUrl` with `adminConsent=granted&tenant=…` (or `adminConsent=denied&error=…`). 3. The grant is recorded on the account, and later requests succeed without a reconnect. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | 
opts = {
  redirect_url: 'redirect_url_example' # String | Where to send the administrator afterwards.
}

begin
  # Admin-consent link for a Microsoft tenant
  result = api_instance.start_microsoft_admin_consent(account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->start_microsoft_admin_consent: #{e}"
end
```

#### Using the start_microsoft_admin_consent_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<StartMicrosoftAdminConsent200Response>, Integer, Hash)> start_microsoft_admin_consent_with_http_info(account_id, opts)

```ruby
begin
  # Admin-consent link for a Microsoft tenant
  data, status_code, headers = api_instance.start_microsoft_admin_consent_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <StartMicrosoftAdminConsent200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->start_microsoft_admin_consent_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |
| **redirect_url** | **String** | Where to send the administrator afterwards. | [optional] |

### Return type

[**StartMicrosoftAdminConsent200Response**](StartMicrosoftAdminConsent200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## test_o_auth_app

> <CreateOAuthApp201Response> test_o_auth_app(app_id)

Check an OAuth app's keys

Checks the saved keys with the platform again and records the outcome in `status` and `lastError`.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
app_id = 'app_id_example' # String | 

begin
  # Check an OAuth app's keys
  result = api_instance.test_o_auth_app(app_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->test_o_auth_app: #{e}"
end
```

#### Using the test_o_auth_app_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateOAuthApp201Response>, Integer, Hash)> test_o_auth_app_with_http_info(app_id)

```ruby
begin
  # Check an OAuth app's keys
  data, status_code, headers = api_instance.test_o_auth_app_with_http_info(app_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateOAuthApp201Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->test_o_auth_app_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **app_id** | **String** |  |  |

### Return type

[**CreateOAuthApp201Response**](CreateOAuthApp201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_connect_custom_domain

> <CreateConnectCustomDomain201Response> update_connect_custom_domain(domain_id, update_connect_custom_domain_request)

Turn a custom domain on or off for connect

With `connectEnabled` true, new connect links open on the domain once it is active; with false they open on zernio.com again. Links already sent keep working. Requires the workspace settings permission (owner or admin).

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
domain_id = 'domain_id_example' # String | The custom domain's id.
update_connect_custom_domain_request = Zernio::UpdateConnectCustomDomainRequest.new({connect_enabled: false}) # UpdateConnectCustomDomainRequest | 

begin
  # Turn a custom domain on or off for connect
  result = api_instance.update_connect_custom_domain(domain_id, update_connect_custom_domain_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_connect_custom_domain: #{e}"
end
```

#### Using the update_connect_custom_domain_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateConnectCustomDomain201Response>, Integer, Hash)> update_connect_custom_domain_with_http_info(domain_id, update_connect_custom_domain_request)

```ruby
begin
  # Turn a custom domain on or off for connect
  data, status_code, headers = api_instance.update_connect_custom_domain_with_http_info(domain_id, update_connect_custom_domain_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateConnectCustomDomain201Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_connect_custom_domain_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **domain_id** | **String** | The custom domain&#39;s id. |  |
| **update_connect_custom_domain_request** | [**UpdateConnectCustomDomainRequest**](UpdateConnectCustomDomainRequest.md) |  |  |

### Return type

[**CreateConnectCustomDomain201Response**](CreateConnectCustomDomain201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_connect_welcome_screen

> <ConnectWelcomeScreen> update_connect_welcome_screen(update_connect_welcome_screen_request)

Save the welcome screen

Replaces the workspace's welcome screen settings: a field left out is cleared. Only the account owner or a full-access team member can save, and not with a profile-scoped API key. Parameters sent on a connect call still win over these values for that call.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
update_connect_welcome_screen_request = Zernio::UpdateConnectWelcomeScreenRequest.new({show_by_default: false}) # UpdateConnectWelcomeScreenRequest | 

begin
  # Save the welcome screen
  result = api_instance.update_connect_welcome_screen(update_connect_welcome_screen_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_connect_welcome_screen: #{e}"
end
```

#### Using the update_connect_welcome_screen_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectWelcomeScreen>, Integer, Hash)> update_connect_welcome_screen_with_http_info(update_connect_welcome_screen_request)

```ruby
begin
  # Save the welcome screen
  data, status_code, headers = api_instance.update_connect_welcome_screen_with_http_info(update_connect_welcome_screen_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectWelcomeScreen>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_connect_welcome_screen_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **update_connect_welcome_screen_request** | [**UpdateConnectWelcomeScreenRequest**](UpdateConnectWelcomeScreenRequest.md) |  |  |

### Return type

[**ConnectWelcomeScreen**](ConnectWelcomeScreen.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_facebook_page

> <UpdateFacebookPage200Response> update_facebook_page(account_id, update_facebook_page_request)

Update Facebook page

Switch which Facebook Page is active for a connected account.  - `facebook` account: changes the Page posts publish to. - Facebook Login for Business `metaads` connection: changes the default Page ads run as (and the Page whose leads are ingested). - Classic `metaads` connection: has no default Page and answers 400. Pass `pageId` per ad on POST /v1/ads/create instead.  The Page must be in the list returned by GET (use refresh=true to pick up newly granted Pages).  Switching a `facebook` account to another Page permanently deletes what Zernio stored for the previous Page:  - Conversations and messages, and the contacts only this account had. - Synced posts and the follower history. - The account's place in its account groups. A group left empty is deleted.  Scheduled posts are kept, and publish to the new Page unless they set `pageId`.  Switching back does not restore it: Zernio can only import again what Facebook still returns. To keep both Pages, connect the second one as its own account ([pricing](https://docs.zernio.com/pricing/social#connected-accounts)). 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | 
update_facebook_page_request = Zernio::UpdateFacebookPageRequest.new({selected_page_id: 'selected_page_id_example'}) # UpdateFacebookPageRequest | 

begin
  # Update Facebook page
  result = api_instance.update_facebook_page(account_id, update_facebook_page_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_facebook_page: #{e}"
end
```

#### Using the update_facebook_page_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateFacebookPage200Response>, Integer, Hash)> update_facebook_page_with_http_info(account_id, update_facebook_page_request)

```ruby
begin
  # Update Facebook page
  data, status_code, headers = api_instance.update_facebook_page_with_http_info(account_id, update_facebook_page_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateFacebookPage200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_facebook_page_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |
| **update_facebook_page_request** | [**UpdateFacebookPageRequest**](UpdateFacebookPageRequest.md) |  |  |

### Return type

[**UpdateFacebookPage200Response**](UpdateFacebookPage200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_gmb_location

> <UpdateGmbLocation200Response> update_gmb_location(account_id, update_gmb_location_request)

Update Google Business Profile location

Switch which Google Business Profile location is active for a connected account.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | 
update_gmb_location_request = Zernio::UpdateGmbLocationRequest.new({selected_location_id: 'selected_location_id_example'}) # UpdateGmbLocationRequest | 

begin
  # Update Google Business Profile location
  result = api_instance.update_gmb_location(account_id, update_gmb_location_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_gmb_location: #{e}"
end
```

#### Using the update_gmb_location_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateGmbLocation200Response>, Integer, Hash)> update_gmb_location_with_http_info(account_id, update_gmb_location_request)

```ruby
begin
  # Update Google Business Profile location
  data, status_code, headers = api_instance.update_gmb_location_with_http_info(account_id, update_gmb_location_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateGmbLocation200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_gmb_location_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |
| **update_gmb_location_request** | [**UpdateGmbLocationRequest**](UpdateGmbLocationRequest.md) |  |  |

### Return type

[**UpdateGmbLocation200Response**](UpdateGmbLocation200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_linked_in_organization

> <UpdateLinkedInOrganization200Response> update_linked_in_organization(account_id, update_linked_in_organization_request)

Switch LinkedIn account type

Switch a LinkedIn account between personal profile and organization (company page) posting.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | 
update_linked_in_organization_request = Zernio::UpdateLinkedInOrganizationRequest.new({account_type: 'personal'}) # UpdateLinkedInOrganizationRequest | 

begin
  # Switch LinkedIn account type
  result = api_instance.update_linked_in_organization(account_id, update_linked_in_organization_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_linked_in_organization: #{e}"
end
```

#### Using the update_linked_in_organization_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateLinkedInOrganization200Response>, Integer, Hash)> update_linked_in_organization_with_http_info(account_id, update_linked_in_organization_request)

```ruby
begin
  # Switch LinkedIn account type
  data, status_code, headers = api_instance.update_linked_in_organization_with_http_info(account_id, update_linked_in_organization_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateLinkedInOrganization200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_linked_in_organization_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |
| **update_linked_in_organization_request** | [**UpdateLinkedInOrganizationRequest**](UpdateLinkedInOrganizationRequest.md) |  |  |

### Return type

[**UpdateLinkedInOrganization200Response**](UpdateLinkedInOrganization200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_o_auth_app

> <CreateOAuthApp201Response> update_o_auth_app(app_id, update_o_auth_app_request)

Update an OAuth app

Renames the app or rotates its secret.  A new secret is checked with the platform before it is saved, and takes effect for every account on the app at once; their tokens keep working.  The client ID cannot change: a different client ID is a different app, so add it and reconnect the accounts through it. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
app_id = 'app_id_example' # String | 
update_o_auth_app_request = Zernio::UpdateOAuthAppRequest.new # UpdateOAuthAppRequest | 

begin
  # Update an OAuth app
  result = api_instance.update_o_auth_app(app_id, update_o_auth_app_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_o_auth_app: #{e}"
end
```

#### Using the update_o_auth_app_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateOAuthApp201Response>, Integer, Hash)> update_o_auth_app_with_http_info(app_id, update_o_auth_app_request)

```ruby
begin
  # Update an OAuth app
  data, status_code, headers = api_instance.update_o_auth_app_with_http_info(app_id, update_o_auth_app_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateOAuthApp201Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_o_auth_app_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **app_id** | **String** |  |  |
| **update_o_auth_app_request** | [**UpdateOAuthAppRequest**](UpdateOAuthAppRequest.md) |  |  |

### Return type

[**CreateOAuthApp201Response**](CreateOAuthApp201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_org_connection

> <CreateGoogleOrgConnection201Response> update_org_connection(org_connection_id, update_org_connection_request)

Update an organization connection

Changes the allowlist or the Google directory admin.  Mailboxes already added that a narrowed allowlist excludes answer `401` `reconnect_required` until it includes them again. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
org_connection_id = 'org_connection_id_example' # String | 
update_org_connection_request = Zernio::UpdateOrgConnectionRequest.new # UpdateOrgConnectionRequest | 

begin
  # Update an organization connection
  result = api_instance.update_org_connection(org_connection_id, update_org_connection_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_org_connection: #{e}"
end
```

#### Using the update_org_connection_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateGoogleOrgConnection201Response>, Integer, Hash)> update_org_connection_with_http_info(org_connection_id, update_org_connection_request)

```ruby
begin
  # Update an organization connection
  data, status_code, headers = api_instance.update_org_connection_with_http_info(org_connection_id, update_org_connection_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateGoogleOrgConnection201Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_org_connection_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **org_connection_id** | **String** |  |  |
| **update_org_connection_request** | [**UpdateOrgConnectionRequest**](UpdateOrgConnectionRequest.md) |  |  |

### Return type

[**CreateGoogleOrgConnection201Response**](CreateGoogleOrgConnection201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_pinterest_boards

> <ConnectBlueskyCredentials200Response> update_pinterest_boards(account_id, update_pinterest_boards_request)

Set default Pinterest board

Sets the default board used when publishing pins for this account.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | 
update_pinterest_boards_request = Zernio::UpdatePinterestBoardsRequest.new({default_board_id: 'default_board_id_example'}) # UpdatePinterestBoardsRequest | 

begin
  # Set default Pinterest board
  result = api_instance.update_pinterest_boards(account_id, update_pinterest_boards_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_pinterest_boards: #{e}"
end
```

#### Using the update_pinterest_boards_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ConnectBlueskyCredentials200Response>, Integer, Hash)> update_pinterest_boards_with_http_info(account_id, update_pinterest_boards_request)

```ruby
begin
  # Set default Pinterest board
  data, status_code, headers = api_instance.update_pinterest_boards_with_http_info(account_id, update_pinterest_boards_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ConnectBlueskyCredentials200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_pinterest_boards_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |
| **update_pinterest_boards_request** | [**UpdatePinterestBoardsRequest**](UpdatePinterestBoardsRequest.md) |  |  |

### Return type

[**ConnectBlueskyCredentials200Response**](ConnectBlueskyCredentials200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_reddit_subreddits

> <UpdateYoutubeDefaultPlaylist200Response> update_reddit_subreddits(account_id, update_reddit_subreddits_request)

Set default subreddit

Temporarily unavailable: Reddit has blocked third-party apps from its API, so this endpoint returns 503 `PLATFORM_DISABLED` until Reddit restores access. Reddit Ads is not affected.  Sets the default subreddit used when publishing posts for this Reddit account. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | 
update_reddit_subreddits_request = Zernio::UpdateRedditSubredditsRequest.new({default_subreddit: 'default_subreddit_example'}) # UpdateRedditSubredditsRequest | 

begin
  # Set default subreddit
  result = api_instance.update_reddit_subreddits(account_id, update_reddit_subreddits_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_reddit_subreddits: #{e}"
end
```

#### Using the update_reddit_subreddits_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateYoutubeDefaultPlaylist200Response>, Integer, Hash)> update_reddit_subreddits_with_http_info(account_id, update_reddit_subreddits_request)

```ruby
begin
  # Set default subreddit
  data, status_code, headers = api_instance.update_reddit_subreddits_with_http_info(account_id, update_reddit_subreddits_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateYoutubeDefaultPlaylist200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_reddit_subreddits_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |
| **update_reddit_subreddits_request** | [**UpdateRedditSubredditsRequest**](UpdateRedditSubredditsRequest.md) |  |  |

### Return type

[**UpdateYoutubeDefaultPlaylist200Response**](UpdateYoutubeDefaultPlaylist200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## update_youtube_default_playlist

> <UpdateYoutubeDefaultPlaylist200Response> update_youtube_default_playlist(account_id, update_youtube_default_playlist_request)

Set default YouTube playlist

Sets the default playlist used when publishing videos for this account. When a post does not specify a playlistId, the default playlist is not automatically used (it is stored for client-side convenience).

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | 
update_youtube_default_playlist_request = Zernio::UpdateYoutubeDefaultPlaylistRequest.new({default_playlist_id: 'default_playlist_id_example'}) # UpdateYoutubeDefaultPlaylistRequest | 

begin
  # Set default YouTube playlist
  result = api_instance.update_youtube_default_playlist(account_id, update_youtube_default_playlist_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_youtube_default_playlist: #{e}"
end
```

#### Using the update_youtube_default_playlist_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateYoutubeDefaultPlaylist200Response>, Integer, Hash)> update_youtube_default_playlist_with_http_info(account_id, update_youtube_default_playlist_request)

```ruby
begin
  # Set default YouTube playlist
  data, status_code, headers = api_instance.update_youtube_default_playlist_with_http_info(account_id, update_youtube_default_playlist_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateYoutubeDefaultPlaylist200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->update_youtube_default_playlist_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |
| **update_youtube_default_playlist_request** | [**UpdateYoutubeDefaultPlaylistRequest**](UpdateYoutubeDefaultPlaylistRequest.md) |  |  |

### Return type

[**UpdateYoutubeDefaultPlaylist200Response**](UpdateYoutubeDefaultPlaylist200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## verify_connect_custom_domain

> <CreateConnectCustomDomain201Response> verify_connect_custom_domain(domain_id)

Check a custom domain's DNS records now

Looks for the DNS records right away instead of waiting for the hourly check, and asks the certificate authority to validate again. Calls within 30 seconds of the last check answer that check.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
domain_id = 'domain_id_example' # String | The custom domain's id.

begin
  # Check a custom domain's DNS records now
  result = api_instance.verify_connect_custom_domain(domain_id)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->verify_connect_custom_domain: #{e}"
end
```

#### Using the verify_connect_custom_domain_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateConnectCustomDomain201Response>, Integer, Hash)> verify_connect_custom_domain_with_http_info(domain_id)

```ruby
begin
  # Check a custom domain's DNS records now
  data, status_code, headers = api_instance.verify_connect_custom_domain_with_http_info(domain_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateConnectCustomDomain201Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->verify_connect_custom_domain_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **domain_id** | **String** | The custom domain&#39;s id. |  |

### Return type

[**CreateConnectCustomDomain201Response**](CreateConnectCustomDomain201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## verify_org_connection

> <CreateGoogleOrgConnection201Response> verify_org_connection(org_connection_id, opts)

Verify an organization connection

Checks the administrator's grant and activates the connection.  Google: the domain's TXT record and a token for `email` with every delegated scope. Microsoft: a tenant token carrying every application permission the areas need.  `409` `org_grant_incomplete` says what is still missing. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
org_connection_id = 'org_connection_id_example' # String | 
opts = {
  verify_org_connection_request: Zernio::VerifyOrgConnectionRequest.new # VerifyOrgConnectionRequest | 
}

begin
  # Verify an organization connection
  result = api_instance.verify_org_connection(org_connection_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->verify_org_connection: #{e}"
end
```

#### Using the verify_org_connection_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateGoogleOrgConnection201Response>, Integer, Hash)> verify_org_connection_with_http_info(org_connection_id, opts)

```ruby
begin
  # Verify an organization connection
  data, status_code, headers = api_instance.verify_org_connection_with_http_info(org_connection_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateGoogleOrgConnection201Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->verify_org_connection_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **org_connection_id** | **String** |  |  |
| **verify_org_connection_request** | [**VerifyOrgConnectionRequest**](VerifyOrgConnectionRequest.md) |  | [optional] |

### Return type

[**CreateGoogleOrgConnection201Response**](CreateGoogleOrgConnection201Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## vote_reddit_thing

> <UpdateYoutubeDefaultPlaylist200Response> vote_reddit_thing(account_id, vote_reddit_thing_request)

Vote on a Reddit post or comment

Temporarily unavailable: Reddit has blocked third-party apps from its API, so this endpoint returns 503 `PLATFORM_DISABLED` until Reddit restores access. Reddit Ads is not affected.  Cast, change, or clear the connected account's vote on a Reddit post or comment.  ### Reddit requires that votes be cast by humans  Reddit's API terms permit a client to proxy a human's action one-for-one, and prohibit a bot from deciding how to vote or from amplifying a human's vote.  Call this endpoint only in direct response to an explicit action by the account owner. Automated or agent-decided voting is vote manipulation and puts API access at risk. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::ConnectApi.new
account_id = 'account_id_example' # String | The ID of the Reddit account casting the vote
vote_reddit_thing_request = Zernio::VoteRedditThingRequest.new({thing_id: 't3_abc123', direction: 1}) # VoteRedditThingRequest | 

begin
  # Vote on a Reddit post or comment
  result = api_instance.vote_reddit_thing(account_id, vote_reddit_thing_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->vote_reddit_thing: #{e}"
end
```

#### Using the vote_reddit_thing_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateYoutubeDefaultPlaylist200Response>, Integer, Hash)> vote_reddit_thing_with_http_info(account_id, vote_reddit_thing_request)

```ruby
begin
  # Vote on a Reddit post or comment
  data, status_code, headers = api_instance.vote_reddit_thing_with_http_info(account_id, vote_reddit_thing_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateYoutubeDefaultPlaylist200Response>
rescue Zernio::ApiError => e
  puts "Error when calling ConnectApi->vote_reddit_thing_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | The ID of the Reddit account casting the vote |  |
| **vote_reddit_thing_request** | [**VoteRedditThingRequest**](VoteRedditThingRequest.md) |  |  |

### Return type

[**UpdateYoutubeDefaultPlaylist200Response**](UpdateYoutubeDefaultPlaylist200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

