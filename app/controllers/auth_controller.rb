class AuthController < ApplicationController
  def sign_in
    @user = User.new
  end

  def sign_up
    @user = User.new
  end

  # ログイン処理
  def create_session
    @user = User.new(email: params[:email])
    user = User.find_by(email: params[:email])

    if user && user.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to root_path
    else
      @user.errors.add(:base, "メールアドレスまたはパスワードが間違っています")
      render :sign_in
    end
  end

  # ユーザー登録処理
  def create_user
    @user = User.new(user_params)

    if @user.save
      session[:user_id] = @user.id
      redirect_to root_path
    else
      render :sign_up
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password)
  end
end
