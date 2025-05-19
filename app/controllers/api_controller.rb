class ApiController < ApplicationController
  # Common API functionality can be added here
  # For example:
  # - API authentication
  # - Error handling
  # - Response formatting
  
  # Skip CSRF protection for API endpoints
  skip_before_action :verify_authenticity_token, if: -> { request.format.json? }
  
  # Return JSON by default
  respond_to :json
end
