class LinksController < ApplicationController
  skip_before_action :verify_authenticity_token

  def create
    link = Link.new url: params[:url], short_code: params[:short_code]
    if link.save
      render json: link, status: :created
    else
      render json: { errors: link.errors }, status: unprocessable_entity
    end
  end

  def show
    link = Link.find_by short_code: params[:short_code]
    redirect_to link.url, allow_other_host: true
  end

  def update
    link = Link.find_by short_code: params[:short_code]
    link.update url: params[:url]
    if link.save
      render json: link, status: :created
    else
      render json: { errors: link.errors }, status: unprocessable_entity
    end
  end

  def destroy
    link = Link.find_by short_code: params[:short_code]
    link.destroy
    head :no_content
  end
end
