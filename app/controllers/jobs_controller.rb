class JobsController < ApplicationController
  def index
    scope = Job.recent
                .search(params[:q])
                .in_category(params[:category])
                .in_location(params[:location])
                .remote_only(params[:remote])

    @pagy, @jobs = pagy(scope, limit: 6)
    @total = scope.count
  end

  def show
    @job = Job.find(params[:id])
  end
end
