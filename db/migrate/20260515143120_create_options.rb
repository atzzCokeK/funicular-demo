class CreateOptions < ActiveRecord::Migration[8.1]
  def change
    create_table :options do |t|
      t.string :label
      t.integer :votes_count, default: 0, null: false
      t.references :poll, null: false, foreign_key: true

      t.timestamps
    end
  end
end
