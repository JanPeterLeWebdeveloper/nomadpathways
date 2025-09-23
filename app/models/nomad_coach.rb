class NomadCoach < ApplicationRecord
  has_many :nomad_apprentices, dependent: :destroy

  validates :name, :bio, :hourly_rate, presence: true
end
