#!/usr/bin/env ruby
# frozen_string_literal: true

require 'byebug'
require "bigdecimal"
require "bigdecimal/util"
require_relative 'lib/order'
require_relative 'lib/console_input'
require_relative 'lib/receipt_printer'

def main
  parsed_items = ConsoleInput.read_items_from_console
  order = Order.new(parsed_items)
  ReceiptPrinter.new.print(order)
end

main if __FILE__ == $PROGRAM_NAME
