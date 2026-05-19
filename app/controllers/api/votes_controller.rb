class Api::VotesController < ApplicationController
  def create
    option = Option.find(params[:option_id])
    session_id = session.id.to_s

    # Check if already voted for this poll
    poll = option.poll
    existing_vote = Vote.joins(:option)
                        .where(session_id: session_id, options: { poll_id: poll.id })
                        .first

    if existing_vote
      render json: { error: "Already voted" }, status: :unprocessable_entity
      return
    end

    vote = Vote.new(option: option, session_id: session_id)

    if vote.save
      # Broadcast updated results to all connected clients
      ActionCable.server.broadcast(
        "vote_channel",
        {
          type: "vote_update",
          options: poll.options.reload.map { |opt|
            {
              id: opt.id.to_s,
              label: opt.label,
              votes_count: opt.reload.votes_count.to_s
            }
          },
          total_votes: poll.options.sum(:votes_count).to_s
        }
      )

      render json: { success: true }
    else
      render json: { error: vote.errors.full_messages }, status: :unprocessable_entity
    end
  end
end
