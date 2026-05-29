class PostsController < ApplicationController
  def index
    @posts = Post.all
  end  

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)

    @post.user = User.first # gambiarrinha temporaria rsrs, o primeiro usuario vira dono do post

    if @post.save
      redirect_to posts_path
    else
      render :new
    end
  end

  private

  def post_params
    params.require(:post).permit(:title, :description)
  end
end
