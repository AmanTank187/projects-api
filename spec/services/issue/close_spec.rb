require 'rails_helper'

RSpec.describe Issues::Close, type: :service do
  describe ".call" do
    before do
      project = Project.create!(name: "new project")
      @issue = Issue.create!(
        project: project,
        title: "new issue",
        status: "open",
        priority: 1,
      )
    end
    context "close an issue" do
      let(:call) { described_class.call(issue: @issue, closed_by_email: "test@example.com") }
      it "it sets closed_at time and status to closed" do
        call
        expect(@issue).to be_closed
        expect(@issue.closed_at).not_to be_nil
        expect(call).to eq(true)
      end

      it "creates a comment on the issue" do
        call
        close_comment = @issue.comments.find_by(body: "Closed by test@example.com")
        expect(close_comment).not_to be_nil
        expect(call).to eq(true)
      end

      it "call returns false if issue is not closed" do
        invalid_call = described_class.call(issue: @issue, closed_by_email: "invalid email")
        @issue.reload
        expect(@issue).not_to be_closed
        expect(invalid_call).to eq(false)
      end
    end
  end
end
