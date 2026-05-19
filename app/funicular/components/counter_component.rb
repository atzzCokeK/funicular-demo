class CounterComponent < Funicular::Component
  def initialize_state
    { count: 0 }
  end

  def increment
    put "increment"
    patch(count: state.count + 1)
  end

  def decrement
    patch(count: state.count - 1)
  end

  def render
    div do
      h1 { "Counter" }
      p { "Current count: #{state.count}" }
      button(onclick: :increment) { "+" }
      button(onclick: :decrement) { "-" }
    end
  end
end
