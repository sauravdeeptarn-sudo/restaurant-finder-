require 'faker'

# Clear old data
RestaurantCuisine.destroy_all
Review.destroy_all
Restaurant.destroy_all
Cuisine.destroy_all

# Create cuisines (DATA SOURCE 1)
cuisine_names = ["Indian", "Chinese", "Italian", "Mexican", "Fast Food", "Thai"]

cuisines = cuisine_names.map do |name|
  Cuisine.create!(name: name)
end

# Create restaurants (DATA SOURCE 2 - Faker)
50.times do
  restaurant = Restaurant.create!(
    name: Faker::Restaurant.name,
    address: Faker::Address.street_address,
    city: Faker::Address.city,
    rating: rand(1.0..5.0).round(1),
    latitude: Faker::Address.latitude,
    longitude: Faker::Address.longitude
  )

  # Assign cuisines (many-to-many)
  restaurant.cuisines << cuisines.sample(2)

  # Create reviews (DATA SOURCE 3 - Faker)
  3.times do
    Review.create!(
      restaurant: restaurant,
      rating: rand(1..5),
      comment: Faker::Restaurant.review
    )
  end
end

puts "Seeded successfully!"