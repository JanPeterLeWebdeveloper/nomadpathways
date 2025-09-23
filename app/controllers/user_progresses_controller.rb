class UserProgressesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_course

  def index
    @progresses = current_user.user_progresses.includes(:course)
  end

  def show
    @user_progress = current_user.user_progresses.find(params[:id])
  end

  def create
    @user_progress = current_user.user_progresses.find_or_initialize_by(course: @course)
    if @user_progress.update(user_progress_params)
      redirect_to course_path(@course), notice: "Fortschritt gespeichert."
    else
      redirect_to course_path(@course), alert: @user_progress.errors.full_messages.join(", ")
    end
  end

  def edit
    @user_progress = current_user.user_progresses.find(params[:id])
  end

  def update
    @user_progress = current_user.user_progresses.find(params[:id])
    if @user_progress.update(user_progress_params)
      redirect_to course_path(@course), notice: "Fortschritt aktualisiert."
    else
      render :edit
    end
  end

  private

  def set_course
    @course = Course.find(params[:course_id])
  end

  def user_progress_params
    params.require(:user_progress).permit(:progress)
  end
end
