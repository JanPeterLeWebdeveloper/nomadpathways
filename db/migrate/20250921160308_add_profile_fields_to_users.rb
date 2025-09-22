class AddProfileFieldsToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :role, :integer
    add_column :users, :username, :string
    add_column :users, :bio, :text
    add_column :users, :language, :string
    add_column :users, :hours_completed, :integer
  end
end
