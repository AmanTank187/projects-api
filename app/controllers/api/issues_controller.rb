module Api
  class IssuesController < ApplicationController
    def close
      issue = Issue.find(params[:id])
      result = Issues::Close.call(issue: issue, closed_by_email: issues_params["closed_by_email"])

      if result.success?
        render json: {
          "id": result.issue.id,
          "status": result.issue.status,
          "closed_at": result.issue.closed_at
        }, status: :ok
      else
        render json: { "errors": result.errors }, status: :unprocessable_entity
      end
    end

    private

    def issues_params
      params.permit(:closed_by_email)
    end
  end
end
