class VotingApp < Funicular::Component
  def initialize_state
    {
      poll: nil,
      options: [],
      voted_option_id: nil,
      total_votes: 0,
      loading: true
    }
  end

  def component_mounted
    # Fetch initial poll data
    Funicular::HTTP.get("/api/polls/1") do |response|
      if response.ok
        patch(
          poll: response.data["poll"],
          options: response.data["options"],
          voted_option_id: response.data["voted_option_id"],
          total_votes: response.data["total_votes"],
          loading: false
        )
      else
        patch(loading: false)
      end
    end

    # Subscribe to WebSocket updates
    @consumer = Funicular::Cable.create_consumer("/cable")
    @subscription = @consumer.subscriptions.create(
      channel: "VoteChannel"
    ) do |message|
      if message["type"] == "vote_update"
        patch(
          options: message["options"],
          total_votes: message["total_votes"]
        )
      end
    end
  end

  def component_unmounted
    @subscription&.unsubscribe
    @consumer&.disconnect
  end

  def render
    div do
      if state.loading
        div { "読み込み中..." }
      elsif state.voted_option_id
        component(VotingResult, {
          poll: state.poll,
          options: state.options,
          voted_option_id: state.voted_option_id,
          total_votes: state.total_votes
        })
      else
        component(VotingForm, {
          poll: state.poll,
          options: state.options,
          on_vote: method(:handle_vote)
        })
      end
    end
  end

  def handle_vote(option_id)
    Funicular::HTTP.post("/api/votes", { option_id: option_id }) do |response|
      if response.ok
        patch(voted_option_id: option_id)
      end
    end
  end
end
