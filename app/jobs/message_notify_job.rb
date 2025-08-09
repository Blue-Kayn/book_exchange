class MessageNotifyJob < ApplicationJob
  queue_as :mailers
  def perform(message_id)
    message = Message.find(message_id)
    Rails.logger.info "Notify user #{message.to_user_id} about new message #{message.id}"
  end
end
