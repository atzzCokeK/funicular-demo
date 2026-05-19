class Vote < ApplicationRecord
  belongs_to :option, counter_cache: :votes_count

  validates :session_id, presence: true
  validates :session_id, uniqueness: { scope: :option_id }
end
