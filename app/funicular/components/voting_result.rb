class VotingResult < Funicular::Component
  def render
    div(class: "voting-container") do
      div(class: "voting-card") do
        # Question heading
        h1(class: "question") { "🗳 #{props[:poll]["question"]}" }

        # Results for each option
        props[:options].each do |option|
          render_result_bar(option)
        end

        # Total votes
        div(class: "total-votes") { "合計: #{props[:total_votes]} 票" }
      end
    end
  end

  def render_result_bar(option)
    total = props[:total_votes].to_i
    votes = option["votes_count"].to_i
    percentage = total > 0 ? (votes.to_f / total * 100).round : 0
    is_voted = option["id"] == props[:voted_option_id]

    div(class: "result-item") do
      # Label and badge
      div(class: "result-label") do
        span { option["label"] }
        if is_voted
          span(class: "voted-badge") { " ✓ You" }
        end
      end

      # Progress bar
      div(class: "progress-bar-container") do
        div(
          class: "progress-bar",
          style: "width: #{percentage}%"
        )
      end

      # Stats
      div(class: "result-stats") { "#{option['votes_count']} 票 (#{percentage}%)" }
    end
  end
end
