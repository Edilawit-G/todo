class AddUserIdToTodos < ActiveRecord::Migration[8.0]
  def change
    add_reference :todos, :user, null: true, foreign_key: true
    # We allow null initially for existing todos, but we can add a validation in the model
  end
end
