# frozen_string_literal: true
require 'bigdecimal'
require 'bigdecimal/util'

class TaxCalculator
  BASIC_TAX_RATE = BigDecimal('0.10')
  IMPORT_TAX_RATE = BigDecimal('0.05')
  ROUNDING_PRECISION = BigDecimal('0.05')

  # This is a naive implementation
  # In reall app I would suggest creating the Category model
  # and associating items with categories to determine tax exemption
  EXEMPT_KEYWORDS = %w[book chocolate food pill].freeze

  def initialize(basic_rate: BASIC_TAX_RATE, import_rate: IMPORT_TAX_RATE)
    @basic_rate = basic_rate.freeze
    @import_rate = import_rate.freeze
  end

  def calculate_tax(item)
    unit_tax = calculate_unit_tax(item)
    rounded_tax = round_up_to_nearest(unit_tax, ROUNDING_PRECISION)
    rounded_tax * item.count
  end

  def item_total_price_with_tax(item)
    (item.price * item.count) + calculate_tax(item)
  end

  private

  attr_reader :basic_rate, :import_rate

  def calculate_unit_tax(item)
    rate = applicable_tax_rate(item)
    item.price * rate
  end

  def applicable_tax_rate(item)
    rate = BigDecimal('0')
    rate += basic_rate unless exempt?(item)
    rate += import_rate if item.imported?
    rate
  end

  def exempt?(item)
    description = item.description.downcase
    EXEMPT_KEYWORDS.any? { |keyword| description.include?(keyword) }
  end

  def round_up_to_nearest(amount, precision)
    (amount / precision).ceil * precision
  end
end
