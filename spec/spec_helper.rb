# frozen_string_literal: true

require "rspec"
require "factory_bot"
require "bigdecimal"

# Require all Ruby files in lib/
Dir[File.join(__dir__, "../lib/**/*.rb")].sort.each { |file| require file }

RSpec.configure do |config|
  config.expect_with :rspec do |c|
    c.syntax = :expect
  end
  config.include FactoryBot::Syntax::Methods
end

FactoryBot.find_definitions
