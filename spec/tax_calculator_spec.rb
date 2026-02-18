# frozen_string_literal: true

require_relative 'spec_helper'

RSpec.describe TaxCalculator do
  let(:calculator) { TaxCalculator.new }

  describe '#calculate_tax' do
    describe 'basic sales tax (10%)' do
      it 'applies 10% tax to non-exempt items' do
        item = build(:item, :music_cd)
        # 14.99 * 0.10 = 1.499, rounded up to 1.50
        expect(calculator.calculate_tax(item)).to eq(BigDecimal('1.50'))
      end

      it 'doesn`t apply 10% tax to exempt items' do
        item = build(:item, :chocolates, price: BigDecimal('18.99'))
        # 18.99 * 0.10 = 1.899, rounded up to 1.90
        expect(calculator.calculate_tax(item)).to eq(BigDecimal('0'))
      end
    end

    describe 'import duty (5%)' do
      it 'applies 5% import duty to imported exempt items' do
        item = build(:item, :imported, :chocolates)
        # 10.00 * 0.05 = 0.50
        expect(calculator.calculate_tax(item)).to eq(BigDecimal('0.50'))
      end

      it 'applies 15% total tax to imported non-exempt items (10% basic + 5% import)' do
        item = build(:item, :imported, :perfume, price: BigDecimal('47.50'))
        # 47.50 * 0.15 = 7.125, rounded up to 7.15
        expect(calculator.calculate_tax(item)).to eq(BigDecimal('7.15'))
      end
    end

    describe 'rounding rules' do
      it 'rounds up 1.499 to 1.50' do
        item = build(:item, :music_cd)
        expect(calculator.calculate_tax(item)).to eq(BigDecimal('1.50'))
      end

      it 'rounds up 7.125 to 7.15' do
        item = build(:item, :imported, :perfume, price: BigDecimal('47.50'))
        expect(calculator.calculate_tax(item)).to eq(BigDecimal('7.15'))
      end

      it 'rounds up 4.1985 to 4.20' do
        item = build(:item, :imported, :perfume, price: BigDecimal('27.99'))
        expect(calculator.calculate_tax(item)).to eq(BigDecimal('4.20'))
      end

      it 'does not round when already at 0.05 boundary' do
        item = build(:item, :imported, :chocolates)
        expect(calculator.calculate_tax(item)).to eq(BigDecimal('0.50'))
      end
    end

    describe 'quantity handling' do
      it 'multiplies rounded tax by quantity' do
        # Per unit: 11.25 * 0.05 = 0.5625, rounded to 0.60
        # Total: 0.60 * 3 = 1.80
        item = build(:item, :imported, :chocolates, count: 3, description: 'boxes of chocolates', price: BigDecimal('11.25'))
        expect(calculator.calculate_tax(item)).to eq(BigDecimal('1.80'))
      end
    end
  end

  describe '#item_total_price_with_tax' do
    it 'calculates total for exempt item' do
      item = build(:item, :book, count: 2)
      # Price: 12.49 * 2 = 24.98, Tax: 0
      expect(calculator.item_total_price_with_tax(item)).to eq(BigDecimal('24.98'))
    end

    it 'calculates total for taxed item' do
      item = build(:item, :music_cd)
      # Price: 14.99, Tax: 1.50, Total: 16.49
      expect(calculator.item_total_price_with_tax(item)).to eq(BigDecimal('16.49'))
    end

    it 'calculates total for imported exempt item' do
      item = build(:item, :imported, :chocolates)
      # Price: 10.00, Tax: 0.50, Total: 10.50
      expect(calculator.item_total_price_with_tax(item)).to eq(BigDecimal('10.50'))
    end

    it 'calculates total for imported non-exempt item' do
      item = build(:item, :imported, :perfume, price: BigDecimal('47.50'))
      # Price: 47.50, Tax: 7.15, Total: 54.65
      expect(calculator.item_total_price_with_tax(item)).to eq(BigDecimal('54.65'))
    end

    it 'calculates total for multiple quantities' do
      item = build(:item, :imported, :chocolates, count: 3, description: 'boxes of chocolates', price: BigDecimal('11.25'))
      # Price: 11.25 * 3 = 33.75, Tax: 1.80, Total: 35.55
      expect(calculator.item_total_price_with_tax(item)).to eq(BigDecimal('35.55'))
    end
  end
end
