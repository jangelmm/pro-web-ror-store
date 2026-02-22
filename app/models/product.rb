# app/models/product.rb
class Product < ApplicationRecord
    has_many :subscribers, dependent: :destroy
    has_one_attached :featured_image
    has_rich_text :description

    validates :name, presence: true
    validates :inventory_count, numericality: { grater_than_or_equal_to: 0 }
end
