class MicropostsController < ApplicationController
  before_action :logged_in_user, only: [:create, :destroy]
  before_action :correct_user, only: :destroy

  require 'openai'

  def create
    prompt = "投稿された文章をポジティブな名言に変換してください。：#{micropost_params["content"]}"
    client = OpenAI::Client.new(access_token: ENV['OPENAI_API_KEY'])
    begin
    response = client.chat(
      parameters: {
        model: "gpt-3.5-turbo-16k",
        messages: [{ role: "user", content: prompt}],
        temperature: 0.7,
        
      }
    )
  rescue Faraday::TooManyRequestsError => e
    sleep 1 # 2秒待機
    retry
  end
    revised_content = response.dig("choices", 0, "message", "content")
    revised_content = revised_content.delete('「」”')
    @micropost = current_user.microposts.build(content: revised_content[0..139])
    @micropost.image.attach(params[:micropost][:image])
    if @micropost.save
        flash[:success] = "Micropost created!"
        redirect_to root_url
    else
        @feed_items = current_user.feed.paginate(page: params[:page])
        render 'static_pages/home', status: :unprocessable_entity
    end
  end

  def destroy
    @micropost.destroy
    flash[:success] = "Micropost deleted"
    if request.referrer.nil?
       redirect_to root_url, status: :see_other
    else
       redirect_to request.referrer, status: :see_other
    end
  end

  private

    def micropost_params
        params.require(:micropost).permit(:content, :image)
    end

    def correct_user
      @micropost = current_user.microposts.find_by(id: params[:id])
      redirect_to root_url, status: :see_other if @micropost.nil?
    end
end
