class ImagesController < ApplicationController
  include ActiveStorage::SetCurrent
  def show
    @bar = Bar.find(params[:bar_id])
    @submission = @bar.submissions.find(params[:submission_id])
    image = @submission.images.find(params[:image_id])

    if params[:size] == "thumbnail"
      redirect_to image.variant(resize_to_limit: [ 256, 256 ]).processed.url, allow_other_host: true
    else
      redirect_to image.url, allow_other_host: true
    end
  end
end
