# Command-line demo for ARA 5434 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5434"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5434.summary(lang)
puts Ara5434.privacy_note(lang)
puts
puts "== Ideas =="
Ara5434::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5434.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5434.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5434.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5434::Task.new("venue", true), Ara5434::Task.new("cake")]
guests = [Ara5434::Guest.new("Ana", 1, true), Ara5434::Guest.new("Bob", 1)]
moments = [Ara5434::Moment.new("19:00", "arrival"), Ara5434::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5434.tasks_done(tasks)}/#{tasks.size} (#{Ara5434.progress(Ara5434.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5434.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5434.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5434.budget_share(195.5, guests.size)}"
puts Ara5434.retrospective(moments, lang)
puts Ara5434.welcome("Allyson", lang)
