class LineItemsController < ApplicationController
  def create
    product = Product.find(params[:product_id])
    line_item = @cart.line_items.find_by(product_id: product.id)

    if line_item
      line_item.quantity += 1
    else
      line_item = @cart.line_items.build(product: product, quantity: 1)
    end

    if line_item.save
      redirect_to cart_path(@cart), notice: "Added to your cart"
    else
      redirect_to product, alert: "Unable to add item"
    end
  end

  def destroy
    line_item = @cart.line_items.find(params[:id])
    line_item.destroy
    redirect_to cart_path(@cart), notice: "Removed from your cart"
  end
end
