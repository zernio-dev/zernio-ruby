require 'zernio/v2'

module ZernioV2SpecSupport
  BASE_URL = 'https://api.example.test/v2'.freeze

  def v2_client
    ZernioV2::Client.new(api_key: 'sk_test_key', base_url: BASE_URL)
  end

  def stub_v2(code: 200, body: '', headers: {})
    requests = []
    Typhoeus.stub(/api\.example\.test/) do |request|
      requests << request
      Typhoeus::Response.new(code: code, body: body, headers: { 'Content-Type' => 'application/json' }.merge(headers))
    end
    requests
  end

  def header_of(request, name)
    request.options[:headers].find { |key, _value| key.to_s.casecmp?(name) }&.last
  end
end

RSpec.configure do |config|
  config.include ZernioV2SpecSupport
  config.after { Typhoeus::Expectation.clear }
end
