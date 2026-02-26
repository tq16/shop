require "test_helper"

class LineItemTest < ActiveSupport::TestCase
  test "total_price multiplies quantity by product price" do
    item = line_items(:one)
    assert_equal item.product.price * item.quantity, item.total_price
  end
end
