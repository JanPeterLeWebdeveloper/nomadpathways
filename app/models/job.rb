class Job < ApplicationRecord
  belongs_to :course
  belongs_to :company

  validates :title, :description, presence: true
end
