require 'rails_helper'

RSpec.describe Comment, type: :model do
  describe '.new' do
    let(:project) { Project.create!(name: "new project") }

    let(:issue) do
      Issue.new(
        project: project,
        title: "New issue",
        status: "open",
        priority: 2,
      )
    end

    subject(:new) do
      described_class.new(
        issue: issue,
        body: "text",
        author_email: author_email
      )
    end
    let(:author_email) { "test@example.com" }
    context 'author email is invalid' do
      let(:author_email) { "invalid_email" }
      it "comment is invalid" do
        expect(new).to be_invalid
      end
    end

    context 'author email is valid' do
      it "comment is valid" do
        expect(new).to be_valid
      end
    end
  end
end
