# Book Exchange Platform — Skeleton (Rails 7 / Ruby 3.2)

List books to swap/sell, search/filter, and message between users.

## Quick Start
rails new book_exchange -T -d postgresql
cd book_exchange
# Copy skeleton files into this app (respect paths)
bundle install
rails db:create db:migrate db:seed
redis-server  # or docker compose up
bundle exec sidekiq -C config/sidekiq.yml
rails server
