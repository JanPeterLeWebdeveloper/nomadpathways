class CoachProfile < ApplicationRecord
  belongs_to :user
  monetize :hour_rate_cents # if you use money-rails gem (optional)
  # fields: approved:boolean, calendly_url:string
end
