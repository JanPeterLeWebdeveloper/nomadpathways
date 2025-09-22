class CreateLessons < ActiveRecord::Migration[8.0]
  def change
    create_table :lessons do |t|
      t.references :course_module, null: false, foreign_key: true
      t.string :title
      t.text :content
      t.integer :duration_minutes
      t.integer :position

      t.timestamps
    end
  end
end
