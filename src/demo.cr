# Command-line demo for ARA 4046 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4046"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4046.summary(lang)
puts Ara4046.privacy_note(lang)
puts
puts "== Ideas =="
Ara4046::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4046.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4046.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4046.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4046::Task.new("venue", true), Ara4046::Task.new("cake")]
guests = [Ara4046::Guest.new("Ana", 1, true), Ara4046::Guest.new("Bob", 1)]
moments = [Ara4046::Moment.new("19:00", "arrival"), Ara4046::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4046.tasks_done(tasks)}/#{tasks.size} (#{Ara4046.progress(Ara4046.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4046.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4046.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4046.budget_share(195.5, guests.size)}"
puts Ara4046.retrospective(moments, lang)
puts Ara4046.welcome("Allyson", lang)
