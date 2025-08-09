class MessagesController < ApplicationController
  before_action :require_user!
  def index
    other_id = params[:with_user_id]
    msgs = Message.between(current_user.id, other_id).order(created_at: :asc)
    render json: msgs
  end
  def create
    msg = Message.new(from_user_id: current_user.id, to_user_id: params[:to_user_id], body: params[:body])
    if msg.save
      MessageNotifyJob.perform_later(msg.id)
      render json: msg, status: :created
    else
      render json: { errors: msg.errors.full_messages }, status: :unprocessable_entity
    end
  end
end
