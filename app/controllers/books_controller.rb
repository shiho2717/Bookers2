class BooksController < ApplicationController
  def new
    @book = Book.new
  end

  def index
    @user = current_user
    @books = Book.all
    @book = Book.new
    @book.user = current_user
  end

  def show
    @book_find = Book.find(params[:id])
    @user = @book_find.user
    @book = Book.new
    @book.user = current_user
    @book_comment = BookComment.new
    @book_comments = @book_find.book_comments
  end

def create
  @book = Book.new(book_params)
  @book.user_id = current_user.id
  @user = current_user  
  if @book.save
    flash[:notice] = "Book was successfully created."
    redirect_to book_path(@book)
  else
      flash.now[:alert] = "Update error: Please fix the input content."
      @user = current_user
      @books = Book.all
      render :index
  end


end
  def edit
    @book = Book.find(params[:id])
    unless @book.user_id == current_user.id
      redirect_to books_path
    end
  end

  def update
    book = Book.find(params[:id])
    unless book.user_id == current_user.id
      redirect_to index
    end
    @book = Book.find(params[:id])
    if @book.update(book_params)
      flash[:notice] = "You have updated book successfully."
      redirect_to book_path(@book)
    else
      render :edit
    end
  end

  def destroy
    book_find = Book.find(params[:id])
    book_find.destroy
    redirect_to books_path

  end

  private

  def book_params
    params.require(:book).permit(:title, :body)
  end
end
