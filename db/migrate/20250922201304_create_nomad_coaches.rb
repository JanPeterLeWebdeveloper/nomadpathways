class CreateNomadCoaches < ActiveRecord::Migration[8.0]
  def change
    create_table :nomad_coaches do |t|
      t.string :name
      t.text :bio
      t.decimal :hourly_rate

      t.timestamps
    end
  end
end
