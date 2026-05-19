class CreateVotes < ActiveRecord::Migration[8.1]
  def change
    create_table :votes do |t|
      t.string :session_id
      t.references :option, null: false, foreign_key: true

      t.timestamps
    end

    add_index :votes, [:session_id, :option_id], unique: true
  end
end
