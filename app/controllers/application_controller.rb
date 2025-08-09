class ApplicationController < ActionController::API
  private
  def current_user
    token = request.headers['X-User-Id']
    @current_user ||= User.find_by(id: token) if token.present?
  end
  def require_user!
    render json: { error: 'Unauthorized' }, status: :unauthorized unless current_user
  end
end
