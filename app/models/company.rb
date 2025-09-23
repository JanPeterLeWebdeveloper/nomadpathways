class Company < ApplicationRecord
  has_many :jobs, dependent: :destroy

  validates :name, :website, presence: true
end
