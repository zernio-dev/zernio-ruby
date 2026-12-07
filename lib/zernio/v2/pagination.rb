module ZernioV2
  module Pagination
    def self.items(&fetch_page)
      raise ::ArgumentError, 'pass a block that fetches one page for a cursor' unless fetch_page

      ::Enumerator.new do |yielder|
        cursor = nil
        seen_cursors = {}
        loop do
          page = fetch_page.call(cursor)
          Array(page.data).each { |item| yielder << item }
          next_cursor = next_cursor_of(page: page, seen_cursors: seen_cursors)
          break if next_cursor.nil?

          seen_cursors[next_cursor] = true
          cursor = next_cursor
        end
      end
    end

    def self.next_cursor_of(page:, seen_cursors:)
      pagination = page.pagination
      return nil unless pagination&.has_more

      next_cursor = pagination.next_cursor
      return nil if next_cursor.nil? || next_cursor.empty? || seen_cursors.key?(next_cursor)

      next_cursor
    end

    private_class_method :next_cursor_of
  end
end
