# frozen_string_literal: true

FactoryBot.define do
  factory :order do
    transient do
      items { [] }
    end

    initialize_with { new(items) }

    # Basket 1: 2 books, 1 music CD, 1 chocolate bar
    trait :basket_1 do
      items do
        [
          build(:item, :book, count: 2),
          build(:item, :music_cd),
          build(:item, :chocolate)
        ]
      end
    end

    # Basket 2: 1 imported chocolates, 1 imported perfume
    trait :basket_2 do
      items do
        [
          build(:imported_chocolates),
          build(:imported_perfume, price: BigDecimal('47.50'))
        ]
      end
    end

    # Basket 3: Mixed imported and domestic items
    trait :basket_3 do
      items do
        [
          build(:imported_perfume, price: BigDecimal('27.99')),
          build(:perfume_item),
          build(:headache_pills_item),
          build(:imported_chocolates, count: 3, description: 'boxes of chocolates', price: BigDecimal('11.25'))
        ]
      end
    end

    trait :empty do
      items { [] }
    end

    # Predefined order factories
    factory :basket_1_order, traits: [:basket_1]
    factory :basket_2_order, traits: [:basket_2]
    factory :basket_3_order, traits: [:basket_3]
    factory :empty_order, traits: [:empty]
  end
end
