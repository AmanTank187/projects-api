class Issue < ApplicationRecord
  belongs_to :project
  belongs_to :assignee, class_name: "User", inverse_of: :assigned_issues, optional: true
  has_many :comments

  enum :status, { open: "open", in_progress: "in_progress", closed: "closed" }, default: :open
  enum :priority, { high: 1, medium: 2, low: 3 }, default: :medium

  before_save :set_closed_at, if: :will_save_change_to_status?

  scope :open_only, -> { where.not(status: "closed") }
  scope :high_priority, -> { where(priority: 1) }
  scope :recent_first, -> { order(created_at: :desc) }

  def set_closed_at
    self.closed_at = closed? ? Time.current : nil
  end
end
