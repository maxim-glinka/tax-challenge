# frozen_string_literal: true
require "bigdecimal"
require_relative './tax_calculator'

class Order
  attr_reader :items, :tax_calculator

  def initialize(items, tax_calculator: TaxCalculator.new)
    @items = items.dup.freeze
    @tax_calculator = tax_calculator
  end

  def total_tax
    items.sum(BigDecimal("0")) { |item| tax_calculator.calculate_tax(item) }
  end

  def total_price_with_tax
    items.sum(BigDecimal("0")) { |item| tax_calculator.item_total_price_with_tax(item) }
  end
end
