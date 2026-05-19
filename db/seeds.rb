# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Clear existing data
Vote.destroy_all
Option.destroy_all
Poll.destroy_all

# Create a poll with options
poll = Poll.create!(question: "好きなプログラミング言語は？")

poll.options.create!([
  { label: "Ruby" },
  { label: "Python" },
  { label: "TypeScript" },
  { label: "Go" }
])

puts "Created poll: #{poll.question}"
puts "Created #{poll.options.count} options"
