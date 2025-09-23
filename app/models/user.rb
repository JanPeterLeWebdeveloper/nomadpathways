class User < ApplicationRecord
  # Devise Module
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Rollen für User
  enum role: { nomadapprentice: 0, nomadcoach: 1, admin: 2 }

  # Avatar Upload
  has_one_attached :avatar
end
