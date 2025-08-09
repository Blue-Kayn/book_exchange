class UsersController < ApplicationController
  def create
    user = User.new(user_params)
    if user.save
      render json: { id: user.id, email: user.email }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end
  def sign_in
    user = User.find_by(email: params[:email])
    if user && user.authenticate(params[:password])
      render json: { token: user.id, user: { id: user.id, email: user.email } }
    else
      render json: { error: 'Invalid credentials' }, status: :unauthorized
    end
  end
  private
  def user_params
    params.permit(:email, :password, :password_confirmation, :name, :location)
  end
end
