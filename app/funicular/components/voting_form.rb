class VotingForm < Funicular::Component
  def initialize_state
    { selected_option_id: nil, submitting: false }
  end

  def render
    div(class: "voting-container") do
      div(class: "voting-card") do
        # Question heading
        h1(class: "question") { "🗳 #{props[:poll]["question"]}" }

        # Options list
        props[:options].each do |option|
          render_option_card(option)
        end

        # Vote button
        button(
          class: "vote-button #{state.selected_option_id ? 'enabled' : 'disabled'}",
          onclick: :submit_vote,
          disabled: !state.selected_option_id || state.submitting
        ) { state.submitting ? "送信中..." : "投票する" }
      end
    end
  end

  def render_option_card(option)
    is_selected = state.selected_option_id == option["id"]

    div(
      class: "option-card #{is_selected ? 'selected' : ''}",
      onclick: -> { select_option(option["id"]) }
    ) { "#{is_selected ? '●' : '○'} #{option["label"]}" }
  end

  def select_option(option_id)
    patch(selected_option_id: option_id)
  end

  def submit_vote(event = nil)
    return unless state.selected_option_id

    patch(submitting: true)
    props[:on_vote].call(state.selected_option_id)
  end
end
