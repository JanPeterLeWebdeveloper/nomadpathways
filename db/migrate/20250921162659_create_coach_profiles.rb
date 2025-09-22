class CreateCoachProfiles < ActiveRecord::Migration[8.0]
  def change
    create_table :coach_profiles do |t|
      t.references :user, null: false, foreign_key: true
      t.text :bio
      t.integer :hour_rate_cents
      t.boolean :approved
      t.string :calendly_url
      t.text :topics

      t.timestamps
    end
  end
end
