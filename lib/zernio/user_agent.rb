require 'zernio-sdk/api_client'
require 'zernio-sdk/version'

module Zernio
  # The generated ApiClient defaults to "OpenAPI-Generator/<version>/ruby". Hand-written
  # (lib/zernio/ is outside the generated tree) and required from lib/zernio-sdk.rb by
  # .github/workflows/generate.yml, so the override survives regeneration.
  module SdkUserAgent
    def self.user_agent
      "zernio-ruby/#{Zernio::VERSION}"
    end

    def initialize(*)
      super
      self.user_agent = SdkUserAgent.user_agent
    end
  end

  ApiClient.prepend(SdkUserAgent)
end
