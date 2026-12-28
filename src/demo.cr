# Command-line demo for ARA 5582 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5582"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5582.summary(lang)
puts Ara5582.privacy_note(lang)
puts
puts "== Ideas =="
Ara5582::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5582.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5582.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5582.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5582::Task.new("venue", true), Ara5582::Task.new("cake")]
guests = [Ara5582::Guest.new("Ana", 1, true), Ara5582::Guest.new("Bob", 1)]
moments = [Ara5582::Moment.new("19:00", "arrival"), Ara5582::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5582.tasks_done(tasks)}/#{tasks.size} (#{Ara5582.progress(Ara5582.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5582.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5582.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5582.budget_share(195.5, guests.size)}"
puts Ara5582.retrospective(moments, lang)
puts Ara5582.welcome("Allyson", lang)
