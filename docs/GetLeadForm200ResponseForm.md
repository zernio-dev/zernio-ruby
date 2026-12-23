# Zernio::GetLeadForm200ResponseForm

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | [**LinkedInLeadFormId**](LinkedInLeadFormId.md) |  |  |
| **name** | **String** |  |  |
| **status** | **String** | One of ACTIVE, ARCHIVED, DELETED or DRAFT. | [optional] |
| **locale** | **String** |  | [optional] |
| **created_time** | **Time** |  | [optional] |
| **page_id** | **String** | Owning Facebook Page. A form on any other Page is a 404, whether read or archived. | [optional] |
| **leads_count** | **Integer** |  | [optional] |
| **organic_leads_count** | **Integer** |  | [optional] |
| **expired_leads_count** | **Integer** | Leads Meta has aged out of the retention window. | [optional] |
| **privacy_policy** | [**MetaLeadFormPrivacyPolicy**](MetaLeadFormPrivacyPolicy.md) |  | [optional] |
| **custom_disclaimer** | **Object** | Only when &#x60;fields&#x60; asks for it by this name. The default answer has it inside &#x60;legal_content&#x60;. | [optional] |
| **privacy_policy_url** | **String** |  | [optional] |
| **follow_up_action_url** | **String** |  | [optional] |
| **follow_up_action_text** | **String** |  | [optional] |
| **question_page_custom_headline** | **String** |  | [optional] |
| **is_optimized_for_quality** | **Boolean** |  | [optional] |
| **block_display_for_non_targeted_viewer** | **Boolean** |  | [optional] |
| **allow_organic_lead** | **Boolean** | Whether the form can also be submitted from an organic Page post. | [optional] |
| **tracking_parameters** | [**Array&lt;BoostPostRequestTrackingUrlTagsInner&gt;**](BoostPostRequestTrackingUrlTagsInner.md) | Custom key/value pairs attached to every lead of this form. | [optional] |
| **legal_content** | [**MetaLeadFormLegalContent**](MetaLeadFormLegalContent.md) |  | [optional] |
| **context_card** | [**MetaLeadFormContextCard**](MetaLeadFormContextCard.md) |  | [optional] |
| **thank_you_page** | [**MetaLeadFormThankYouPage**](MetaLeadFormThankYouPage.md) |  | [optional] |
| **questions** | [**Array&lt;MetaLeadFormQuestionsInner&gt;**](MetaLeadFormQuestionsInner.md) |  | [optional] |
| **owner** | [**LinkedInLeadFormOwner**](LinkedInLeadFormOwner.md) |  |  |
| **state** | **String** | One of DRAFT, PUBLISHED or ARCHIVED. |  |
| **version_tag** | **String** |  | [optional] |
| **creation_locale** | [**LinkedInLeadFormPlatformDataLocale**](LinkedInLeadFormPlatformDataLocale.md) |  | [optional] |
| **content** | **Object** | The form&#39;s questions, legal disclaimer and post-submission page, in LinkedIn&#39;s shape. | [optional] |
| **hidden_fields** | **Array&lt;Object&gt;** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetLeadForm200ResponseForm.new(
  id: null,
  name: null,
  status: null,
  locale: en_US,
  created_time: null,
  page_id: null,
  leads_count: null,
  organic_leads_count: null,
  expired_leads_count: null,
  privacy_policy: null,
  custom_disclaimer: null,
  privacy_policy_url: null,
  follow_up_action_url: null,
  follow_up_action_text: null,
  question_page_custom_headline: null,
  is_optimized_for_quality: null,
  block_display_for_non_targeted_viewer: null,
  allow_organic_lead: null,
  tracking_parameters: null,
  legal_content: null,
  context_card: null,
  thank_you_page: null,
  questions: null,
  owner: null,
  state: null,
  version_tag: null,
  creation_locale: null,
  content: null,
  hidden_fields: null
)
```

