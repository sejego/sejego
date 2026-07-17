# Use an official Ruby base image (3.1 is what you use locally)
FROM ruby:3.1

# Install required system packages
RUN apt-get update -qq && apt-get install -y \
    build-essential \
    libssl-dev \
    zlib1g-dev \
    libreadline-dev \
    libffi-dev \
    && rm -rf /var/lib/apt/lists/*

# Create and use application directory
WORKDIR /usr/src/app

# Copy gem specification files first (improves build caching)
COPY Gemfile Gemfile.lock ./

# Install bundler
RUN gem install bundler

# Install gems
RUN bundle install

# Copy the rest of the site into the container
COPY . .

# Expose the default Jekyll port
EXPOSE 4000

# Default command to serve Jekyll
CMD ["bundle", "exec", "jekyll", "serve", "--verbose", "--host", "0.0.0.0", "--port", "4000", "--config", "_config.yml,_config_docker.yml"]
