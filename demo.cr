# Command-line demo for ARA 4390 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4390"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4390.summary(lang)
puts Ara4390.privacy_note(lang)
puts
puts "== Ideas =="
Ara4390::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4390.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4390.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4390.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4390::Task.new("venue", true), Ara4390::Task.new("cake")]
guests = [Ara4390::Guest.new("Ana", 1, true), Ara4390::Guest.new("Bob", 1)]
moments = [Ara4390::Moment.new("19:00", "arrival"), Ara4390::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4390.tasks_done(tasks)}/#{tasks.size} (#{Ara4390.progress(Ara4390.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4390.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4390.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4390.budget_share(195.5, guests.size)}"
puts Ara4390.retrospective(moments, lang)
puts Ara4390.welcome("Allyson", lang)
