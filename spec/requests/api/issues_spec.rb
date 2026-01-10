require 'rails_helper'

RSpec.describe "Api::Issues", type: :request do
  include ActiveSupport::Testing::TimeHelpers
  describe "POST /close" do
    before do
      project = Project.create!(name: "new project")
      @issue = Issue.create!(
        project: project,
        title: "new issue",
        status: "open",
        priority: 1,
      )
    end
    context "closing an issue" do
      it "returns 200 if issue is closed" do
        travel_to(Time.zone.parse("2024-01-01 12:00")) do
          post close_api_issue_url(@issue), params: { closed_by_email: "test@example.com" }

          body = JSON.parse(response.body)
          expect(response).to have_http_status(:ok)
          expect(body["id"]).to eq(@issue.id)
          expect(body["status"]).to eq("closed")
          expect(Time.zone.parse(body["closed_at"])).to eq(Time.current)
        end
      end

      it "returns 422 if issue email is invalid" do
        post close_api_issue_url(@issue), params: { closed_by_email: "invalid_email" }

        body = JSON.parse(response.body)
        expect(response).to have_http_status(:unprocessable_entity)
        expect(body["errors"]).to match_array([ "Author email is invalid" ])
      end

      it "returns 404 if issue is not found" do
        post close_api_issue_url(999), params: { closed_by_email: "test@example.com" }

        expect(response).to have_http_status(:not_found)
      end
    end
  end
end
