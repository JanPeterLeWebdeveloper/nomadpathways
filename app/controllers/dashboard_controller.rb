class DashboardController < ApplicationController
  before_action :authenticate_user!  # stellt sicher, dass @current_user existiert

  def index
    @user = current_user

    if @user.nomadapprentice?
      # Beispielwerte, damit die View erstmal funktioniert
      @completed_hours = 10
      @total_hours = 50
      @progress_percentage = (@completed_hours.to_f / @total_hours * 100).round
      @next_lesson = OpenStruct.new(title: "Lesson 2: Remote Work Setup", duration_minutes: 30)

      # Dummy-Modul-Daten
      lesson1 = OpenStruct.new(id: 1, title: "Lesson 1")
      lesson2 = OpenStruct.new(id: 2, title: "Lesson 2")
      mod = OpenStruct.new(title: "Module 1", lessons: [ lesson1, lesson2 ])

      @modules = [ mod ]

      # Dummy-Fortschritt
      @progress = [
        OpenStruct.new(lesson_id: 1, completed: true),
        OpenStruct.new(lesson_id: 2, completed: false)
      ]
    end
  end
end
