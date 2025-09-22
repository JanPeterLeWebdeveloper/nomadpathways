# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# db/seeds.rb

puts "Seeding database..."

# Clear existing data
UserProgress.destroy_all
Lesson.destroy_all
CourseModule.destroy_all
Course.destroy_all
CoachProfile.destroy_all
User.destroy_all

# --- Users ---
nomadapprentice = User.create!(
  email: "apprentice@example.com",
  password: "password",
  password_confirmation: "password",
  role: :nomadapprentice,
  username: "NomadApprentice",
  bio: "Aspiring digital nomad ready to learn",
  language: "en",
  hours_completed: 0
)

nomadcoach = User.create!(
  email: "coach@example.com",
  password: "password",
  password_confirmation: "password",
  role: :nomadcoach,
  username: "NomadCoach",
  bio: "Experienced digital nomad guiding others",
  language: "en"
)

CoachProfile.create!(
  user: nomadcoach,
  bio: "I help nomads build freedom-based online businesses.",
  hour_rate_cents: 5000,
  approved: true,
  calendly_url: "https://calendly.com/nomadcoach/first-session",
  topics: "Freelancing, Remote Work, Online Business, Travel"
)

# --- Courses / Roadmap for NomadApprentice ---
# Core Skills for Digital Nomads
course = Course.create!(
  title: "Digital Nomad Mastery",
  slug: "digital-nomad-mastery",
  description: "Complete roadmap to become a successful digital nomad.",
  category: "Business & Travel",
  difficulty: "Beginner to Advanced",
  published: true
)

# --- Modules ---
modules_data = [
  { title: "Mindset & Freedom", lessons: [
      { title: "Introduction to Digital Nomad Lifestyle", content: "What it means to be a nomad, pros & cons", duration_minutes: 30 },
      { title: "Setting Goals & Habits", content: "Daily routines and productivity for freedom", duration_minutes: 45 }
    ]
  },
  { title: "Remote Work Skills", lessons: [
      { title: "Freelancing Basics", content: "Finding gigs, Upwork, Fiverr, portfolio setup", duration_minutes: 60 },
      { title: "Client Communication & Contracts", content: "Emails, contracts, pricing strategies", duration_minutes: 45 },
      { title: "Time Management & Tools", content: "Trello, Notion, Todoist, calendars", duration_minutes: 45 }
    ]
  },
  { title: "Online Business Foundations", lessons: [
      { title: "Building a Website", content: "Rails, WordPress, Webflow basics", duration_minutes: 60 },
      { title: "Email Marketing & Funnels", content: "Newsletter setup, automation", duration_minutes: 50 },
      { title: "Social Media Strategy", content: "Instagram, TikTok, LinkedIn basics", duration_minutes: 50 }
    ]
  },
  { title: "Travel & Lifestyle Management", lessons: [
      { title: "Visa & Legal", content: "Nomad visas, taxes, insurance", duration_minutes: 40 },
      { title: "Travel Planning & Accommodation", content: "Airbnb, hostels, long-term stays", duration_minutes: 40 },
      { title: "Healthy Nomad Life", content: "Fitness, nutrition, mental health", duration_minutes: 30 }
    ]
  }
]

modules_data.each_with_index do |mod_data, i|
  course_module = CourseModule.create!(
    course: course,
    title: mod_data[:title],
    position: i + 1
  )

  mod_data[:lessons].each_with_index do |lesson_data, j|
    lesson = Lesson.create!(
      course_module: course_module,
      title: lesson_data[:title],
      content: lesson_data[:content],
      duration_minutes: lesson_data[:duration_minutes],
      position: j + 1
    )

    # Assign progress to apprentice (not completed)
    UserProgress.create!(
      user: nomadapprentice,
      lesson: lesson,
      completed: false
    )
  end
end

puts "Seeding complete! Created #{User.count} users, #{Course.count} course, #{CourseModule.count} modules, #{Lesson.count} lessons, and initial progress for the nomadapprentice."
