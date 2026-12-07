require_relative 'support'

RSpec.describe 'ZernioV2 against production', if: ENV['ZERNIO_V2_API_KEY'] do
  let(:client) do
    ZernioV2::Client.new(api_key: ENV.fetch('ZERNIO_V2_API_KEY'), base_url: ENV.fetch('ZERNIO_V2_BASE_URL', ZernioV2::Client::DEFAULT_BASE_URL))
  end

  it 'lists accounts with limit 2' do
    page = client.accounts.list_accounts(limit: 2)

    expect(page.data.length).to be <= 2
    expect([true, false]).to include(page.pagination.has_more)
  end

  it 'walks two cursor pages without overlap' do
    first = client.accounts.list_accounts(limit: 2)
    skip 'the key reaches fewer than three accounts' unless first.pagination.has_more

    second = client.accounts.list_accounts(limit: 2, cursor: first.pagination.next_cursor)
    first_ids = first.data.map(&:id)
    second_ids = second.data.map(&:id)

    expect(second_ids).not_to be_empty
    expect(first_ids & second_ids).to be_empty
  end

  it 'iterates accounts across pages with each_item' do
    ids = client.each_item { |cursor| client.accounts.list_accounts(limit: 1, cursor: cursor) }.first(3).map(&:id)

    expect(ids.uniq).to eq(ids)
  end

  it 'answers an unknown query field with a typed 400 carrying a request id' do
    expect { client.accounts.list_accounts(limit: 2, query_params: { 'notARealField' => 'x' }) }
      .to raise_error(ZernioV2::ZernioV2Error) { |error|
        expect(error.status).to eq(400)
        expect(error.code).to be_a(String)
        expect(error.request_id).to be_a(String)
      }
  end
end
