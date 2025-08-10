class BookCommentsController < ApplicationController
  def create
    @book_find = Book.find(params[:book_id])
    @book_comment = current_user.book_comments.new(book_comment_params)
    @book_comment.book_id = @book_find.id
    @user = @book_find.user

  if @book_comment.save
    redirect_to book_path(@book_find), notice: "コメントを投稿しました"
  else
    # show が参照する変数をそろえる
    @book = @book_find
    @book_comments = @book_find.book_comments

    flash.now[:alert] = "コメントを入力してください"
    render "books/show", status: :unprocessable_entity
  end
  end
  

  def destroy
    book = Book.find(params[:book_id])
    BookComment.find(params[:id]).destroy
    redirect_to book_path(book)
  end

  private

  def book_comment_params
    params.require(:book_comment).permit(:comment)
  end
end
