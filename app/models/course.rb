# app/models/course.rb
class Course < ApplicationRecord
  has_many :course_modules, dependent: :destroy
end

# app/models/course_module.rb
class CourseModule < ApplicationRecord
  belongs_to :course
  has_many :lessons, dependent: :destroy
  acts_as_list scope: :course  # optional für position sortierung
end

# app/models/lesson.rb
class Lesson < ApplicationRecord
  belongs_to :course_module
end

# app/models/user_progress.rb
class UserProgress < ApplicationRecord
  belongs_to :user
  belongs_to :lesson
end
