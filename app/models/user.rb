class User < ApplicationRecord
  has_secure_password  # Enables password authentication
  validates :email, presence: true, uniqueness: true
end
