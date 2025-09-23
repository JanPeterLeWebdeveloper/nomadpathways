class NomadApprentice < ApplicationRecord
  belongs_to :user
  belongs_to :nomad_coach

  validates :progress, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 100 }
end
