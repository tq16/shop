class Product < ApplicationRecord
 
  belongs_to :user
  has_many :line_items, dependent: :destroy
  attr_accessor :brand_other, :category_other, :color_other

  mount_uploader :image, ImageUploader
  serialize :image, JSON # If you use SQLite, add this line

  validates :title, :brand, :price, :model, :category, :color, presence: true
  validates :brand_other, presence: true, if: -> { brand == "Other" }
  validates :category_other, presence: true, if: -> { category == "Other" }
  validates :color_other, presence: true, if: -> { color == "Other" }
  validates :user, presence: true
  # Set max lenght to the description, price and title 
  validates :description, length: { maximum: 1000, too_long: "%{count} characters is the maximum aloud. "}
  validates :title, length: { maximum: 140, too_long: "%{count} characters is the maximum aloud. "}
  validates :price, length: { maximum: 10 }
  validates :price, numericality: { greater_than_or_equal_to: 0 }

  # You can input more brands, colors, conditions, and categories here
  BRAND = %w{ Ferrari Opel Lenovo Fossil Other }
  COLOR = %w{ Black White Navy Blue Red Clear Satin Yellow Seafoam Other }
  CONDITION = %w{ New Excellent Mint Used Fair Poor }
  CATEGORY = %w{ Cars Clothes Computers Watches Other }

  before_validation :apply_other_fields

  private

  def apply_other_fields
    self.brand = brand_other if brand == "Other"
    self.category = category_other if category == "Other"
    self.color = color_other if color == "Other"
  end

end
