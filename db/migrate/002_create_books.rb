class CreateBooks < ActiveRecord::Migration[7.0]
  def change
    create_table :books do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title, null: false
      t.string :author, null: false
      t.string :genre
      t.string :location
      t.integer :price_cents, default: 0
      t.text :description
      t.timestamps
    end
    add_index :books, :genre
  end
end
