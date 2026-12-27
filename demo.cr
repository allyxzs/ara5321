# Command-line demo for ARA 5321 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5321"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5321.summary(lang)
puts Ara5321.privacy_note(lang)
puts
puts "== Ideas =="
Ara5321::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5321.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5321.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5321.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5321::Task.new("venue", true), Ara5321::Task.new("cake")]
guests = [Ara5321::Guest.new("Ana", 1, true), Ara5321::Guest.new("Bob", 1)]
moments = [Ara5321::Moment.new("19:00", "arrival"), Ara5321::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5321.tasks_done(tasks)}/#{tasks.size} (#{Ara5321.progress(Ara5321.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5321.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5321.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5321.budget_share(195.5, guests.size)}"
puts Ara5321.retrospective(moments, lang)
puts Ara5321.welcome("Allyson", lang)
