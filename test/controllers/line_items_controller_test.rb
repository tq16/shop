require "test_helper"

class LineItemsControllerTest < ActionController::TestCase
  tests LineItemsController

  test "should create line item" do
    assert_difference("LineItem.count", 1) do
      post :create, params: { product_id: products(:one).id }
    end
    assert_redirected_to cart_path(Cart.last)
  end

  test "should destroy line item" do
    item = line_items(:one)
    session[:cart_id] = item.cart_id
    assert_difference("LineItem.count", -1) do
      delete :destroy, params: { id: item.id }
    end
    assert_redirected_to cart_path(item.cart)
  end
end
