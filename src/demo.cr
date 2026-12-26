# Command-line demo for ARA 4477 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4477"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4477.summary(lang)
puts Ara4477.privacy_note(lang)
puts
puts "== Ideas =="
Ara4477::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4477.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4477.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4477.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4477::Task.new("venue", true), Ara4477::Task.new("cake")]
guests = [Ara4477::Guest.new("Ana", 1, true), Ara4477::Guest.new("Bob", 1)]
moments = [Ara4477::Moment.new("19:00", "arrival"), Ara4477::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4477.tasks_done(tasks)}/#{tasks.size} (#{Ara4477.progress(Ara4477.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4477.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4477.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4477.budget_share(195.5, guests.size)}"
puts Ara4477.retrospective(moments, lang)
puts Ara4477.welcome("Allyson", lang)
