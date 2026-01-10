module Issues
  class Close
    def self.call(issue:, closed_by_email:)
      new(issue: issue, closed_by_email: closed_by_email).call
    end

    def initialize(issue:, closed_by_email:)
      @issue = issue
      @closed_by_email = closed_by_email
    end

    def call
      ActiveRecord::Base.transaction do
        @issue.closed!
        @issue.comments.create!(
          body: "Closed by #{@closed_by_email}",
          author_email: @closed_by_email
        )
      end
      true
    rescue ActiveRecord::RecordInvalid
      false
    end
  end
end
