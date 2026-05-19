class VoteChannel < ApplicationCable::Channel
  def subscribed
    stream_from "vote_channel"
  end

  def unsubscribed
    # Any cleanup needed when channel is unsubscribed
  end
end
