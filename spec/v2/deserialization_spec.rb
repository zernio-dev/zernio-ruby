require_relative 'support'

RSpec.describe 'ZernioV2 list deserialization' do
  account_page = {
    data: [
      {
        id: '69ca62446cb7b8cf4cb13603',
        platform: 'facebook',
        profileId: '69ca62446cb7b8cf4cb13600',
        platformUserId: '1234567890',
        username: 'acme',
        displayName: 'Acme',
        profilePicture: 'https://example.com/acme.png',
        profileUrl: 'https://facebook.com/acme',
        status: 'connected',
        parkedAt: nil,
        platformStatus: 'active',
        parentAccountId: nil,
        isActive: true,
        needsReconnection: false,
        tokenExpiresAt: nil,
        isEnabled: true,
        managedByZernio: false,
        requestedScopeAreas: nil,
        oauthAppId: nil,
        rateLimitedUntil: nil,
        messagingRestriction: nil,
        createdAt: '2026-03-30T11:45:08.781Z',
        updatedAt: '2026-04-10T09:55:19.170Z'
      }
    ],
    pagination: { nextCursor: 'cursor_2', hasMore: true }
  }.to_json

  it 'reads a list page into models with its cursor' do
    stub_v2(body: account_page)
    page = v2_client.accounts.list_accounts(limit: 1)

    expect(page.data.first).to be_a(ZernioV2::Account)
    expect(page.data.first.id).to eq('69ca62446cb7b8cf4cb13603')
    expect(page.data.first.platform).to eq('facebook')
    expect(page.pagination.next_cursor).to eq('cursor_2')
    expect(page.pagination.has_more).to be(true)
  end
end
