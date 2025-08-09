u1 = User.create!(email: 'alice@example.com', password: 'password', password_confirmation: 'password', name: 'Alice', location: 'Dubai')
u2 = User.create!(email: 'bob@example.com', password: 'password', password_confirmation: 'password', name: 'Bob', location: 'Dubai')
u1.books.create!(title: 'Clean Code', author: 'Robert C. Martin', genre: 'Programming', location: 'Dubai Marina', price_cents: 5000)
u2.books.create!(title: 'Eloquent Ruby', author: 'Russ Olsen', genre: 'Programming', location: 'Business Bay', price_cents: 4000)
