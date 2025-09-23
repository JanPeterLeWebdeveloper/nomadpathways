class CreateNomadApprentices < ActiveRecord::Migration[8.0]
  def change
    create_table :nomad_apprentices do |t|
      t.references :user, null: false, foreign_key: true
      t.references :nomad_coach, null: false, foreign_key: true
      t.integer :progress

      t.timestamps
    end
  end
end
