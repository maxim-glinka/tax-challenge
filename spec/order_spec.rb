# frozen_string_literal: true

require_relative 'spec_helper'

RSpec.describe Order do
  describe '#total_tax' do
    it 'sums tax for all items' do
      order = build(:basket_1_order)

      # book: 0, music CD: 1.50, chocolate: 0 => Total: 1.50
      expect(order.total_tax).to eq(BigDecimal('1.50'))
    end

    it 'calculates tax for imported items' do
      order = build(:basket_2_order)

      # chocolates: 0.50, perfume: 7.15 => Total: 7.65
      expect(order.total_tax).to eq(BigDecimal('7.65'))
    end

    it 'calculates tax for mixed basket' do
      order = build(:basket_3_order)

      # imported perfume: 4.20, domestic perfume: 1.90, pills: 0, chocolates: 1.80 => Total: 7.90
      expect(order.total_tax).to eq(BigDecimal('7.90'))
    end
  end

  describe '#total_price_with_tax' do
    it 'calculates total for basket 1' do
      order = build(:basket_1_order)

      expect(order.total_price_with_tax).to eq(BigDecimal('42.32'))
    end

    it 'calculates total for basket 2' do
      order = build(:basket_2_order)

      expect(order.total_price_with_tax).to eq(BigDecimal('65.15'))
    end

    it 'calculates total for basket 3' do
      order = build(:basket_3_order)

      expect(order.total_price_with_tax).to eq(BigDecimal('98.38'))
    end
  end

  describe '#items' do
    it 'returns the items in the order' do
      item = build(:book_item)
      order = build(:order, items: [item])

      expect(order.items).to eq([item])
    end
  end

  describe '#tax_calculator' do
    it 'exposes the tax calculator' do
      order = build(:empty_order)

      expect(order.tax_calculator).to be_a(TaxCalculator)
    end
  end
end
