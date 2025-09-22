class CreateCoachApplications < ActiveRecord::Migration[8.0]
  def change
    create_table :coach_applications do |t|
      t.references :user, null: false, foreign_key: true
      t.text :message
      t.string :status

      t.timestamps
    end
  end
end
