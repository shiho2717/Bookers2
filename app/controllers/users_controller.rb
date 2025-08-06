class UsersController < ApplicationController
  def index
    @user = current_user
    @users = User.all
    @book = Book.new 
    @book.user = current_user
  end

  def show
    @user = current_user
    @user =User.find(params[:id])
    @books = @user.books
    @book = Book.new 
    @book.user = current_user
  end

  def edit
    user = User.find(params[:id])
    unless user.id == current_user.id
      redirect_to user_path(current_user)
    end
    @user = User.find(params[:id])
  end

  def update
    user = User.find(params[:id])
    unless user.id == current_user.id
      redirect_to user_path(current_user)
    end
    @user = User.find(params[:id])
    if @user.update(user_params)
      flash[:notice] = "You have updated user successfully."
      redirect_to user_path(@user)
    else
      flash.now[:alert] = "Update error: Please fix the input content."
      render :edit
    end
  end


  private

  def user_params
    params.require(:user).permit(:name, :profile_image, :introduction)
  end
end