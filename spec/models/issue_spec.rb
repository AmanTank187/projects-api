require 'rails_helper'

RSpec.describe Issue, type: :model do
  describe '.new' do
    subject(:new) do
      described_class.new(
        project: project,
        title: title,
        status: status,
        priority: priority,
      )
    end

    let(:project) { Project.create!(name: "new project") }
    let(:title) { "New issue" }
    let(:status) { "open " }
    let(:priority) { 1 }

    context 'Defined with invalid status value' do
      let(:status) { "wrong" }
      it "should be invalid" do
        expect { new }.to raise_error(ArgumentError, "'wrong' is not a valid status")
      end
    end
  end
end
