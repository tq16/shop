ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"

class ActiveSupport::TestCase
  fixtures :all
end

class ActionController::TestCase
  include Devise::Test::ControllerHelpers
end
