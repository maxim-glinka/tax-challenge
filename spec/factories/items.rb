# frozen_string_literal: true

FactoryBot.define do
  factory :item do
    count { 1 }
    is_imported { false }
    description { 'music CD' }
    price { BigDecimal('14.99') }

    initialize_with { new(**attributes) }

    # Import trait
    trait :imported do
      is_imported { true }
    end

    # EXEMPT items (no basic 10% tax)
    trait :book do
      description { 'book' }
      price { BigDecimal('12.49') }
    end

    trait :chocolate do
      description { 'chocolate bar' }
      price { BigDecimal('0.85') }
    end

    trait :chocolates do
      description { 'box of chocolates' }
      price { BigDecimal('10.00') }
    end

    trait :food do
      description { 'food item' }
      price { BigDecimal('5.00') }
    end

    trait :medical do
      description { 'medical supplies' }
      price { BigDecimal('9.75') }
    end

    trait :headache_pills do
      description { 'packet of headache pills' }
      price { BigDecimal('9.75') }
    end

    # REGULAR items (subject to 10% basic tax)
    trait :perfume do
      description { 'bottle of perfume' }
      price { BigDecimal('18.99') }
    end

    trait :music_cd do
      description { 'music CD' }
      price { BigDecimal('14.99') }
    end

    # Predefined EXEMPT item factories
    factory :book_item, traits: [:book]
    factory :headache_pills_item, traits: [:headache_pills]

    # Predefined REGULAR item factories (taxable)
    factory :perfume_item, traits: [:perfume]

    # Predefined IMPORTED item factories
    factory :imported_chocolates, traits: [:imported, :chocolates]
    factory :imported_perfume, traits: [:imported, :perfume]
  end
end
