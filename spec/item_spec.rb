# frozen_string_literal: true

require_relative 'spec_helper'

RSpec.describe Item do
  describe '#initialize' do
    it 'creates an item with all attributes' do
      item = build(:item, :imported, :perfume, count: 2, price: BigDecimal('27.99'))

      expect(item.count).to eq(2)
      expect(item.is_imported).to be true
      expect(item.description).to eq('bottle of perfume')
      expect(item.price).to eq(BigDecimal('27.99'))
    end
  end

  describe '#imported?' do
    it 'returns true when item is imported' do
      item = build(:imported_perfume)
      expect(item.imported?).to be true
    end

    it 'returns false when item is not imported' do
      item = build(:book_item)
      expect(item.imported?).to be false
    end
  end
end
