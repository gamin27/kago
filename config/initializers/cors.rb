# frozen_string_literal: true

if Rails.env.development?
  Rails.application.config.middleware.insert_before 0, Rack::Cors do
    allow do
      origins "http://localhost:5173"
      resource "*",
        headers: :any,
        methods: [ :get, :post, :delete, :options ],
        credentials: true
    end
  end
end
