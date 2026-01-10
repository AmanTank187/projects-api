class CreateIssues < ActiveRecord::Migration[8.0]
  def change
    create_table :issues do |t|
      t.references :project, null: false, foreign_key: true
      t.string :title, null: false
      t.string :status, null: false
      t.integer :priority, null: false
      t.references :assignee, foreign_key: { to_table: :users }
      t.datetime :closed_at

      t.timestamps
    end
  end
end
