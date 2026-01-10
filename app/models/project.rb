class Project < ApplicationRecord
  has_many :issues
  validates :name, presence: true, uniqueness: { case_sensitive: false }

  scope :with_open_issue_count, -> {
    left_joins(:issues)
      .where.not(issues: { status: "closed" })
      .group("projects.id")
      .select("projects.*, COUNT(issues.id) AS open_issues_count")
  }

  scope :ordered_by_open_issue_count, -> {
    with_open_issue_count
      .order("open_issues_count DESC, projects.name ASC")
  }
end
