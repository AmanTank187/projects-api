class User < ApplicationRecord
  has_many :assigned_issues, class_name: "Issue", inverse_of: :assignee
  validates :email, presence: true, uniqueness: { case_sensitive: false }
end
