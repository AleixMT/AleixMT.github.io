FROM ruby:3.1

ENV LC_ALL C.UTF-8
ENV LANG en_US.UTF-8
ENV LANGUAGE en_US.UTF-8

WORKDIR /usr/src/app

COPY Gemfile Gemfile.lock just-the-docs.gemspec ./
RUN gem install bundler -v 2.4.13 && bundle install

EXPOSE 4000