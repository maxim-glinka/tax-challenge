# frozen_string_literal: true
class ReceiptPrinter
  def print(order)
    order.items.each do |item|
      puts print_item(item, order.tax_calculator)
    end
    puts "Sales Taxes: #{format('%.2f', order.total_tax)}"
    puts "Total: #{format('%.2f', order.total_price_with_tax)}"
  end

  private

  def print_item(item, tax_calculator)
    calculated_price = tax_calculator.item_total_price_with_tax(item)
    "#{item.count} #{item.description}: #{format('%.2f', calculated_price)}"
  end
end
