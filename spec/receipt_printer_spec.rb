# frozen_string_literal: true

require_relative 'spec_helper'

RSpec.describe ReceiptPrinter do
  let(:printer) { ReceiptPrinter.new }

  def capture_output(order)
    output = StringIO.new
    $stdout = output
    printer.print(order)
    $stdout = STDOUT
    output.string
  end

  describe '#print' do
    it 'prints item lines with count, description, and total price' do
      order = build(:order, items: [
        build(:item, :book, count: 2, price: BigDecimal('12.49'))
      ])
      output = capture_output(order)

      expect(output).to include('2 book: 24.98')
    end

    it 'prints sales taxes line and a total line' do
      order = build(:order, items: [
        build(:item, :music_cd)
      ])
      output = capture_output(order)

      expect(output).to include('Sales Taxes: 1.50', 'Total: 16.49')
    end

    describe 'basket 1 receipt' do
      let(:order) do
        # Basket 1: 2 books, 1 music CD, 1 chocolate bar
        build(:basket_1_order)
      end

      it 'prints correct receipt' do
        output = capture_output(order)

        expect(output).to include(
          '2 book: 24.98',
          '1 music CD: 16.49',
          '1 chocolate bar: 0.85',
          'Sales Taxes: 1.50',
          'Total: 42.32'
        )
      end
    end

    describe 'basket 2 receipt' do
      let(:order) do
        build(:basket_2_order)
      end

      it 'prints correct receipt' do
        output = capture_output(order)

        expect(output).to include(
          '1 box of chocolates: 10.50',
          '1 bottle of perfume: 54.65',
          'Sales Taxes: 7.65',
          'Total: 65.15'
        )
      end
    end

    describe 'basket 3 receipt' do
      let(:order) do
        build(:basket_3_order)
      end

      it 'prints correct receipt' do
        output = capture_output(order)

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

    it 'formats prices with 2 decimal places' do
      order = build(:order, items: [
        build(:item, :book, price: BigDecimal('10.00'))
      ])
      output = capture_output(order)

      expect(output).to include(
        '10.00',
        'Sales Taxes: 0.00',
        'Total: 10.00'
      )
    end
  end
end
