class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_one_attached :avatar

  # Rails 8 enum syntax: first arg name, second the mapping, then options
  enum :role, { nomadapprentice: 0, nomadcoach: 1, admin: 2 }, prefix: true
end
