require 'spec_helper'

RSpec.describe Zernio::ApiClient do
  after { Typhoeus::Expectation.clear }

  it 'sends the zernio-ruby user agent by default' do
    requests = []
    Typhoeus.stub(/api\.example\.test/) do |request|
      requests << request
      Typhoeus::Response.new(code: 200, body: '{}', headers: { 'Content-Type' => 'application/json' })
    end
    config = Zernio::Configuration.new.tap { |c| c.host = 'https://api.example.test' }
    Zernio::ApiClient.new(config).call_api(:GET, '/v1/accounts')

    user_agent = requests.first.options[:headers]['User-Agent']
    expect(user_agent).to start_with('zernio-ruby/')
    expect(user_agent).to eq("zernio-ruby/#{Zernio::VERSION}")
  end

  it 'keeps a user agent the caller sets' do
    client = Zernio::ApiClient.new
    client.user_agent = 'my-app/1.0'

    expect(client.default_headers['User-Agent']).to eq('my-app/1.0')
  end

  it 'is loaded by the legacy late-sdk entry point' do
    require 'late-sdk'

    expect(Late::ApiClient.default.default_headers['User-Agent']).to start_with('zernio-ruby/')
  end
end
