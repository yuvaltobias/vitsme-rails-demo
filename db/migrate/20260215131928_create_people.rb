class CreatePeople < ActiveRecord::Migration[8.1]
  def change
    create_table :people do |t|
      t.string :solid, null: false
      t.string :name
      t.string :email

      t.timestamps
    end
    add_index :people, :solid, unique: true
  end
end
