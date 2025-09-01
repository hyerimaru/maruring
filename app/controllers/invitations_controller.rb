class InvitationsController < ApplicationController
  def index
    @messages = Message.all.order(created_at: :desc)
  end
end