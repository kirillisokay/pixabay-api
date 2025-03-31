class PixabayService
  include HTTParty
  base_uri "https://pixabay.com/api"

  def initialize
    @api_key = Rails.application.credentials.pixabay[:api_key]
  end

  def search_images(query, per_page = 10)
    self.class.get("/", query: { key: @api_key, q: query, per_page: per_page })
  end
end
