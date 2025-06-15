class User < ApplicationRecord
  has_secure_password
  has_many :articles, dependent: :destroy

  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :name, presence: true, length: { minimum: 1 }
  validates :password, presence: true, length: { minimum: 6 }
end
