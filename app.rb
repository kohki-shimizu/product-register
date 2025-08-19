# app.rb
require "sinatra"
require "json"

get "/" do
  "Hello from Sinatra on Docker! 🎉"
end

get "/healthz" do
  content_type :json
  { status: "ok", time: Time.now }.to_json
end
