class CreateBookings < ActiveRecord::Migration[8.0]
  def change
    create_table :bookings do |t|
      t.references :user, null: false, foreign_key: true
      t.references :coach_profile, null: false, foreign_key: true
      t.datetime :start_at
      t.datetime :end_at
      t.string :status
      t.integer :price_cents
      t.text :notes

      t.timestamps
    end
  end
end
