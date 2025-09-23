# db/seeds.rb

puts "Seeding database..."

# --- Users ---
puts "Creating users..."
admin = User.create!(
  email: "admin@nomadpathways.com",
  password: "password",
  role: :admin
)

coach1 = User.create!(
  email: "coach1@nomadpathways.com",
  password: "password",
  role: :nomadcoach
)

apprentice1 = User.create!(
  email: "apprentice1@nomadpathways.com",
  password: "password",
  role: :nomadapprentice
)

# --- Courses ---
puts "Creating courses..."
course1 = Course.create!(title: "Freelancing 101", description: "Learn the basics of freelancing online.", level: 1)
course2 = Course.create!(title: "Affiliate Marketing Basics", description: "Step-by-step guide to start affiliate marketing.", level: 1)
course3 = Course.create!(title: "Advanced Online Business", description: "Build scalable online businesses.", level: 3)

# --- Companies ---
puts "Creating companies..."
company1 = Company.create!(name: "RemoteTech", website: "https://remotetech.com", description: "Tech company hiring remote developers.")
company2 = Company.create!(name: "Nomad Ventures", website: "https://nomadventures.com", description: "Startup focused on digital nomad tools.")
company3 = Company.create!(name: "Global Marketing", website: "https://globalmarketing.com", description: "Remote marketing company.")

# --- Jobs ---
puts "Creating jobs..."
Job.create!(title: "Frontend Developer", description: "Work on amazing projects remotely.", company: company1, course: course1)
Job.create!(title: "Affiliate Marketer", description: "Promote products online.", company: company2, course: course2)
Job.create!(title: "Online Business Manager", description: "Manage remote online businesses.", company: company3, course: course3)

# --- NomadCoaches ---
puts "Creating nomad coaches..."
nomad_coach1 = NomadCoach.create!(name: "Tino Einwiller", bio: "Experienced digital nomad mentor.", hourly_rate: 50)
nomad_coach2 = NomadCoach.create!(name: "Jan Peter", bio: "Technical engineer and online business coach.", hourly_rate: 75)

# --- NomadApprentices ---
puts "Creating nomad apprentices..."
NomadApprentice.create!(user: apprentice1, nomad_coach: nomad_coach1, progress: 0)

puts "✅ Database seeded successfully!"
