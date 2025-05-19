# define version
FROM ruby:3.1.0
# install dependencies
RUN apt-get update -qq && \
    apt-get install -y build-essential libpq-dev nodejs sqlite3 libsqlite3-dev && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*
RUN mkdir -p /drive/domain/backend
# set working directory
WORKDIR /drive/domain/backend
# copy Gemfile and Gemfile.lock
COPY Gemfile /drive/domain/backend/
# Update Gemfile.lock
RUN touch /drive/domain/backend/Gemfile.lock
# install specific bundler version
RUN gem install bundler:2.5.6
# install gems
RUN bundle install
# copy the rest of the application code
COPY . /drive/domain/backend
# run 
CMD ["rails", "server", "-b", "0.0.0.0"]
