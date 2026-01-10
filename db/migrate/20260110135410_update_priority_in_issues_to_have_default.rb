class UpdatePriorityInIssuesToHaveDefault < ActiveRecord::Migration[8.0]
  def change
    change_column_default :issues, :priority, 2
  end
end
