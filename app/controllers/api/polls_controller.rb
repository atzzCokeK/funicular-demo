class Api::PollsController < ApplicationController
  def show
    poll = Poll.includes(:options).find(params[:id])
    session_id = session.id.to_s

    # Check if current session has voted
    voted_option_id = Vote.where(
      session_id: session_id,
      option_id: poll.options.pluck(:id)
    ).pluck(:option_id).first

    render json: {
      poll: {
        id: poll.id.to_s,
        question: poll.question
      },
      options: poll.options.map { |option|
        {
          id: option.id.to_s,
          label: option.label,
          votes_count: option.votes_count.to_s
        }
      },
      voted_option_id: voted_option_id&.to_s,
      total_votes: poll.options.sum(:votes_count).to_s
    }
  end
end
