class StaticPagesController < ApplicationController
  def index
    if params[:collection_id]
      client = Pexels::Client.new(ENV["PEXELS_API_KEY"])
      @collection = client.collections[params[:collection_id]].media

      respond_to do |format|
        format.turbo_stream { render "static_pages/api_response", locals: { collection: @collection } }
      end
    end
  end
end
