require_relative "handler"

class FileLog < Handler
  def handle(event)
    File.open("events.txt", "a") do |f|
      f.puts "#{event.type} - #{event.text} - #{event.minutes}"
    end
  end
end