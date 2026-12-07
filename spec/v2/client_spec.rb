require_relative 'support'

RSpec.describe ZernioV2::Client do
  it 'is reachable as Zernio::V2' do
    expect(Zernio::V2::Client).to be(ZernioV2::Client)
  end

  it 'defaults to the production v2 base url with a 60 second timeout' do
    config = ZernioV2::Client.new(api_key: 'sk_test_key').api_client.config

    expect(config.base_url).to eq('https://api.zernio.com/v2')
    expect(config.timeout).to eq(60)
  end

  it 'refuses a base url without scheme and host' do
    expect { ZernioV2::Client.new(api_key: 'sk_test_key', base_url: 'api.zernio.com/v2') }.to raise_error(ArgumentError)
  end

  it 'sends the bearer key and the zernio-ruby v2 user agent' do
    requests = stub_v2
    v2_client.accounts.list_accounts(limit: 2)

    expect(requests.length).to eq(1)
    expect(requests.first.base_url).to start_with('https://api.example.test/v2/accounts')
    expect(header_of(requests.first, 'Authorization')).to eq('Bearer sk_test_key')
    expect(header_of(requests.first, 'User-Agent')).to eq("zernio-ruby/#{Zernio::VERSION} (v2)")
  end

  it 'exposes one accessor per generated api class' do
    client = v2_client

    expect(client.accounts).to be_a(ZernioV2::AccountsApi)
    expect(client.whats_app).to be_a(ZernioV2::WhatsAppApi)
    expect(client.i_message).to be_a(ZernioV2::IMessageApi)
    expect(client.accounts).to be(client.accounts)
  end
end
