# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Cleaning database..."
Restaurant.destroy_all

puts "Creating restaurants..."
epicure = {
  name: "Epicure",
  address: "75008 Paris",
  phone_number: "01 22 33 20 00",
  category: "french"
}

sushi_samba = {
  name: "Sushi Samba",
  address: "London",
  phone_number: "+44 22 3640 7330",
  category: "japanese"
}

pizza_east = {
  name: "Pizza East",
  address: "Shoreditch, London",
  phone_number: "+44 22 7729 1888",
  category: "italian"
}

chez = {
  name: "Chez",
  address: "Brussels",
  phone_number: "+32 22 511 14 15",
  category: "belgian"
}

din_tai = {
  name: "Din Tai",
  address: "Tokyo",
  phone_number: "+81 3-1234-5678",
  category: "chinese"
}

[epicure, pizza_east, sushi_samba, chez, din_tai].each do |attributes|
  restaurant = Restaurant.create!(attributes)
  puts "Created #{restaurant.name}"
end

puts "Finished!"
