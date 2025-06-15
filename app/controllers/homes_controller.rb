class HomesController < ApplicationController
  def index
    @articles = Article.includes(:user).where.not(user: nil).order(created_at: :desc).limit(5).offset(params[:page].to_i * 5)
    @current_page = params[:page].to_i
    @total_articles = Article.where.not(user: nil).count
    @has_next_page = (@current_page + 1) * 5 < @total_articles
    @has_prev_page = @current_page > 0
  end
end
