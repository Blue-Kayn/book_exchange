require 'rails_helper'
RSpec.configure do |config|
  config.expect_with :rspec do |c| c.syntax = :expect end
  config.use_transactional_fixtures = true
end
