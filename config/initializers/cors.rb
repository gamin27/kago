# frozen_string_literal: true

Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins Rails.env.production? ? ENV.fetch("FRONTEND_ORIGIN") : "http://localhost:5173"
    resource "*",
      headers: :any,
      methods: [ :get, :post, :delete, :options ],
      credentials: true
  end
end
