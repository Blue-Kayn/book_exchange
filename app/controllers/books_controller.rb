class BooksController < ApplicationController
  before_action :require_user!, only: :create
  def index
    books = Book.all
    books = books.where("title ILIKE ?", "%#{params[:q]}%") if params[:q].present()
    books = books.where(genre: params[:genre]) if params[:genre].present?
    render json: books.order(created_at: :desc)
  end
  def create
    book = current_user.books.build(book_params)
    if book.save
      render json: book, status: :created
    else
      render json: { errors: book.errors.full_messages }, status: :unprocessable_entity
    end
  end
  private
  def book_params
    params.require(:book).permit(:title, :author, :genre, :location, :description, :price_cents)
  end
end
