class ImagesController < ApplicationController
  def index
    pixabay = PixabayService.new
    response = pixabay.search_images(params[:query] || "nature")
    @images = response.parsed_response["hits"] || []
  end
end
