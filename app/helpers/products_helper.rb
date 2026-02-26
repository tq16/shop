module ProductsHelper
  def product_author(product)
    product.user.name
  end

  def can_edit_product?(product)
    user_signed_in? && product.user == current_user
  end

  def product_image_or_default(product, size = :thumb)
    return product.image_url(size) if product.image?

    case product.brand
    when "Lenovo"
      "computer.jpg"
    when "Ferrari"
      "ferrari.jpeg"
    when "Opel"
      "opel.jpeg"
    when "Fossil"
      "fossil.jpg"
    else
      "noAvailabeImage.png"
    end
  end
end
