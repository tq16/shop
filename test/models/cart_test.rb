require "test_helper"

class CartTest < ActiveSupport::TestCase
  test "total_price sums line items" do
    cart = carts(:one)
    assert_equal cart.line_items.sum { |li| li.total_price }, cart.total_price
  end
end
