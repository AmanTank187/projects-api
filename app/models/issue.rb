class Issue < ApplicationRecord
  belongs_to :project
  belongs_to :assignee, class_name: "User", inverse_of: :assigned_issues, optional: true

  enum :status, { open: "open", in_progress: "in_progress", closed: "closed" }, default: :open
  validates :priority, inclusion: { in: 1..3 }
end
