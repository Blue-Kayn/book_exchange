class Message < ApplicationRecord
  belongs_to :from_user, class_name: 'User'
  belongs_to :to_user, class_name: 'User'
  scope :between, ->(u1, u2) { where(from_user_id: u1, to_user_id: u2).or(where(from_user_id: u2, to_user_id: u1)) }
  validates :body, presence: true
end
