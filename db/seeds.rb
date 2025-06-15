# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts "Creating articles..."

Article.create!([
  {
    title: "How to build webapps that scale",
    description: "This is the description for the post.",
    body: "Web development technologies have evolved at an incredible clip over the past few years.",
    tags: "realworld,implementations"
  },
  {
    title: "The song you won't ever stop singing",
    description: "No matter how hard you try.",
    body: "It's a great solution for learning how other frameworks work.",
    tags: "music,entertainment"
  }
])

puts "Created #{Article.count} articles"
