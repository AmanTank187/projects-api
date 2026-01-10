require 'rails_helper'

RSpec.describe Project, type: :model do
  describe ".with_open_issue_count" do
    let!(:project) { described_class.create!(name: "new project") }
    before do
      Issue.create!(
        project: project,
        title: "New issue",
        status: "open",
        priority: 1
      )

      Issue.create!(
        project: project,
        title: "New issue 1",
        status: "open",
        priority: 1
      )

      Issue.create!(
        project: project,
        title: "New issue 2",
        status: "closed",
        priority: 1
      )
    end


    context "Project has 2 open issues and 1 closed issue" do
      it "it should project with a count of 2 issues open" do
        result = Project.with_open_issue_count
        expect(result[0].name).to eq("new project")
        expect(result[0].open_issues_count).to eq(2)
      end
    end
  end
end
