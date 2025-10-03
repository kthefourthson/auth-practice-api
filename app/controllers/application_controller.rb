class ApplicationController < ActionController::API
  include Pundit

  # Rescue from Pundit errors
  # Error handling for users who don't have access but are logged in
  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  def authorize_request
    header = request.headers['Authorization']
    
    # Check if Authorization header exists and has correct format
    unless header&.start_with?('Bearer ')
      render json: { errors: 'Missing or invalid token' }, status: :unauthorized
      return
    end

    token = header.split(' ').last
    
    begin
      decoded = JWT.decode(token, Rails.application.credentials.secret_key_base)[0]
      @current_user = User.find(decoded['user_id'])
    rescue ActiveRecord::RecordNotFound
      render json: { errors: 'User not found' }, status: :unauthorized
    rescue JWT::DecodeError
      render json: { errors: 'Invalid token' }, status: :unauthorized
    end
  end

  def current_user
    @current_user
  end

  private

  def user_not_authorized
    render json: { error: "You are not authorized to perform this action" }, status: :forbidden
  end
end