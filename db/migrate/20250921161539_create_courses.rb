class CreateCourses < ActiveRecord::Migration[8.0]
  def change
    create_table :courses do |t|
      t.string :title
      t.string :slug
      t.text :description
      t.string :category
      t.string :difficulty
      t.boolean :published

      t.timestamps
    end
  end
end
