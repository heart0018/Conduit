class ArticlesController < ApplicationController
  before_action :set_article, only: [ :show, :edit, :update, :destroy ]
  before_action :require_login, only: [ :new, :create, :edit, :update, :destroy ]
  before_action :check_owner, only: [ :edit, :update, :destroy ]

  # 記事一覧
  def new
    @article = Article.new
  end

  # 記事詳細画面の表示
  def show
  end

  # 記事編集画面の表示
  def edit
  end

  # 記事保存処理
  def create
    @article = current_user.articles.new(article_params)
    if @article.save
      redirect_to @article
    else
      render :new
    end
  end

  # 記事更新
  def update
    if @article.update(article_params)
      redirect_to @article
    else
      render :edit
    end
  end

  # 記事削除
  def destroy
    @article.destroy
    redirect_to root_path
  end

  private

  def set_article
    @article = Article.find(params[:id])
  end

  def check_owner
    redirect_to root_path unless @article.user == current_user
  end

  def article_params
    params.require(:article).permit(:title, :description, :body, :tags)
  end
end
