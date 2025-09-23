class JobsController < ApplicationController
  before_action :set_course, only: %i[index new create]
  before_action :set_job, only: %i[show edit update destroy]
  before_action :authenticate_user!, except: %i[index show]

  def index
    @jobs = @course ? @course.jobs.includes(:company) : Job.includes(:company).all
  end

  def show; end

  def new
    @job = @course.jobs.build
  end

  def create
    @job = @course.jobs.build(job_params)
    if @job.save
      redirect_to course_job_path(@course, @job), notice: "Job erstellt."
    else
      render :new
    end
  end

  def edit; end

  def update
    if @job.update(job_params)
      redirect_to job_path(@job), notice: "Job aktualisiert."
    else
      render :edit
    end
  end

  def destroy
    @job.destroy
    redirect_to jobs_path, notice: "Job gelöscht."
  end

  private

  def set_course
    @course = Course.find(params[:course_id]) if params[:course_id]
  end

  def set_job
    @job = Job.find(params[:id])
  end

  def job_params
    params.require(:job).permit(:title, :description, :company_id, :url, :experience_level, :location)
  end
end
