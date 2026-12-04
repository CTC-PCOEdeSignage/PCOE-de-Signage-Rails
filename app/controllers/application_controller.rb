class ApplicationController < ActionController::Base
  before_action :set_error_context

  private

  # Shown on the Solid Errors occurrence page. filtered_parameters, not params,
  # so config.filter_parameters still applies.
  def set_error_context
    Rails.error.set_context(
      request_url: request.original_url,
      params: request.filtered_parameters,
      admin_user: current_admin_user&.email
    )
  end
end
