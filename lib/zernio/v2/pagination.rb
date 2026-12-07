module ZernioV2
  module Pagination
    def self.items(&fetch_page)
      ::Enumerator.new do |yielder|
        cursor = nil
        loop do
          page = fetch_page.call(cursor)
          Array(page.data).each { |item| yielder << item }
          next_cursor = next_cursor_of(page: page, previous: cursor)
          break if next_cursor.nil?

          cursor = next_cursor
        end
      end
    end

    def self.next_cursor_of(page:, previous:)
      pagination = page.pagination
      return nil unless pagination&.has_more

      next_cursor = pagination.next_cursor
      return nil if next_cursor.nil? || next_cursor.empty? || next_cursor == previous

      next_cursor
    end

    private_class_method :next_cursor_of
  end
end
