class ArticlesController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]
  def index
    @articles = Article.all
  end

  def new
    @article = Article.new
  end

  def create
    @article = Article.new(article_params)
    if @article.save
      redirect_to articles_path
    else
      render :new
    end
  end

  def show 
    @article = Article.find(params.expect(:id))
  end

  def edit
    @article = Article.find(params.expect(:id))
  end

  private

  def article_params
    params.require(:article).permit(:title, :content)
  end
end
