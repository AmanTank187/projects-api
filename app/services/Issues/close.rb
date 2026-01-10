module Issues
  class Close
    Result = Struct.new(:success?, :issue, :errors)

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
      Result.new(true, @issue, nil)
    rescue ActiveRecord::RecordInvalid => e
      Result.new(false, @issue, e.record.errors.full_messages)
    end
  end
end
