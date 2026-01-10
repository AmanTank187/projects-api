class Comment < ApplicationRecord
  belongs_to :issue

  validates :author_email,
          presence: true,
          format: { with: URI::MailTo::EMAIL_REGEXP }
end
