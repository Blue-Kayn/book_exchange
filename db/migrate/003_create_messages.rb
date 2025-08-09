class CreateMessages < ActiveRecord::Migration[7.0]
  def change
    create_table :messages do |t|
      t.integer :from_user_id, null: false
      t.integer :to_user_id, null: false
      t.text :body, null: false
      t.timestamps
    end
    add_index :messages, [:from_user_id, :to_user_id]
  end
end
