require_relative 'support'

RSpec.describe ZernioV2::Pagination do
  page_pagination = Struct.new(:next_cursor, :has_more)
  page = Struct.new(:data, :pagination)

  it 'follows nextCursor while hasMore is true' do
    pages = {
      nil => page.new([1, 2], page_pagination.new('c2', true)),
      'c2' => page.new([3], page_pagination.new(nil, false))
    }
    cursors = []
    items = described_class.items { |cursor| cursors << cursor; pages.fetch(cursor) }.to_a

    expect(items).to eq([1, 2, 3])
    expect(cursors).to eq([nil, 'c2'])
  end

  it 'stops when the api answers the cursor it was sent' do
    calls = 0
    items = described_class.items { |_cursor| calls += 1; page.new([calls], page_pagination.new('same', true)) }.to_a

    expect(items).to eq([1, 2])
    expect(calls).to eq(2)
  end

  it 'stops when the api answers a cursor it already sent' do
    pages = {
      nil => page.new([1], page_pagination.new('a', true)),
      'a' => page.new([2], page_pagination.new('b', true)),
      'b' => page.new([3], page_pagination.new('a', true))
    }
    items = described_class.items { |cursor| pages.fetch(cursor) }.to_a

    expect(items).to eq([1, 2, 3])
  end

  it 'reads lazily' do
    calls = 0
    first = described_class.items { |_cursor| calls += 1; page.new([calls], page_pagination.new("c#{calls}", true)) }.first

    expect(first).to eq(1)
    expect(calls).to eq(1)
  end
end
