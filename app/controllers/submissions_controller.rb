class SubmissionsController < ApplicationController
  allow_unauthenticated_access only: %i[ new create ]

  def index
    @bar = Bar.find(params[:bar_id])
    @submissions = @bar.submissions.with_attached_images.order(created_at: :desc)
  end

  def show
  end

  def new
    @bar = Bar.find(params[:bar_id])
    @submission = @bar.submissions.build
  end

  def edit
  end

  def create
    @bar = Bar.find(params[:bar_id])
    @submission = @bar.submissions.build(submission_params.except(:is_invalid))

    respond_to do |format|
      if @submission.save
        format.html { redirect_to bar_path(@bar), notice: "Submitted!" }
        format.json { render :show, status: :created, location: bar_submissions_path(@bar) }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @submission.errors, status: :unprocessable_content }
      end
    end
  end

  def update
    @bar = Bar.find(params[:bar_id])
    @submission = @bar.submissions.find(params[:id])

    respond_to do |format|
      if @submission.update(submission_params)
        format.html { redirect_to bar_submissions_path(@bar), notice: "Submission was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: bar_submissions_path(@bar) }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @submission.errors, status: :unprocessable_content }
      end
    end
  end

  private

  def submission_params
    params.expect(submission: [ :value, :is_invalid, images: [] ])
  end
end
