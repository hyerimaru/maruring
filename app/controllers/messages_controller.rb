class MessagesController < ApplicationController
  def create
    @message = Message.new(message_params)
    if @message.save
      redirect_to root_path, notice: "메시지가 등록되었습니다!"
    else
      redirect_to root_path, alert: "실패했습니다"
    end
  end

  private
  def message_params
    params.require(:message).permit(:name, :content)
  end
end