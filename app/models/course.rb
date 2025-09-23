class Course < ApplicationRecord
  has_many :jobs, dependent: :destroy
  has_many :user_progresses, dependent: :destroy
  has_many :users, through: :user_progresses

  validates :title, :description, :level, presence: true
end
