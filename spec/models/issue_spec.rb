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

  describe '.status' do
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
    let(:status) { "open" }
    let(:priority) { 1 }

    context 'When status changes to closed' do
      let(:status) { "closed" }
      it "closed_at should be set" do
        new.save!
        expect(new.closed_at).not_to be_nil
      end
    end

    context 'When status changes from closed back to open' do
      let(:status) { "closed" }
      it "closed_at should be set" do
        new.save!
        expect(new).to be_closed

        new.open!

        expect(new).to be_open
        expect(new.closed_at).to be_nil
      end
    end
  end
end
