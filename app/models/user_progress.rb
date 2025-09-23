class UserProgressesController < ApplicationController
  before_action :set_user_progress, only: [ :show, :edit, :update ]

  # GET /user_progresses
  def index
    @user_progresses = current_user.user_progresses.includes(:course)
  end

  # GET /user_progresses/:id
  def show
    # @user_progress wird durch set_user_progress geladen
  end

  # GET /user_progresses/:id/edit
  def edit
  end

  # PATCH/PUT /user_progresses/:id
  def update
    if @user_progress.update(user_progress_params)
      redirect_to @user_progress, notice: "Progress updated successfully."
    else
      render :edit
    end
  end

  private

  def set_user_progress
    @user_progress = current_user.user_progresses.find(params[:id])
  end

  def user_progress_params
    params.require(:user_progress).permit(:progress)
  end
end
