# frozen_string_literal: true
require "bigdecimal"
require "bigdecimal/util"
require_relative './item'
require_relative './errors'

module ConsoleInput
  extend self
  # Pattern: <count> <item description> at <price>
  ITEM_PATTERN = /^(?<count>\d+)\s+(?<imported>imported\s+)?(?<description>.+?)\s+at\s+(?<price>\d+(?:\.\d{2})?)$/

  def parse_item(line)
    raise EmptyInputError, 'Input line is empty or nil' if line.nil? || line.strip.empty?

    match = ITEM_PATTERN.match(line.strip)
    raise InvalidFormatError, "Invalid format: '#{line}'" unless match

    count = match[:count].to_i
    raise InvalidCountError, "Count must be positive: #{count}" if count <= 0

    Item.new(
      count: count,
      is_imported: !!match[:imported],
      description: match[:description],
      price: match[:price].to_d
    )
  end

  def read_items_from_console
    puts 'Enter items (empty line to finish):'

    items = []
    while (line = gets&.chomp) && !line.empty?
      begin
        items << parse_item(line)
      rescue ParseError => e
        puts "Warning: #{e.message}"
      end
    end
    items
  end
end
