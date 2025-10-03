class ProductsController < ApplicationController
  before_action :authorize_request 

  def index 
    products = Product.all
    products = policy_scope(Product)
     render json: products
  end

  def create 
    product = Product.new( 
      product_name: params[:product_name],
      weight: params[:weight],
      price: params[:price]
    )
    if product.save
      render json: product
    else 
      render json:product.errors, status: :unprocessable_entity
    end
  end
end

