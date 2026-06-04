require_relative "event"
require_relative "router"
require_relative "console"
require_relative "filelog"
require_relative "html"

r = Router.new

r.add(Console.new)
r.add(FileLog.new)
r.add(Html.new)

loop do

  puts "1 work"
  puts "2 study"
  puts "3 exercise"
  puts "4 meal"
  puts "5 exit"

  choice = gets.chomp

  break if choice == "5"

  if choice == "1"
    t = "work"
  elsif choice == "2"
    t = "study"
  elsif choice == "3"
    t = "exercise"
  else
    t = "meal"
  end

  print "description: "
  d = gets.chomp

  print "minutes: "
  m = gets.to_i

  e = Event.new(t,d,m)

  r.send_event(e)

  puts "saved"

end