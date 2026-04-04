require "net/http"
require "json"

class YahooReadingService
  API_URL = "https://jlp.yahooapis.jp/MAService/V2/parse"

  def self.call(text)
    response = Net::HTTP.post(
      URI(API_URL),
      {
        id: "kago",
        jsonrpc: "2.0",
        method: "jlp.maservice.parse",
        params: { q: text }
      }.to_json,
      "Content-Type" => "application/json",
      "User-Agent" => "Yahoo AppID: #{ENV['YAHOO_API_CLIENT_ID']}"
    )

    data = JSON.parse(response.body)
    data.dig("result", "tokens")&.map { |token| token[1] }&.join
  rescue StandardError
    nil
  end
end
