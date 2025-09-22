# app/controllers/dashboard_controller.rb
class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    @user = current_user

    if @user.nomadapprentice?
      # Lade Kurs und Fortschritt
      @course = Course.find_by(slug: "digital-nomad-mastery")
      @modules = @course.course_modules.includes(:lessons) if @course
      @progress = @user.user_progress.includes(:lesson)

      # Berechne Gesamtstunden und Fortschritt
      @total_hours = @modules.sum { |m| m.lessons.sum(&:duration_minutes) } / 60.0
      @completed_hours = @progress.select(&:completed).sum { |p| p.lesson.duration_minutes } / 60.0
      @progress_percentage = (@completed_hours / @total_hours * 100).round(0) rescue 0

      # Nächste Lesson
      @next_lesson = @progress.find_by(completed: false)&.lesson
    end
  end
end
