class ImagesController < ApplicationController
  include ActiveStorage::SetCurrent
  def show
    @bar = Bar.find(params[:bar_id])
    @submission = @bar.submissions.find(params[:submission_id])
    image = @submission.images.find(params[:image_id])

    redirect_to image.url, allow_other_host: true
  end
end
