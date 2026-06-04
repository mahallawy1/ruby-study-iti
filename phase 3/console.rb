require_relative "handler"

class Console < Handler
  def handle(event)
    puts "#{event.type} - #{event.text} (#{event.minutes} min)"
  end
end