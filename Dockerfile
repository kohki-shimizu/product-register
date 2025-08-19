FROM ruby:3.2.4

WORKDIR /app
ENV RACK_ENV=production

# 1) まず Gemfile だけコピー → lock を新規生成
COPY Gemfile ./
RUN bundle config set path vendor/bundle \
 && bundle install --jobs 4 --retry 3

# 2) 残りをコピー
COPY . .

EXPOSE 4567
CMD ["bundle","exec","puma","-b","tcp://0.0.0.0:4567"]
