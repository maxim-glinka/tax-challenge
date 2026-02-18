# frozen_string_literal: true

require_relative 'spec_helper'

# Define the pattern for testing input parsing
ITEM_PATTERN = /^(?<count>\d+)\s+(?<imported>imported\s+)?(?<description>.+?)\s+at\s+(?<price>\d+(?:\.\d{2})?)$/

module ConsoleInput
  def self.read_items_from_console(input)
    input.strip.split("\n").map { |line| parse_item(line) }.compact
  end
end

RSpec.describe 'End-to-End Shopping Cart' do
  let(:receipt_printer) { ReceiptPrinter.new }

  def parse_input(input)
    ConsoleInput.read_items_from_console(input)
  end

  def capture_receipt(order)
    output = StringIO.new
    $stdout = output
    receipt_printer.print(order)
    $stdout = STDOUT
    output.string
  end

  describe 'Basket 1: Books, Music CD, and Chocolate' do
    let(:input) do
      <<~INPUT
        2 book at 12.49
        1 music CD at 14.99
        1 chocolate bar at 0.85
      INPUT
    end

    let(:items) { parse_input(input) }
    let(:order) { Order.new(items) }
    let(:basket_1_order) { build(:basket_1_order) }

    it 'parses all items correctly' do
      expect(items.length).to eq(3)
      expect(items).to eq(basket_1_order.items)
    end

    it 'calculates correct totals' do
      expect(order.total_tax).to eq(BigDecimal('1.50'))
      expect(order.total_price_with_tax).to eq(BigDecimal('42.32'))
    end

    it 'produces correct receipt output' do
      output = capture_receipt(order)

      expect(output).to include(
        '2 book: 24.98',
        '1 music CD: 16.49',
        '1 chocolate bar: 0.85',
        'Sales Taxes: 1.50',
        'Total: 42.32'
      )
    end
  end

  describe 'Basket 2: Imported Chocolates and Perfume' do
    let(:input) do
      <<~INPUT
        1 imported box of chocolates at 10.00
        1 imported bottle of perfume at 47.50
      INPUT
    end

    let(:items) { parse_input(input) }
    let(:order) { Order.new(items) }
    let(:basket_2_order) { build(:basket_2_order) }

    it 'parses all items correctly' do
      expect(items.length).to eq(2)
      expect(items).to eq(basket_2_order.items)
    end

    it 'calculates correct totals' do
      expect(order.total_tax).to eq(BigDecimal('7.65'))
      expect(order.total_price_with_tax).to eq(BigDecimal('65.15'))
    end

    it 'produces correct receipt output' do
      output = capture_receipt(order)

      expect(output).to include(
        '1 box of chocolates: 10.50',
        '1 bottle of perfume: 54.65',
        'Sales Taxes: 7.65',
        'Total: 65.15'
      )
    end
  end

  describe 'Basket 3: Mixed Imported and Domestic Items' do
    let(:input) do
      <<~INPUT
        1 imported bottle of perfume at 27.99
        1 bottle of perfume at 18.99
        1 packet of headache pills at 9.75
        3 imported boxes of chocolates at 11.25
      INPUT
    end

    let(:items) { parse_input(input) }
    let(:order) { Order.new(items) }
    let(:basket_3_order) { build(:basket_3_order) }

    it 'parses all items correctly' do
      expect(items.length).to eq(4)
      expect(items).to eq(basket_3_order.items)
    end

    it 'calculates correct totals' do
      expect(order.total_tax).to eq(BigDecimal('7.90'))
      expect(order.total_price_with_tax).to eq(BigDecimal('98.38'))
    end

    it 'produces correct receipt output' do
      output = capture_receipt(order)

      expect(output).to include(
        '1 bottle of perfume: 32.19',
        '1 bottle of perfume: 20.89',
        '1 packet of headache pills: 9.75',
        '3 boxes of chocolates: 35.55',
        'Sales Taxes: 7.90',
        'Total: 98.38'
      )
    end
  end

  describe 'Input Parsing Edge Cases' do
    it 'parses items with "imported" in middle of description' do
      item = ConsoleInput.parse_item('1 imported bottle of perfume at 27.99')
      expect(item.imported?).to be true
      expect(item.description).to eq('bottle of perfume')
    end

    it 'parses items without "imported"' do
      item = ConsoleInput.parse_item('1 bottle of perfume at 18.99')
      expect(item.imported?).to be false
      expect(item.description).to eq('bottle of perfume')
    end

    it 'parses items with multiple word descriptions' do
      item = ConsoleInput.parse_item('1 packet of headache pills at 9.75')
      expect(item.description).to eq('packet of headache pills')
    end

    it 'handles quantity greater than 1' do
      item = ConsoleInput.parse_item('3 imported boxes of chocolates at 11.25')
      expect(item.count).to eq(3)
    end

    it 'raises error for empty lines' do
      expect { ConsoleInput.parse_item('') }.to raise_error(EmptyInputError)
      expect { ConsoleInput.parse_item(nil) }.to raise_error(EmptyInputError)
    end

    it 'returns nil for invalid format' do
      expect { ConsoleInput.parse_item('invalid line') }.to raise_error(InvalidFormatError)
      expect { ConsoleInput.parse_item('1 book') }.to raise_error(InvalidFormatError)
      expect { ConsoleInput.parse_item('-1 bottle of perfume at 18.99') }.to raise_error(InvalidFormatError)
      expect { ConsoleInput.parse_item('-1 bottle of perfume at -18.99') }.to raise_error(InvalidFormatError)
      expect { ConsoleInput.parse_item('1 bottle of perfume at -18.99') }.to raise_error(InvalidFormatError)
      expect { ConsoleInput.parse_item('book at 10.00') }.to raise_error(InvalidFormatError)
    end
  end
end
