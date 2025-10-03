class User < ApplicationRecord
  has_secure_password 
  validates :email, uniqueness: true 
  has_many :products 
  validates :role, inclusion: { in: %w[user admin], message: "%{value} is not a valid role" }


  def admin?
    # returns true if user.role == admin
    # returns false otherwise
    return role == "admin"
  end

  def user?
    # returns true if user.role == user
    # returns false otherwise
    role == "user"
  end
end

