require "test_helper"

class CartsControllerTest < ActionController::TestCase
  tests CartsController

  test "should get show" do
    cart = carts(:one)
    get :show, params: { id: cart.id }
    assert_response :success
  end

  test "should get destroy" do
    cart = carts(:one)
    session[:cart_id] = cart.id
    delete :destroy, params: { id: cart.id }
    assert_not Cart.exists?(cart.id)
    assert_redirected_to root_path
  end
end
