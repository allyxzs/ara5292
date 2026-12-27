# Command-line demo for ARA 5292 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5292"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5292.summary(lang)
puts Ara5292.privacy_note(lang)
puts
puts "== Ideas =="
Ara5292::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5292.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5292.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5292.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5292::Task.new("venue", true), Ara5292::Task.new("cake")]
guests = [Ara5292::Guest.new("Ana", 1, true), Ara5292::Guest.new("Bob", 1)]
moments = [Ara5292::Moment.new("19:00", "arrival"), Ara5292::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5292.tasks_done(tasks)}/#{tasks.size} (#{Ara5292.progress(Ara5292.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5292.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5292.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5292.budget_share(195.5, guests.size)}"
puts Ara5292.retrospective(moments, lang)
puts Ara5292.welcome("Allyson", lang)
