# Beispiel Methode im LessonsController
def complete
  progress = current_user.user_progress.find_by(lesson_id: params[:id])
  progress.update!(completed: true)
  redirect_to dashboard_path, notice: "Lesson marked as completed!"
end
