# Command-line demo for ARA 5555 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5555"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5555.summary(lang)
puts Ara5555.privacy_note(lang)
puts
puts "== Ideas =="
Ara5555::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5555.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5555.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5555.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5555::Task.new("venue", true), Ara5555::Task.new("cake")]
guests = [Ara5555::Guest.new("Ana", 1, true), Ara5555::Guest.new("Bob", 1)]
moments = [Ara5555::Moment.new("19:00", "arrival"), Ara5555::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5555.tasks_done(tasks)}/#{tasks.size} (#{Ara5555.progress(Ara5555.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5555.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5555.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5555.budget_share(195.5, guests.size)}"
puts Ara5555.retrospective(moments, lang)
puts Ara5555.welcome("Allyson", lang)
