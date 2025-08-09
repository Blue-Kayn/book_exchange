require 'rails_helper'
RSpec.describe Book, type: :model do
  it 'requires title and author' do
    b = Book.new
    expect(b.valid?).to be false
  end
end
