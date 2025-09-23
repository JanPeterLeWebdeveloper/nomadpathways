// tailwind.config.js
module.exports = {
  content: [
    "./app/views/**/*.html.erb",
    "./app/helpers/**/*.rb",
    "./app/javascript/**/*.js"
  ],
  theme: {
    extend: {
      colors: {
        navy: '#0A1F44',
        gold: '#FFD700',
        'muted-blue': '#1F385F'
      },
      borderRadius: { '2xl': '1rem' }
    }
  },
  plugins: []
}
