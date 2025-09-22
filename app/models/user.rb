class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum role: { nomadapprentice: 0, nomadcoach: 1, admin: 2 }

  has_one_attached :avatar
end
