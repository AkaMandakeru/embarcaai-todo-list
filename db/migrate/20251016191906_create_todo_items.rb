class CreateTodoItems < ActiveRecord::Migration[8.0]
  def change
    create_table :todo_items do |t|
      t.string :title, null: false
      t.text :description
      t.integer :status, default: 0
      t.date :finished_at
      t.integer :user_id, index: true

      t.timestamps
    end
  end
end
