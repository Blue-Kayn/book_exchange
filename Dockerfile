FROM ruby:3.2
WORKDIR /app
RUN apt-get update -qq && apt-get install -y build-essential libpq-dev nodejs yarn
COPY Gemfile* /app/
RUN bundle install
COPY . /app
EXPOSE 3000
CMD ["bundle", "exec", "puma", "-C", "config/puma.rb"]
