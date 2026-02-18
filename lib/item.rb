# frozen_string_literal: true
Item = Data.define(:count, :is_imported, :description, :price) do
  def imported?
    is_imported
  end
end
